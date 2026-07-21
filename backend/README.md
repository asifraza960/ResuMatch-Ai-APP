# ResuMatch AI Backend

Secure Node.js backend for ResuMatch AI with Google Gemini integration.

## 🚀 Features

- ✅ Google Gemini AI integration for resume analysis
- ✅ Secure API key management with environment variables
- ✅ Rate limiting to prevent abuse
- ✅ Request validation and sanitization
- ✅ CORS configuration for Flutter app
- ✅ Comprehensive error handling
- ✅ ATS-optimized resume analysis
- ✅ Professional career coaching prompts

## 📋 Prerequisites

- Node.js 18+ installed
- Google Gemini API key

## 🔧 Installation

1. Navigate to backend directory:
```bash
cd backend
```

2. Install dependencies:
```bash
npm install
```

3. Configure environment variables:
```bash
cp .env.example .env
```

4. Edit `.env` and add your Gemini API key:
```env
GEMINI_API_KEY=your_actual_api_key_here
```

## 🏃 Running the Server

### Development mode (with auto-reload):
```bash
npm run dev
```

### Production mode:
```bash
npm start
```

Server will start on `http://localhost:3000`

## 📡 API Endpoints

### Health Check
```http
GET /health
```

Response:
```json
{
  "status": "ok",
  "timestamp": "2024-01-20T10:30:00.000Z",
  "server": {
    "uptime": 123.45,
    "environment": "development"
  },
  "gemini": {
    "status": "healthy",
    "model": "gemini-1.5-flash"
  }
}
```

### Analyze Resume
```http
POST /api/analyze
Content-Type: application/json

{
  "jobDescription": "Senior Software Engineer...",
  "resumeText": "John Doe\nSoftware Engineer..."
}
```

Response:
```json
{
  "success": true,
  "data": {
    "atsScore": 85,
    "matchScore": 92,
    "resumeQualityScore": 88,
    "feedback": "Outstanding resume...",
    "keySkillsAdded": ["Python", "React", "AWS"],
    "missingKeywords": ["Docker", "Kubernetes"],
    "optimizedBulletPoints": [...],
    "professionalSummaryImprovement": {...},
    "skillsRecommendations": {...},
    "proTip": "..."
  },
  "timestamp": "2024-01-20T10:30:00.000Z"
}
```

## 🔒 Security Features

- **API Key Protection**: Gemini API key stored in environment variables only
- **Rate Limiting**: 10 requests per 15 minutes per IP
- **Strict Analysis Limit**: 5 analysis requests per hour per IP
- **Input Validation**: Joi schema validation for all requests
- **Input Sanitization**: Remove control characters and malicious content
- **CORS Protection**: Configured origins only
- **Helmet.js**: Security headers enabled

## 📊 Rate Limits

- General API: 10 requests / 15 minutes
- Analysis endpoint: 5 requests / 1 hour

## 🐛 Error Handling

All errors return consistent JSON format:
```json
{
  "success": false,
  "error": {
    "message": "Error description",
    "code": "ERROR_CODE"
  },
  "timestamp": "2024-01-20T10:30:00.000Z"
}
```

## 🔍 Testing

### Test health endpoint:
```bash
curl http://localhost:3000/health
```

### Test analysis endpoint:
```bash
curl -X POST http://localhost:3000/api/analyze \
  -H "Content-Type: application/json" \
  -d '{
    "jobDescription": "We are looking for a Senior Software Engineer with 5+ years of experience in React, Node.js, and AWS...",
    "resumeText": "John Doe\nSoftware Engineer\n\nExperience:\n- Built scalable web applications..."
  }'
```

## 📁 Project Structure

```
backend/
├── services/
│   └── geminiService.js      # Gemini AI integration
├── routes/
│   └── analyze.js             # API routes
├── middleware/
│   ├── validation.js          # Request validation
│   ├── rateLimiter.js         # Rate limiting
│   └── errorHandler.js        # Error handling
├── .env                       # Environment variables (git-ignored)
├── .env.example               # Example environment config
├── package.json               # Dependencies
└── server.js                  # Express server
```

## 🌐 Connecting from Flutter

Update your Flutter app's API configuration to point to:
- **Local development**: `http://localhost:3000`
- **Android emulator**: `http://10.0.2.2:3000`
- **Production**: Your deployed backend URL

## 📝 Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `GEMINI_API_KEY` | Google Gemini API key | Required |
| `PORT` | Server port | 3000 |
| `NODE_ENV` | Environment | development |
| `RATE_LIMIT_WINDOW_MS` | Rate limit window | 900000 (15 min) |
| `RATE_LIMIT_MAX_REQUESTS` | Max requests per window | 10 |
| `ALLOWED_ORIGINS` | CORS allowed origins | localhost:* |

## 🚨 Troubleshooting

### API Key Error
```
ERROR: GEMINI_API_KEY is not set in environment variables
```
**Solution**: Add your Gemini API key to `.env` file

### CORS Error
**Solution**: Add your Flutter app's URL to `ALLOWED_ORIGINS` in `.env`

### Rate Limit Exceeded
**Solution**: Wait for the rate limit window to reset (15 minutes)

## 📄 License

MIT
