# 🤖 Gemini AI Integration Guide

## ✅ What's Been Implemented

### Backend (Node.js/Express)
✅ Secure Gemini AI service with professional ATS prompts  
✅ API key protection with environment variables  
✅ Rate limiting (10 req/15min, 5 analysis/hour)  
✅ Request validation with Joi schemas  
✅ Input sanitization  
✅ CORS configuration  
✅ Comprehensive error handling  
✅ Health check endpoint  

### Flutter App
✅ Enhanced data models for rich Gemini responses  
✅ Dio HTTP client with retry logic  
✅ Environment configuration with flutter_dotenv  
✅ Custom API exceptions  
✅ Gemini API service integration  
✅ Backward compatible with existing code  
✅ Error handling and fallback mechanisms  

---

## 📁 New Files Created

### Backend
```
backend/
├── .env                        # Environment variables (API key)
├── .env.example                # Example configuration
├── .gitignore                  # Git ignore (protects .env)
├── package.json                # Node dependencies
├── server.js                   # Express server
├── README.md                   # Backend documentation
├── services/
│   └── geminiService.js        # Gemini AI integration
├── routes/
│   └── analyze.js              # API routes
└── middleware/
    ├── validation.js           # Request validation
    ├── rateLimiter.js          # Rate limiting
    └── errorHandler.js         # Error handling
```

### Flutter
```
resumatch_flutter/
├── .env                        # Flutter environment config
├── lib/
│   ├── core/
│   │   ├── config/
│   │   │   └── api_config.dart         # API configuration
│   │   └── errors/
│   │       └── api_exception.dart      # Custom exceptions
│   └── data/
│       ├── models/
│       │   ├── analysis_result.dart    # Updated with Gemini fields
│       │   ├── weak_section.dart
│       │   ├── grammar_improvement.dart
│       │   ├── professional_summary_improvement.dart
│       │   ├── skills_recommendations.dart
│       │   └── job_description_match.dart
│       └── services/
│           ├── gemini_api_service.dart # Gemini service
│           └── api_service.dart        # Updated
└── test/
    └── gemini_integration_test.dart    # Integration tests
```

---

## 🚀 Getting Started

### 1. Backend Setup

```bash
# Navigate to backend
cd backend

# Install dependencies
npm install

# Get your Gemini API key from:
# https://makersuite.google.com/app/apikey

# Update .env with your key
# Edit: backend/.env
GEMINI_API_KEY=your_actual_api_key_here

# Start the server
npm start
```

Server will run on `http://localhost:3000`

### 2. Flutter Setup

```bash
# Navigate to Flutter project
cd resumatch_flutter

# Install dependencies
flutter pub get

# Update .env if needed (default works for Android emulator)
# API_BASE_URL=http://10.0.2.2:3000

# Run the app
flutter run
```

---

## 📊 Gemini Analysis Response

The AI now provides comprehensive analysis:

```dart
AnalysisResult {
  // Scores (0-100)
  atsScore: 85,              // ATS compatibility
  matchScore: 92,            // Job match
  resumeQualityScore: 88,    // Overall quality
  
  // Feedback
  feedback: "Outstanding resume...",
  proTip: "Add specific metrics...",
  
  // Keywords & Skills
  keySkillsAdded: ["Python", "AWS"],
  missingKeywords: ["Docker", "Kubernetes"],
  missingSkills: ["Cloud Architecture"],
  
  // Improvements
  weakSections: [
    {section: "Experience", issue: "...", suggestion: "..."}
  ],
  grammarImprovements: [
    {original: "...", improved: "...", reason: "..."}
  ],
  optimizedBulletPoints: [...],
  
  // Enhanced Analysis
  professionalSummaryImprovement: {...},
  skillsRecommendations: {
    technical: ["Docker", "K8s"],
    soft: ["Leadership"],
    certifications: ["AWS Certified"]
  },
  jobDescriptionMatch: {
    strengths: ["..."],
    gaps: ["..."],
    alignment: "..."
  }
}
```

---

## 🔒 Security Features

1. **API Key Protection**
   - Gemini key stored ONLY in backend `.env`
   - Never exposed to Flutter app
   - Git-ignored

2. **Rate Limiting**
   - General API: 10 requests / 15 minutes
   - Analysis: 5 requests / 1 hour per IP

3. **Input Validation**
   - Job description: 50-10,000 characters
   - Resume text: 100-20,000 characters
   - Joi schema validation

4. **Input Sanitization**
   - Removes control characters
   - Prevents injection attacks

---

## 🧪 Testing

### Test Backend
```bash
# Health check
curl http://localhost:3000/health

# Test analysis
curl -X POST http://localhost:3000/api/analyze \
  -H "Content-Type: application/json" \
  -d '{
    "jobDescription": "Senior Software Engineer with Python...",
    "resumeText": "John Doe\nExperience: Led development..."
  }'
```

### Test Flutter
```bash
# Run integration tests
flutter test test/gemini_integration_test.dart

# Run app on Android
flutter run -d <device-id>
```

---

## 🔧 Configuration

### Backend Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `GEMINI_API_KEY` | Google Gemini API key | **Required** |
| `PORT` | Server port | 3000 |
| `NODE_ENV` | Environment | development |
| `RATE_LIMIT_WINDOW_MS` | Rate limit window | 900000 (15 min) |
| `RATE_LIMIT_MAX_REQUESTS` | Max requests | 10 |
| `ALLOWED_ORIGINS` | CORS origins | localhost:* |

### Flutter Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `API_BASE_URL` | Backend URL | http://10.0.2.2:3000 |

**For different environments:**
- **Local development**: `http://localhost:3000`
- **Android emulator**: `http://10.0.2.2:3000`
- **Real device**: `http://<your-ip>:3000`
- **Production**: Your deployed backend URL

---

## 📱 Running on Android Device

### Option 1: Wireless (Same WiFi)
```bash
# Find your computer's IP
ipconfig  # Windows
ifconfig  # macOS/Linux

# Update Flutter .env
API_BASE_URL=http://192.168.x.x:3000

# Run Flutter
flutter run
```

### Option 2: USB with Port Forwarding
```bash
# Forward port
adb reverse tcp:3000 tcp:3000

# Update Flutter .env
API_BASE_URL=http://localhost:3000

# Run Flutter
flutter run
```

---

## 🐛 Troubleshooting

### Backend Issues

**API Key Error:**
```
ERROR: GEMINI_API_KEY is not set
```
**Solution:** Add your Gemini API key to `backend/.env`

**Module Not Found:**
```bash
npm install
```

### Flutter Issues

**Dio/Dotenv Not Found:**
```bash
flutter pub get
```

**Network Error:**
- Check backend is running: `http://localhost:3000/health`
- Verify `.env` has correct `API_BASE_URL`
- Check firewall settings

**Rate Limit Exceeded:**
- Wait 15 minutes for general API
- Wait 1 hour for analysis endpoint

---

## 📈 Next Steps

1. ✅ Get valid Gemini API key
2. ✅ Test backend with curl
3. ✅ Test Flutter integration
4. 🔲 Deploy backend to production
5. 🔲 Update Flutter .env with production URL
6. 🔲 Test on real devices

---

## 🎯 API Endpoints

### Health Check
```http
GET /health
```

### Analyze Resume
```http
POST /api/analyze
Content-Type: application/json

{
  "jobDescription": "string (50-10000 chars)",
  "resumeText": "string (100-20000 chars)"
}
```

---

## 📝 Notes

- Backend uses Gemini 1.5 Flash model
- Response includes 10+ analysis metrics
- Fallback to mock data if API fails
- Professional ATS-focused prompts
- Production-ready error handling

---

## 🤝 Support

For issues:
1. Check backend logs
2. Check Flutter debug console
3. Verify network connectivity
4. Test with curl first
5. Check rate limits

---

**Status:** ✅ Ready for Testing
**Last Updated:** January 2024
