import express from 'express';
import dotenv from 'dotenv';
import helmet from 'helmet';
import cors from 'cors';
import rateLimit from 'express-rate-limit';
import GeminiService from './services/geminiService.js';
import { createAnalyzeRouter } from './routes/analyze.js';
import { apiLimiter } from './middleware/rateLimiter.js';
import { errorHandler, notFoundHandler } from './middleware/errorHandler.js';

// Load environment variables
dotenv.config();

// Validate required environment variables (only in local dev)
const isProduction = process.env.NODE_ENV === 'production';

if (!process.env.GEMINI_API_KEY && !isProduction) {
  console.error('ERROR: GEMINI_API_KEY is not set in environment variables');
  process.exit(1);
}

// Initialize Express app
const app = express();
const PORT = process.env.PORT || 3000;

// Trust proxy for correct IP detection behind reverse proxy (Heroku, Nginx, etc.)
app.set('trust proxy', 1);

// Initialize Gemini service
const geminiService = new GeminiService(
  process.env.GEMINI_API_KEY || 'PLACEHOLDER_KEY'
);

// ===== MIDDLEWARE =====

// Security headers
app.use(
  helmet({
    contentSecurityPolicy: {
      directives: {
        defaultSrc: ["'self'"],
        styleSrc: ["'self'", "'unsafe-inline'"],
        imgSrc: ["'self'", "data:", "https:"],
        connectSrc: ["'self'"],
        fontSrc: ["'self'", "https:", "data:"],
        objectSrc: ["'none'"],
        frameAncestors: ["'none'"],
      },
    },
    hsts: isProduction
      ? {
          maxAge: 31536000,
          includeSubDomains: true,
          preload: true,
        }
      : false,
    crossOriginEmbedderPolicy: true,
    crossOriginOpenerPolicy: true,
    crossOriginResourcePolicy: { policy: 'cross-origin' },
    referrerPolicy: { policy: 'no-referrer' },
    xssFilter: true,
    noSniff: true,
    hidePoweredBy: true,
  })
);

// Body parsers
app.use(express.json({ limit: '10mb' }));
app.use(express.urlencoded({ extended: true, limit: '10mb' }));

// CORS configuration
const allowedOrigins = process.env.ALLOWED_ORIGINS
  ? process.env.ALLOWED_ORIGINS.split(',').map((s) => s.trim())
  : [];

const corsOptions = {
  origin: function (origin, callback) {
    // Allow requests with no origin (mobile apps, Postman, server-to-server)
    if (!origin) return callback(null, true);

    // Simple exact match against allow list
    if (allowedOrigins.includes(origin)) {
      return callback(null, true);
    }

    // In development, allow all origins for testing
    if (!isProduction) {
      return callback(null, true);
    }

    console.error('CORS blocked:', origin);
    callback(new Error('Not allowed by CORS'));
  },
  credentials: false, // Set to true only if specific trusted origins are needed
  methods: ['GET', 'POST'],
  allowedHeaders: ['Content-Type', 'Authorization'],
  maxAge: 86400, // 24 hours
  optionsSuccessStatus: 200,
};

app.use(cors(corsOptions));

// Request logging (development only)
if (!isProduction) {
  app.use((req, res, next) => {
    console.log(`${new Date().toISOString()} - ${req.method} ${req.path}`);
    next();
  });
}

// ===== ROUTES =====

// Health check
app.get('/health', async (req, res) => {
  const geminiHealth = await geminiService.healthCheck();
  res.json({
    status: 'ok',
    timestamp: new Date().toISOString(),
    server: {
      uptime: process.uptime(),
      environment: process.env.NODE_ENV || 'development',
    },
    gemini: geminiHealth,
  });
});

// API routes with rate limiting
app.use('/api/analyze', apiLimiter, createAnalyzeRouter(geminiService));

// Root endpoint
app.get('/', (req, res) => {
  res.json({
    name: 'ResuMatch AI Backend',
    version: '1.0.0',
    status: 'running',
    endpoints: {
      health: '/health',
      analyze: '/api/analyze',
    },
    timestamp: new Date().toISOString(),
  });
});

// ===== ERROR HANDLING =====

// 404 handler
app.use(notFoundHandler);

// Global error handler
app.use(errorHandler);

// ===== START SERVER =====

let server;

// Only start server if not in test mode
if (process.env.NODE_ENV !== 'test') {
  server = app.listen(PORT, () => {
  console.log(`
╔══════════════════════════════════════════════╗
║                                              ║
║   🚀 ResuMatch AI Backend Server Running    ║
║                                              ║
║   Port: ${PORT}                                ║
║   Environment: ${process.env.NODE_ENV || 'development'}               ║
║   Gemini Model: gemini-1.5-flash            ║
║                                              ║
║   Endpoints:                                 ║
║   • GET  /health                             ║
║   • POST /api/analyze                        ║
║                                              ║
╚══════════════════════════════════════════════╝
  `);

  if (!isProduction) {
    console.log(`\n📡 Server URL: http://localhost:${PORT}`);
    console.log(`🔍 Health Check: http://localhost:${PORT}/health\n`);
  }
});
}

// Graceful shutdown (only if server is running)
if (server) {
  process.on('SIGTERM', () => {
    console.log('\n📴 SIGTERM received. Shutting down gracefully...');
    server.close(() => {
      console.log('🛑 Server closed');
      process.exit(0);
    });
    setTimeout(() => {
      console.error('❌ Force shutdown after 30s');
      process.exit(1);
    }, 30000);
  });

  process.on('SIGINT', () => {
    console.log('\n📴 SIGINT received. Shutting down gracefully...');
    server.close(() => {
      console.log('🛑 Server closed');
      process.exit(0);
    });
    setTimeout(() => {
      console.error('❌ Force shutdown after 30s');
      process.exit(1);
    }, 30000);
  });
}

// Handle unhandled rejections
process.on('unhandledRejection', (err) => {
  console.error('❗ Unhandled Rejection:', err);
});

// Handle uncaught exceptions
process.on('uncaughtException', (err) => {
  console.error('❗ Uncaught Exception:', err);
  if (server) server.close(() => process.exit(1));
});

export default app;
