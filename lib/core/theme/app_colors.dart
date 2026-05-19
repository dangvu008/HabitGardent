import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary
  static const Color primary = Color(0xFF4CAF50);
  static const Color primaryLight = Color(0xFF81C784);
  static const Color primaryDark = Color(0xFF388E3C);

  // Accent
  static const Color accent = Color(0xFFFFB74D);
  static const Color accentLight = Color(0xFFFFCC02);

  // Status
  static const Color success = Color(0xFF66BB6A);
  static const Color error = Color(0xFFEF5350);
  static const Color warning = Color(0xFFFFA726);

  // Streak / Fire
  static const Color streak = Color(0xFFFF7043);
  static const Color streakGlow = Color(0xFFFFAB91);

  // Plant stages
  static const Color seed = Color(0xFF8D6E63);
  static const Color sprout = Color(0xFFA5D6A7);
  static const Color sapling = Color(0xFF66BB6A);
  static const Color tree = Color(0xFF388E3C);
  static const Color bloom = Color(0xFFE91E63);
  static const Color wilting = Color(0xFFBCAAA4);

  // Background
  static const Color backgroundLight = Color(0xFFFFF8E1);
  static const Color backgroundDark = Color(0xFF1B5E20);
  static const Color cardDark = Color(0xFF2E7D32);

  // Text
  static const Color textDark = Color(0xFF212121);
  static const Color textMedium = Color(0xFF616161);
  static const Color textLight = Color(0xFF9E9E9E);

  // Border
  static const Color border = Color(0xFFE0E0E0);
  static const Color borderLight = Color(0xFFF5F5F5);

  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient gardenGradient = LinearGradient(
    colors: [Color(0xFF81C784), Color(0xFFA5D6A7), Color(0xFFC8E6C9)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
