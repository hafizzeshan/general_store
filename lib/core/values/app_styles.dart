import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppStyles {
  AppStyles._();

  // ============================================================================
  // DESIGN SYSTEM - SPACING
  // ============================================================================
  static const double spaceXs = 4.0;
  static const double spaceSm = 8.0;
  static const double spaceMd = 16.0;
  static const double spaceLg = 24.0;
  static const double spaceXl = 32.0;
  static const double space2Xl = 48.0;
  static const double space3Xl = 64.0;

  // ============================================================================
  // DESIGN SYSTEM - BORDER RADIUS
  // ============================================================================
  static const double radiusSm = 12.0;
  static const double radiusMd = 16.0;
  static const double radiusLg = 20.0;
  static const double radiusXl = 28.0;
  static const double radiusFull = 9999.0;

  // ============================================================================
  // DESIGN SYSTEM - TYPOGRAPHY
  // ============================================================================
  static TextStyle get textH1 => GoogleFonts.cormorantGaramond(
        fontSize: 48,
        height: 56 / 48,
        fontWeight: FontWeight.bold,
        letterSpacing: -0.02 * 48,
        color: AppColors.textColorPrimary,
      );

  static TextStyle get textH2 => GoogleFonts.cormorantGaramond(
        fontSize: 36,
        height: 44 / 36,
        fontWeight: FontWeight.bold,
        letterSpacing: -0.01 * 36,
        color: AppColors.textColorPrimary,
      );

  static TextStyle get textH3 => GoogleFonts.cormorantGaramond(
        fontSize: 28,
        height: 36 / 28,
        fontWeight: FontWeight.w600,
        color: AppColors.textColorPrimary,
      );

  static TextStyle get textH4 => GoogleFonts.cormorantGaramond(
        fontSize: 24,
        height: 32 / 24,
        fontWeight: FontWeight.w600,
        color: AppColors.textColorPrimary,
      );

  static TextStyle get textH5 => GoogleFonts.cormorantGaramond(
        fontSize: 20,
        height: 28 / 20,
        fontWeight: FontWeight.w600,
        color: AppColors.textColorPrimary,
      );

  static TextStyle get textH6 => GoogleFonts.cormorantGaramond(
        fontSize: 18,
        height: 24 / 18,
        fontWeight: FontWeight.w600,
        color: AppColors.textColorPrimary,
      );

  static TextStyle get textBody => GoogleFonts.inter(
        fontSize: 16,
        height: 24 / 16,
        color: AppColors.textColorSecondary,
      );

  static TextStyle get textSmall => GoogleFonts.inter(
        fontSize: 14,
        height: 20 / 14,
        color: AppColors.textColorSecondary,
      );

  // ============================================================================
  // LEGACY TYPOGRAPHY ALIASES
  // ============================================================================
  static TextStyle heading1 = textH4.copyWith(
    color: AppColors.background,
    fontWeight: FontWeight.bold,
  );

  static TextStyle heading2 = textH5.copyWith(color: AppColors.background);

  static TextStyle bodyText = textBody.copyWith(
    color: AppColors.background.withValues(alpha: 0.8),
  );

  static TextStyle bodyTextSmall = textSmall.copyWith(
    color: AppColors.background.withValues(alpha: 0.6),
  );

  static TextStyle buttonText = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
  );
}
