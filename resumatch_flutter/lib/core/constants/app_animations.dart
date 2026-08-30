import 'package:flutter/material.dart';

/// Central animation constants for consistent timing across the app
class AppAnimations {
  AppAnimations._();

  // Durations
  static const Duration microDuration = Duration(milliseconds: 200);
  static const Duration shortDuration = Duration(milliseconds: 300);
  static const Duration mediumDuration = Duration(milliseconds: 500);
  static const Duration longDuration = Duration(milliseconds: 800);
  static const Duration extraLongDuration = Duration(milliseconds: 1200);

  // Curves
  static const Curve defaultCurve = Curves.easeOutCubic;
  static const Curve emphasizedCurve = Curves.easeInOutQuart;
  static const Curve bounceCurve = Curves.elasticOut;
  static const Curve smoothCurve = Curves.easeInOutCubicEmphasized;

  // Stagger delays
  static const Duration staggerDelay = Duration(milliseconds: 50);
  static const Duration itemDelay = Duration(milliseconds: 80);

  // Offsets
  static const double slideOffset = 50.0;
  static const double microSlideOffset = 20.0;

  // Scale
  static const double buttonPressScale = 0.95;
  static const double microInteractionScale = 0.98;
}
