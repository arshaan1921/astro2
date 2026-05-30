import 'package:flutter/material.dart';

class AppColors {
  // Primary background: Dark purple to black gradients
  static const Color primaryBg = Color(0xFF12012A);
  static const Color secondaryBg = Color(0xFF1A1A2E);
  static const Color surfaceColor = Color(0xFF16213E);

  // Accent colors: Gold
  static const Color goldAccent = Color(0xFFFFD700);
  static const Color goldLight = Color(0xFFFFE57F);
  static const Color goldDark = Color(0xFFB8860B);

  // Soft glow effects
  static const Color glowColor = Color(0x40FFD700);
  
  // Text colors
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.white70;
  static const Color textGold = Color(0xFFFFD700);

  // Gradient
  static const LinearGradient premiumGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF12012A),
      Color(0xFF000000),
    ],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFD700),
      Color(0xFFB8860B),
    ],
  );
}
