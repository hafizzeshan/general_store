import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppStyles {
  AppStyles._();

  // ============================================================================
  // SPACING
  // ============================================================================
  static const double spaceXs = 4.0;
  static const double spaceSm = 8.0;
  static const double spaceMd = 16.0;
  static const double spaceLg = 24.0;
  static const double spaceXl = 32.0;
  static const double space2Xl = 48.0;
  static const double space3Xl = 64.0;

  // ============================================================================
  // BORDER RADIUS
  // ============================================================================
  static const double radiusXs = 6.0;
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 20.0;
  static const double radiusFull = 9999.0;

  // ============================================================================
  // TYPOGRAPHY - Clean sans-serif (Inter)
  // ============================================================================
  static TextStyle get textH1 => GoogleFonts.inter(
        fontSize: 32,
        height: 40 / 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        color: AppColors.textPrimary,
      );

  static TextStyle get textH2 => GoogleFonts.inter(
        fontSize: 26,
        height: 34 / 26,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: AppColors.textPrimary,
      );

  static TextStyle get textH3 => GoogleFonts.inter(
        fontSize: 22,
        height: 30 / 22,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      );

  static TextStyle get textH4 => GoogleFonts.inter(
        fontSize: 18,
        height: 26 / 18,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      );

  static TextStyle get textH5 => GoogleFonts.inter(
        fontSize: 16,
        height: 24 / 16,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      );

  static TextStyle get textH6 => GoogleFonts.inter(
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      );

  static TextStyle get textBody => GoogleFonts.inter(
        fontSize: 14,
        height: 22 / 14,
        color: AppColors.textSecondary,
      );

  static TextStyle get textSmall => GoogleFonts.inter(
        fontSize: 13,
        height: 18 / 13,
        color: AppColors.textSecondary,
      );

  static TextStyle get textCaption => GoogleFonts.inter(
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w500,
        color: AppColors.textMuted,
      );

  // ============================================================================
  // LEGACY ALIASES
  // ============================================================================
  static TextStyle heading1 = textH3.copyWith(
    color: AppColors.textInverse,
    fontWeight: FontWeight.bold,
  );

  static TextStyle heading2 = textH4.copyWith(color: AppColors.textInverse);

  static TextStyle bodyText = textBody.copyWith(
    color: AppColors.textSecondary,
  );

  static TextStyle bodyTextSmall = textSmall.copyWith(
    color: AppColors.textMuted,
  );

  static TextStyle buttonText = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.textInverse,
  );

  // ============================================================================
  // CARD DECORATION
  // ============================================================================
  static BoxDecoration get cardDecoration => BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(radiusMd),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      );

  static BoxDecoration get cardDecorationHover => BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(radiusMd),
        border: Border.all(color: AppColors.emerald.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColors.emerald.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      );
}
