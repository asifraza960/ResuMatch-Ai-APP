import 'package:flutter/material.dart';

/// Utility class for animation helpers
class AnimationUtils {
  AnimationUtils._();

  /// Check if animations should be disabled (accessibility)
  static bool shouldReduceMotion(BuildContext context) {
    return MediaQuery.of(context).disableAnimations;
  }

  /// Get staggered delay for list items
  static Duration getStaggerDelay(int index,
      {Duration baseDelay = const Duration(milliseconds: 50)}) {
    return baseDelay * index;
  }

  /// Color interpolation for score-based colors
  static Color getScoreColor(double score) {
    if (score >= 80) {
      return Colors.green;
    } else if (score >= 60) {
      return Colors.orange;
    } else if (score >= 40) {
      return Colors.amber;
    } else {
      return Colors.red;
    }
  }

  /// Create a custom page route with fade transition
  static PageRoute createFadeRoute(Widget page, {Duration? duration}) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionDuration: duration ?? const Duration(milliseconds: 300),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
    );
  }
}
