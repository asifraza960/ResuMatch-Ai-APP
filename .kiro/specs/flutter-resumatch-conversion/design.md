# Technical Design Document

## High-Level Design

### Architecture Overview

```
┌─────────────────────────────────────────────────────────────┐
│                     Presentation Layer                       │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐   │
│  │ Screens  │  │ Widgets  │  │Providers │  │  Routes  │   │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘   │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                       Domain Layer                           │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐                  │
│  │  Models  │  │  Usecases│  │Interfaces│                  │
│  └──────────┘  └──────────┘  └──────────┘                  │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                        Data Layer                            │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐                  │
│  │Repository│  │API Client│  │  Storage │                  │
│  └──────────┘  └──────────┘  └──────────┘                  │
└─────────────────────────────────────────────────────────────┘
```

### State Management: Provider

- AppStateProvider: Global app state (onboarding, navigation)
- OptimizationProvider: Manages optimization history
- WizardProvider: Manages 3-step wizard state

### Folder Structure

```
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_text_styles.dart
│   │   ├── app_spacing.dart
│   │   └── app_shadows.dart
│   ├── theme/
│   │   └── app_theme.dart
│   └── utils/
│       └── storage_helper.dart
├── data/
│   ├── models/
│   │   ├── optimization_item.dart
│   │   ├── analysis_result.dart
│   │   └── optimized_bullet.dart
│   ├── repositories/
│   │   └── optimization_repository.dart
│   └── services/
│       ├── api_service.dart
│       └── storage_service.dart
├── presentation/
│   ├── providers/
│   │   ├── app_state_provider.dart
│   │   ├── optimization_provider.dart
│   │   └── wizard_provider.dart
│   ├── screens/
│   │   ├── onboarding/
│   │   ├── dashboard/
│   │   ├── step_job_post/
│   │   ├── step_resume_upload/
│   │   ├── processing/
│   │   ├── analysis_complete/
│   │   ├── comparison_view/
│   │   └── profile/
│   └── widgets/
│       ├── common/
│       └── inputs/
└── routes/
    └── app_router.dart
```

## Low-Level Design

### Key Algorithms

**1. Circular Score Gauge (CustomPainter)**
```dart
void paint(Canvas canvas, Size size) {
  final center = Offset(size.width / 2, size.height / 2);
  final radius = 85.0;
  final trackPaint = Paint()..color = slate100..strokeWidth = 10..style = PaintingStyle.stroke;
  final progressPaint = Paint()..color = emerald500..strokeWidth = 10..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
  
  // Draw track
  canvas.drawCircle(center, radius, trackPaint);
  
  // Draw progress arc
  final sweepAngle = (score / 100) * 2 * pi;
  canvas.drawArc(
    Rect.fromCircle(center: center, radius: radius),
    -pi / 2, // Start at top
    sweepAngle,
    false,
    progressPaint,
  );
}
```

**2. Synchronized Scrolling**
```dart
final _controller1 = ScrollController();
final _controller2 = ScrollController();

@override
void initState() {
  _controller1.addListener(() {
    if (_controller2.hasClients) {
      _controller2.jumpTo(_controller1.offset);
    }
  });
}
```

### Widget Trees

**Dashboard Screen Widget Tree**
```
Scaffold
├── AppBar (CustomAppBar)
├── body: SingleChildScrollView
│   ├── WelcomeSection
│   ├── CTABannerCard (GestureDetector)
│   ├── RecentOptimizationsSection
│   │   └── GridView.builder
│   │       └── OptimizationItemCard
│   └── ProTipCard
└── bottomNavigationBar: BottomNavBar (mobile only)
```

### Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1
  go_router: ^13.0.0
  shared_preferences: ^2.2.2
  http: ^1.2.0
  file_picker: ^6.1.1
  cached_network_image: ^3.3.1
  google_fonts: ^6.1.0
```

### Theme Implementation

All design tokens from requirements will be implemented in:
- `app_colors.dart`: Color constants
- `app_text_styles.dart`: TextStyle definitions
- `app_spacing.dart`: Spacing constants
- `app_theme.dart`: ThemeData configuration

