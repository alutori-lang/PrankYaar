import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get dark {
    final base = ThemeData.dark();
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.bgBase,
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.bgSurface,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: null,
      ),
    );
  }

  static TextStyle poppins(
      {double size = 14,
      FontWeight weight = FontWeight.w600,
      Color color = AppColors.textPrimary,
      double letterSpacing = 0}) {
    return GoogleFonts.poppins(
      fontSize: size,
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle inter(
      {double size = 14,
      FontWeight weight = FontWeight.w400,
      Color color = AppColors.textPrimary,
      double letterSpacing = 0}) {
    return GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle gurmukhi(
      {double size = 22,
      FontWeight weight = FontWeight.w700,
      Color color = AppColors.textPrimary}) {
    return GoogleFonts.notoSansGurmukhi(
      fontSize: size,
      fontWeight: weight,
      color: color,
    );
  }

  static TextStyle nastaliq(
      {double size = 24,
      FontWeight weight = FontWeight.w700,
      Color color = AppColors.textPrimary}) {
    return GoogleFonts.notoNastaliqUrdu(
      fontSize: size,
      fontWeight: weight,
      color: color,
    );
  }
}
