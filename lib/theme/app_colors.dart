import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const primary = Color(0xFF6C63FF);
  static const primaryLight = Color(0xFF9D97FF);
  static const primaryDark = Color(0xFF4338CA);

  // Accent Colors
  static const accent = Color(0xFF00D9C0);
  static const accentLight = Color(0xFF5FFFD9);
  static const accentDark = Color(0xFF00A896);

  // Status Colors
  static const success = Color(0xFF22C55E);
  static const warning = Color(0xFFFBBF24);
  static const error = Color(0xFFEF4444);
  static const info = Color(0xFF3B82F6);

  // Urgency Colors
  static const urgentHigh = Color(0xFFDC2626);
  static const urgentMedium = Color(0xFFF59E0B);
  static const urgentLow = Color(0xFF10B981);

  // Neutral Colors
  static const background = Color(0xFFF8FAFC);
  static const surface = Color(0xFFFFFFFF);
  static const textPrimary = Color(0xFF1E293B);
  static const textSecondary = Color(0xFF64748B);
  static const textTertiary = Color(0xFF94A3B8);
  static const border = Color(0xFFE2E8F0);
  static const divider = Color(0xFFF1F5F9);

  // Gradient Colors
  static const gradientStart = Color(0xFF6C63FF);
  static const gradientEnd = Color(0xFF00D9C0);

  static LinearGradient primaryGradient = const LinearGradient(
    colors: [gradientStart, gradientEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}