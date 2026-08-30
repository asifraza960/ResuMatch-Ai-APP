# ⚡ Quick Animation Reference - Copy & Paste

## 🎯 Common Animation Patterns

### 1. Add Staggered List Animation
```dart
// Wrap any ListView item:
StaggeredListAnimation(
  index: index,
  child: YourWidget(),
)
```

### 2. Add Button Scale Animation
```dart
// Wrap any tappable widget:
ScaleTapAnimation(
  onTap: () { /* your logic */ },
  child: YourButton(),
)
```

### 3. Animated Number Counter
```dart
AnimatedCounter(
  value: 87,
  suffix: '%',
  style: TextStyle(fontSize: 48),
)
```

### 4. Fade In Widget
```dart
yourWidget.animate().fadeIn(
  duration: 500.ms,
  curve: Curves.easeOutCubic,
)
```

### 5. Slide + Fade In
```dart
yourWidget.animate().fadeIn().slideY(
  begin: 0.3,
  end: 0,
  duration: 500.ms,
)
```

### 6. Scale Pop-In
```dart
yourWidget.animate().scale(
  begin: Offset(0, 0),
  end: Offset(1, 1),
  duration: 300.ms,
  curve: Curves.elasticOut,
)
```

### 7. Sequential Animations
```dart
yourWidget
  .animate()
  .fadeIn(duration: 300.ms)
  .then(delay: 200.ms)  // Wait
  .slideY(begin: 0.2, end: 0, duration: 400.ms)
```

### 8. Animated Container
```dart
AnimatedContainer(
  duration: Duration(milliseconds: 300),
  curve: Curves.easeOutCubic,
  width: _isExpanded ? 200 : 100,
  height: _isExpanded ? 200 : 100,
  color: _isExpanded ? Colors.blue : Colors.red,
  child: yourChild,
)
```

### 9. Shimmer Loading Effect
```dart
yourWidget.animate(
  onPlay: (controller) => controller.repeat(),
).shimmer(
  duration: 1500.ms,
  color: Colors.white,
)
```

### 10. Rotate Animation
```dart
yourWidget.animate().rotate(
  begin: 0,
  end: 1,  // 360 degrees
  duration: 1000.ms,
)
```

---

## 📏 Standard Timing Values

```dart
// Import:
import '../../../core/constants/app_animations.dart';

// Use:
duration: AppAnimations.microDuration,    // 200ms - Buttons
duration: AppAnimations.shortDuration,    // 300ms - Quick transitions
duration: AppAnimations.mediumDuration,   // 500ms - Default
duration: AppAnimations.longDuration,     // 800ms - Score reveals
duration: AppAnimations.extraLongDuration, // 1200ms - Complex
```

---

## 🎨 Standard Curves

```dart
curve: AppAnimations.defaultCurve,      // easeOutCubic - Most cases
curve: AppAnimations.emphasizedCurve,   // easeInOutQuart - Important
curve: AppAnimations.bounceCurve,       // elasticOut - Playful
curve: AppAnimations.smoothCurve,       // Material motion
```

---

## 🔢 Animation Delays

```dart
// Stagger list items:
delay: AnimationUtils.getStaggerDelay(index),  // 50ms * index

// Custom delay:
delay: Duration(milliseconds: index * 80),

// Using flutter_animate:
.animate(delay: 200.ms)
```

---

## 🎪 Page Transitions

### Already Configured in `main.dart`:

**Horizontal navigation:**
- Dashboard ↔ History
- Uses `SharedAxisTransition`

**Hierarchical navigation:**
- Processing → Analysis Complete
- Uses `FadeThroughTransition`

**Custom transition:**
```dart
context.go('/your-route');  // Automatic transition
```

---

## ♿ Accessibility Check

```dart
// Always wrap decorative animations:
if (AnimationUtils.shouldReduceMotion(context)) {
  return child;  // No animation
}
return child.animate().fadeIn();
```

---

## 🎯 Score-Based Colors

```dart
// Get color based on score (0-100):
final color = AnimationUtils.getScoreColor(score);

// Returns:
// 80-100: Green
// 60-79:  Orange
// 40-59:  Amber
// 0-39:   Red
```

---

## 🔧 Animation Controller Pattern

```dart
class MyWidget extends StatefulWidget {
  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppAnimations.mediumDuration,
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: AppAnimations.defaultCurve,
      ),
    );

    _controller.forward();  // Start animation
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: yourWidget,
    );
  }
}
```

---

## 🎬 Cheat Sheet Summary

| Animation | Duration | Use Case |
|-----------|----------|----------|
| Button press | 200ms | All tappable elements |
| Page transition | 300ms | Screen navigation |
| Card entrance | 500ms | Dashboard cards |
| Score reveal | 800ms | Analysis results |
| List stagger | 50ms/item | Multiple items |

| Curve | Feel | Use Case |
|-------|------|----------|
| easeOutCubic | Snappy | Buttons, quick actions |
| easeInOutQuart | Smooth | Page transitions |
| elasticOut | Bouncy | Success states |
| linear | Robotic | ❌ Avoid |

---

## 💡 Pro Tips

1. **Keep it subtle:** 80% of animations should be barely noticeable
2. **Test on real devices:** Emulator performance ≠ real device
3. **Profile early:** Use DevTools before optimizing
4. **Respect accessibility:** Always support reduced motion
5. **Use const:** Improves rebuild performance
6. **Dispose controllers:** Prevent memory leaks
7. **Avoid nesting:** Don't wrap AnimatedBuilder in AnimatedBuilder
8. **60fps minimum:** If it drops below, simplify the animation

---

## 🚀 Testing Commands

```bash
# Normal run
flutter run

# Slow motion (5x slower)
flutter run --slow-animations

# Performance profiling
flutter run --profile

# In running app:
# Press 'P' - FPS overlay
# Press 'w' - Widget rebuild stats
# Press 'i' - Widget inspector
```

---

## 📱 Platform-Specific Notes

**Android:**
- Test on mid-range devices (not just flagship)
- Watch for GPU overdraw
- Profile on Android 8+ and 12+

**iOS:**
- Smoother by default
- Test haptic feedback
- Profile on iPhone 8+ and latest

**Web:**
- Some animations perform differently
- Test in Chrome/Safari/Firefox
- Consider reducing complexity

---

## 🆘 Quick Fixes

**Animation won't play:**
```dart
// Check mounted before starting
if (mounted) {
  _controller.forward();
}
```

**Animation feels slow:**
```dart
// Reduce duration
duration: AppAnimations.shortDuration,  // Instead of mediumDuration
```

**Animation feels robotic:**
```dart
// Change curve
curve: Curves.easeOutCubic,  // Instead of Curves.linear
```

**FPS drops:**
```dart
// Add RepaintBoundary
RepaintBoundary(
  child: yourExpensiveWidget,
)
```

---

**Last Updated:** 2026-08-07  
**Version:** 1.0  
**Status:** ✅ Ready for Production Use

