import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../values/app_colors.dart';

class AppThemes {
  AppThemes._();

  static final lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.lightBackground,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.lightSurface,
      onPrimary: Colors.white,
      onSurface: AppColors.lightOnSurface,
    ),
    textTheme: GoogleFonts.cormorantGaramondTextTheme().copyWith(
      bodyLarge: GoogleFonts.inter(
        color: AppColors.lightOnBackground,
        fontSize: 16,
      ),
      bodyMedium: GoogleFonts.inter(
        color: AppColors.lightOnBackground,
        fontSize: 14,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: const IconThemeData(color: AppColors.textPrimary),
      titleTextStyle: GoogleFonts.cormorantGaramond(
        color: AppColors.textPrimary,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
  );

  static final darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.darkBackground,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.darkSurface,
      onPrimary: Colors.white,
      onSurface: AppColors.darkOnSurface,
    ),
    textTheme: GoogleFonts.cormorantGaramondTextTheme(
      ThemeData.dark().textTheme,
    ).copyWith(
      bodyLarge: GoogleFonts.inter(
        color: AppColors.darkOnBackground,
        fontSize: 16,
      ),
      bodyMedium: GoogleFonts.inter(
        color: AppColors.darkOnBackground,
        fontSize: 14,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.white),
      titleTextStyle: GoogleFonts.cormorantGaramond(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
  );

  static Gradient goldGradient = const LinearGradient(
    colors: [AppColors.goldGradientStart, AppColors.goldGradientEnd],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static Gradient premiumGradient = const LinearGradient(
    colors: [AppColors.premiumGradientStart, AppColors.premiumGradientEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static Gradient warmGradient = const LinearGradient(
    colors: [AppColors.warmGradientStart, AppColors.warmGradientEnd],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static Gradient lightGradient = const LinearGradient(
    colors: [AppColors.lightGradientStart, AppColors.lightGradientEnd],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
