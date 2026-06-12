import 'package:flutter/material.dart';

class AppColors {
  // Primary colors - Teal theme
  static const Color primary = Color(0xFF0D6B58);
  static const Color primaryDark = Color(0xFF0A5546);
  static const Color primaryLight = Color(0xFF14967B);
  static const Color primarySurface = Color(0xFFE8F5F1);

  // Secondary colors
  static const Color secondary = Color(0xFF1A8A6E);
  static const Color accent = Color(0xFF2EC4A0);
  static const Color gold = Color(0xFFF5A623);
  static const Color goldLight = Color(0xFFFFF3D6);

  // Background colors
  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Colors.white;
  static const Color cardBg = Colors.white;

  // Text colors
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textLight = Color(0xFF9CA3AF);
  static const Color textWhite = Colors.white;

  // Status colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient headerGradient = LinearGradient(
    colors: [Color(0xFF0D6B58), Color(0xFF14967B)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // Mood colors
  static const Color moodHappy = Color(0xFFFFD93D);
  static const Color moodSad = Color(0xFF6C9BD2);
  static const Color moodWorried = Color(0xFFFFA07A);
  static const Color moodAngry = Color(0xFFFF6B6B);
  static const Color moodTired = Color(0xFFD4A373);
  static const Color moodGrateful = Color(0xFF95D5B2);
}
