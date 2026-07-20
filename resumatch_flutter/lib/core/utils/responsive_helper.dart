import 'package:flutter/material.dart';
import '../constants/app_spacing.dart';

/// Helper class for responsive layout detection
class ResponsiveHelper {
  ResponsiveHelper._();

  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < AppSpacing.mobileBreakpoint;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= AppSpacing.mobileBreakpoint &&
        width < AppSpacing.desktopBreakpoint;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= AppSpacing.desktopBreakpoint;
  }

  static double getResponsivePadding(BuildContext context) {
    if (isMobile(context)) return AppSpacing.spacing4;
    if (isTablet(context)) return AppSpacing.spacing6;
    return AppSpacing.spacing8;
  }

  static int getGridCrossAxisCount(BuildContext context) {
    if (isMobile(context)) return 1;
    return 2;
  }
}
