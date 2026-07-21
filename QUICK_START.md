# 🚀 ResuMatch AI - Quick Start Guide

## ⚡ Quick Setup (5 Minutes)

### Step 1: Get Gemini API Key (2 min)
1. Go to https://makersuite.google.com/app/apikey
2. Click "Create API Key"
3. Copy your key (starts with `AIzaSy...`)

### Step 2: Start Backend (1 min)
```bash
cd backend
npm install  # First time only
# Edit .env and paste your API key
npm start
```

✅ Should see: "🚀 ResuMatch AI Backend Server Running"

### Step 3: Start Flutter App (2 min)
```bash
cd resumatch_flutter
flutter pub get  # First time only
flutter run
```

---

## 🧪 Quick Test

### Test Backend (curl)
```bash
curl http://localhost:3000/health
```

Should return JSON with `"status": "ok"`

### Test Analysis
```bash
curl -X POST http://localhost:3000/api/analyze \
  -H "Content-Type: application/json" \
  -d '{
    "jobDescription": "Senior Software Engineer with 5+ years experience in Python, React, AWS...",
    "resumeText": "John Doe\nSoftware Engineer\n\nExperience:\n- Led development of cloud applications\n- Managed team of 5 engineers"
  }'
```

Should return comprehensive analysis with scores!

---

## 📱 Run on Android Device

### Option 1: Emulator (Easiest)
```bash
# .env already configured for emulator
flutter run
```

### Option 2: Real Device (WiFi)
1. Find your PC's IP: `ipconfig` (Windows) or `ifconfig` (Mac/Linux)
2. Edit `resumatch_flutter/.env`:
   ```
   API_BASE_URL=http://192.168.x.x:3000
   ```
3. Run: `flutter run`

### Option 3: Real Device (USB)
```bash
adb reverse tcp:3000 tcp:3000
# Edit .env: API_BASE_URL=http://localhost:3000
flutter run
```

---

## 🎯 Using the App

1. **Onboarding** → Skip or complete
2. **Dashboard** → Click "+ New Optimization"
3. **Step 1** → Paste job description
4. **Step 2** → Upload/paste resume
5. **Processing** → Wait for AI analysis (10-15 seconds)
6. **Results** → View comprehensive analysis!

---

## 🔥 Features Now Working

✅ Real Google Gemini AI analysis  
✅ ATS compatibility score  
✅ Match score & quality score  
✅ Missing keywords detection  
✅ Missing skills identification  
✅ Grammar improvements  
✅ Bullet point optimization  
✅ Professional summary enhancement  
✅ Skills recommendations  
✅ Job description match analysis  
✅ Secure API key management  
✅ Rate limiting protection  
✅ Error handling & fallbacks  

---

## ⚠️ Important Notes

- **API Key**: Never commit `.env` file!
- **Rate Limits**: 
  - 10 requests / 15 minutes (general)
  - 5 analyses / 1 hour
- **First Run**: May take 10-15 seconds for analysis
- **Fallback**: If API fails, app uses mock data

---

## 🆘 Common Issues

### "GEMINI_API_KEY not set"
**Fix:** Add your API key to `backend/.env`

### "Network Error"
**Fix:** 
1. Check backend is running: `http://localhost:3000/health`
2. Check Flutter `.env` has correct URL
3. Try: `adb reverse tcp:3000 tcp:3000`

### "Rate Limit Exceeded"
**Fix:** Wait 15-60 minutes, or restart backend

### Backend won't start
**Fix:** 
```bash
cd backend
rm -rf node_modules
npm install
npm start
```

---

## 📊 Architecture

```
Flutter App (Frontend)
    ↓
.env → API_BASE_URL
    ↓
Backend Server (Node.js)
    ↓
.env → GEMINI_API_KEY
    ↓
Google Gemini AI
```

**Security:** API key is NEVER in Flutter app!

---

## 🎉 You're Ready!

The app is now fully integrated with Google Gemini AI. 

**Test it:**
1. Start backend
2. Run Flutter app
3. Create new optimization
4. See AI-powered analysis in action!

**Need Help?** Check `GEMINI_INTEGRATION.md` for detailed docs.
