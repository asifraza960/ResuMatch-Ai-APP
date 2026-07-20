import 'package:flutter/material.dart';

/// Application color palette extracted from React design
class AppColors {
  AppColors._();

  // Primary Blue Colors
  static const Color primaryBlue = Color(0xFF2563EB); // blue-600
  static const Color primaryBlueLight = Color(0xFF3B82F6); // blue-500
  static const Color primaryBlueDark = Color(0xFF1E40AF); // blue-700

  // Slate Neutral Colors
  static const Color slate50 = Color(0xFFF8FAFC);
  static const Color slate100 = Color(0xFFF1F5F9);
  static const Color slate200 = Color(0xFFE2E8F0);
  static const Color slate300 = Color(0xFFCBD5E1);
  static const Color slate400 = Color(0xFF94A3B8);
  static const Color slate500 = Color(0xFF64748B);
  static const Color slate600 = Color(0xFF475569);
  static const Color slate700 = Color(0xFF334155);
  static const Color slate800 = Color(0xFF1E293B);
  static const Color slate900 = Color(0xFF0F172A);
  static const Color slate950 = Color(0xFF020617);

  // Emerald Accent Colors (Success)
  static const Color emerald50 = Color(0xFFF0FDF4);
  static const Color emerald100 = Color(0xFFDCFCE7);
  static const Color emerald500 = Color(0xFF10B981);
  static const Color emerald600 = Color(0xFF059669);
  static const Color emerald700 = Color(0xFF047857);

  // Blue Tint Colors
  static const Color blue50 = Color(0xFFEFF6FF);
  static const Color blue100 = Color(0xFFDBEAFE);
  static const Color blue800 = Color(0xFF1E40AF);

  // Red Colors (Error)
  static const Color red50 = Color(0xFFFEF2F2);
  static const Color red100 = Color(0xFFFEE2E2);
  static const Color red600 = Color(0xFFDC2626);

  // Amber Colors (Warning)
  static const Color amber50 = Color(0xFFFFFBEB);
  static const Color amber600 = Color(0xFFD97706);

  // Background Colors
  static const Color backgroundPrimary = slate50;
  static const Color backgroundWhite = Color(0xFFFFFFFF);

  // Semantic Colors
  static const Color success = emerald600;
  static const Color error = red600;
  static const Color warning = amber600;
  static const Color info = primaryBlue;
}
