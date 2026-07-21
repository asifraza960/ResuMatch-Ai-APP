import express from 'express';
import dotenv from 'dotenv';
import helmet from 'helmet';
import cors from 'cors';
import GeminiService from './services/geminiService.js';
import { createAnalyzeRouter } from './routes/analyze.js';
import { apiLimiter } from './middleware/rateLimiter.js';
import { errorHandler, notFoundHandler } from './middleware/errorHandler.js';

// Load environment variables
dotenv.config();

// Validate required environment variables
if (!process.env.GEMINI_API_KEY) {
  console.error('ERROR: GEMINI_API_KEY is not set in environment variables');
  process.exit(1);
}

// Initialize Express app
const app = express();
const PORT = process.env.PORT || 3000;

// Initialize Gemini service
const geminiService = new GeminiService(process.env.GEMINI_API_KEY);

// ===== MIDDLEWARE =====

// Security headers
app.use(helmet());

// CORS configuration
const corsOptions = {
  origin: function (origin, callback) {
    // Allow requests with no origin (mobile apps, Postman, etc.)
    if (!origin) return callback(null, true);

    const allowedOrigins = process.env.ALLOWED_ORIGINS?.split(',') || [];
    
    // Check if origin matches any allowed pattern
    const isAllowed = allowedOrigins.some(pattern => {
      if (pattern.includes('*')) {
        const regex = new RegExp(pattern.replace('*', '.*'));
        return regex.test(origin);
      }
      return pattern === origin;
    });

    if (isAllowed) {
      callback(null, true);
    } else {
      callback(new Error('Not allowed by CORS'));
    }
  },
  credentials: true,
  optionsSuccessStatus: 200,
};

app.use(cors(corsOptions));

// Body parser
app.use(express.json({ limit: '10mb' }));
app.use(express.urlencoded({ extended: true, limit: '10mb' }));

// Request logging (development)
if (process.env.NODE_ENV === 'development') {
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
      environment: process.env.NODE_ENV,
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

app.listen(PORT, () => {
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

  if (process.env.NODE_ENV === 'development') {
    console.log(`\n📡 Server URL: http://localhost:${PORT}`);
    console.log(`🔍 Health Check: http://localhost:${PORT}/health\n`);
  }
});

// Graceful shutdown
process.on('SIGTERM', () => {
  console.log('\n📴 SIGTERM received. Shutting down gracefully...');
  process.exit(0);
});

process.on('SIGINT', () => {
  console.log('\n📴 SIGINT received. Shutting down gracefully...');
  process.exit(0);
});

export default app;
