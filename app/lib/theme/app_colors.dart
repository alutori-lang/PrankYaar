import 'package:flutter/material.dart';

class AppColors {
  static const Color bgBase = Color(0xFF0A0A0A);
  static const Color bgSurface = Color(0xFF1A1A1A);
  static const Color bgSurface2 = Color(0xFF242428);

  static const Color primary = Color(0xFFFF4500);
  static const Color primaryGlow = Color(0xFFFF6A33);
  static const Color secondary = Color(0xFFFF2E2E);

  static const Color success = Color(0xFF25D366);
  static const Color danger = Color(0xFFEB4335);

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFA0A0A0);
  static const Color textMuted = Color(0xFF6B6B72);

  static const Color accentGold = Color(0xFFFFD700);
  static const Color border = Color(0x14FFFFFF);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF4500), Color(0xFFFF2E2E)],
  );

  static const LinearGradient trendingGradient1 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF4500), Color(0xFF991A00)],
  );

  static const LinearGradient trendingGradient2 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF2E6A), Color(0xFF8A0033)],
  );

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF4500), Color(0xFF8B0000)],
  );
}
