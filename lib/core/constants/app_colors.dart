import 'package:flutter/material.dart';

/// ScrimPulse High-Contrast Esports Color Palette
/// Designed for OLED deep blacks with glowing Neon accents
class AppColors {
  // Backgrounds
  static const Color background = Color(0xFF0F1319);
  static const Color surface = Color(0xFF181F29);
  static const Color surfaceElevated = Color(0xFF222D39);
  static const Color surfaceBorder = Color(0xFF344352);

  // Neon Accents
  static const Color neonYellow = Color(0xFF8FE3D4); // BGMI Primary Glow
  static const Color neonCyan = Color(0xFFA6BCF7); // Secondary Highlight
  static const Color neonOrange =
      Color(0xFFFFB277); // Air Drop / Live Match Alert
  static const Color neonRed = Color(0xFFFF8190); // Danger / Zone Alert

  // Esports & Medals
  static const Color goldWWCD =
      Color(0xFFFFD700); // Winner Winner Chicken Dinner
  static const Color silverRank = Color(0xFFC0C0C0);
  static const Color bronzeRank = Color(0xFFCD7F32);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF9EABB9);
  static const Color textMuted = Color(0xFF93A2B4);

  // Map Colors
  static const Color mapErangel = Color(0xFF2E7D32); // Forest Green
  static const Color mapMiramar = Color(0xFFE65100); // Desert Sand/Amber
  static const Color mapSanhok = Color(0xFF00897B); // Tropical Teal
  static const Color mapRondo = Color(0xFF6A1B9A); // Modern Neon Violet

  // Gradients
  static const LinearGradient liveBadgeGradient = LinearGradient(
    colors: [Color(0xFFFF8190), Color(0xFFFFB277)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardHeaderGradient = LinearGradient(
    colors: [Color(0xFF222D39), Color(0xFF181F29)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient neonGlowGradient = LinearGradient(
    colors: [neonYellow, neonCyan],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
