import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Application text styles matching React typography
class AppTextStyles {
  AppTextStyles._();

  // Font Weights
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semibold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight extrabold = FontWeight.w800;

  // Headings
  static const TextStyle heading1 = TextStyle(
    fontSize: 30,
    height: 1.2,
    fontWeight: extrabold,
    letterSpacing: -0.5,
    color: AppColors.slate900,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 24,
    height: 1.33,
    fontWeight: extrabold,
    letterSpacing: -0.5,
    color: AppColors.slate900,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 20,
    height: 1.4,
    fontWeight: bold,
    letterSpacing: -0.3,
    color: AppColors.slate900,
  );

  static const TextStyle heading4 = TextStyle(
    fontSize: 18,
    height: 1.56,
    fontWeight: bold,
    letterSpacing: -0.3,
    color: AppColors.slate900,
  );

  // Body Text
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    height: 1.5,
    fontWeight: medium,
    color: AppColors.slate900,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    height: 1.43,
    fontWeight: medium,
    color: AppColors.slate900,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    height: 1.33,
    fontWeight: medium,
    color: AppColors.slate900,
  );

  // Caption/Labels
  static const TextStyle caption = TextStyle(
    fontSize: 11,
    height: 1.45,
    fontWeight: medium,
    color: AppColors.slate500,
  );

  static const TextStyle tiny = TextStyle(
    fontSize: 10,
    height: 1.4,
    fontWeight: medium,
    color: AppColors.slate500,
  );

  // Button Text
  static const TextStyle buttonLarge = TextStyle(
    fontSize: 16,
    height: 1.5,
    fontWeight: semibold,
    color: AppColors.backgroundWhite,
  );

  static const TextStyle buttonMedium = TextStyle(
    fontSize: 14,
    height: 1.43,
    fontWeight: semibold,
    color: AppColors.backgroundWhite,
  );

  static const TextStyle buttonSmall = TextStyle(
    fontSize: 12,
    height: 1.33,
    fontWeight: bold,
    color: AppColors.backgroundWhite,
  );

  // Specialized
  static const TextStyle label = TextStyle(
    fontSize: 12,
    height: 1.33,
    fontWeight: bold,
    letterSpacing: 1.0,
    color: AppColors.slate400,
  );
}
