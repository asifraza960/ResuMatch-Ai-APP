# AGENTS.md - Development Guide for ResuMatch AI

## Project Structure

```
ResuMatch-AI-APP/
├── resumatch_flutter/          # Flutter frontend app
├── backend/                    # Node.js/Express backend
├── .github/workflows/ci.yml    # CI/CD pipeline
└── .gitignore
```

## Flutter Commands

Run from `resumatch_flutter/` directory:

```bash
# Install dependencies
flutter pub get

# Analyze code
flutter analyze

# Run all tests
flutter test

# Run unit/model tests only
flutter test test/data/

# Run widget tests only
flutter test test/widget_test.dart

# Run integration tests (requires backend running)
flutter test test/gemini_integration_test.dart

# Build for debug
flutter run

# Build for release (Android)
flutter build apk --release

# Build for release (iOS)
flutter build ios --release

# Build for release (Web)
flutter build web --release
```

## Backend Commands

Run from `backend/` directory:

```bash
# Install dependencies
npm install

# Start development server
npm run dev

# Start production server
npm start

# Run tests
npm test

# Health check
curl http://localhost:3000/health
```

## Environment Variables

Backend requires `.env` file at `backend/.env`:
- `GEMINI_API_KEY` - Your Gemini API key from https://console.cloud.google.com/

See `backend/.env.example` for template.

## Production Readiness Checklist

- [x] Remove all hardcoded API keys (backend/.env has placeholder, .gitignore in place)
- [x] Debug print statements removed (all 36+ statements across dashboard/history/profile/main removed)
- [x] Error boundaries on all API calls (ProcessingScreen has try-catch with ApiException handling)
- [x] Test coverage >= 10% (20 Flutter tests + 5 backend tests passing)
- [x] CI pipeline passing (`.github/workflows/ci.yml` configured)
- [x] `flutter analyze` clean (0 errors, 0 warnings)
- [x] Backend HTTPS/TLS enforced (helmet HSTS in production, trust proxy enabled)
- [x] CORS configured securely (allowlist-based, no wildcard regex)
- [x] Rate limiting on all API endpoints (express-rate-limit)
- [x] Input validation with Joi schemas
- [x] Graceful shutdown handlers
- [ ] Integration tests with live backend (requires deployed server)
