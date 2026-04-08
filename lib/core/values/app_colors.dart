import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ============================================================================
  // G STORE DESIGN SYSTEM - POS PROFESSIONAL PALETTE
  // ============================================================================

  // Primary Greens
  static const Color emerald = Color(0xFF16A34A);
  static const Color emeraldDark = Color(0xFF166534);
  static const Color emeraldLight = Color(0xFFDCFCE7);
  static const Color emeraldMuted = Color(0xFF4ADE80);

  // Backgrounds
  static const Color bgMain = Color(0xFFF1F5F9);
  static const Color bgCard = Color(0xFFFFFFFF);
  static const Color bgSection = Color(0xFFF8FAFC);
  static const Color bgDark = Color(0xFF0F172A);
  static const Color bgDarkCard = Color(0xFF1E293B);

  // Text Colors
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted = Color(0xFF94A3B8);
  static const Color textInverse = Color(0xFFFFFFFF);

  // Borders & Dividers
  static const Color border = Color(0xFFE2E8F0);
  static const Color borderFocus = Color(0xFF16A34A);
  static const Color divider = Color(0xFFF1F5F9);

  // Semantic Colors
  static const Color success = Color(0xFF16A34A);
  static const Color error = Color(0xFFDC2626);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF3B82F6);

  // Semantic Light Backgrounds
  static const Color successLight = Color(0xFFDCFCE7);
  static const Color errorLight = Color(0xFFFEE2E2);
  static const Color warningLight = Color(0xFFFEF3C7);
  static const Color infoLight = Color(0xFFDBEAFE);

  // Shadows
  static const Color shadowLight = Color(0x0A000000);
  static const Color shadowMedium = Color(0x14000000);

  // ============================================================================
  // ALIASES (backwards compat with existing widgets)
  // ============================================================================
  static const Color primary = emerald;
  static const Color primaryLight = emeraldLight;
  static const Color primaryDark = emeraldDark;
  static const Color secondary = textPrimary;

  static const Color background = bgMain;
  static const Color surface = bgCard;

  static const Color champagne = emerald;
  static const Color champagneLight = emeraldMuted;
  static const Color bronze = emeraldDark;

  static const Color BG_APP = bgMain;
  static const Color BG_CARD = bgCard;
  static const Color BG_SECTION = bgSection;
  static const Color BG_APP_DARK = bgDark;
  static const Color BG_CARD_DARK = bgDarkCard;

  static const Color TEXT_PRIMARY = textPrimary;
  static const Color TEXT_SECONDARY = textSecondary;
  static const Color TEXT_MUTED = textMuted;
  static const Color TEXT_INVERTED = textInverse;

  static const Color PRIMARY_GOLD = emerald;
  static const Color GOLD_SECONDARY = emeraldDark;
  static const Color GOLD_LIGHT = Color(0x1A16A34A);

  static const Color BORDER_DEFAULT = border;
  static const Color BORDER_FOCUS = borderFocus;
  static const Color BORDER_DARK = Color(0x4D16A34A);

  static const Color SUCCESS = success;
  static const Color WARNING = warning;
  static const Color ERROR = error;
  static const Color INFO = info;

  static const Color SHADOW_SOFT = Color(0x0A16A34A);
  static const Color SHADOW_MEDIUM = Color(0x1416A34A);

  static const Color colorSuccess = success;
  static const Color colorWarning = warning;
  static const Color colorError = error;
  static const Color colorInfo = info;

  static const Color textColorPrimary = textPrimary;
  static const Color textColorSecondary = textSecondary;
  static const Color textColorTertiary = textMuted;
  static const Color textColorInverse = textInverse;

  static const Color lightBackground = bgMain;
  static const Color lightSurface = bgCard;
  static const Color lightOnBackground = textPrimary;
  static const Color lightOnSurface = textPrimary;

  static const Color darkBackground = bgDark;
  static const Color darkSurface = bgDarkCard;
  static const Color darkOnBackground = Color(0xFFF8FAFC);
  static const Color darkOnSurface = Color(0xFFE2E8F0);

  static const Color tabBackground = bgSection;
  static const Color tabInactive = textMuted;

  static const Color pearl = bgMain;
  static const Color cream = bgSection;
  static const Color charcoal = bgDark;
  static const Color charcoalLight = bgDarkCard;
  static const Color stone = border;
  static const Color warmGrey = Color(0xFFCBD5E1);

  static const Color goldGradientStart = emerald;
  static const Color goldGradientEnd = emeraldDark;
  static const Color premiumGradientStart = emerald;
  static const Color premiumGradientEnd = emeraldDark;
  static const Color warmGradientStart = emeraldMuted;
  static const Color warmGradientEnd = emerald;
  static const Color lightGradientStart = bgCard;
  static const Color lightGradientEnd = bgMain;

  static const Color errorLightAlias = errorLight;

  static Color withOpacity(Color color, double opacity) {
    return color.withValues(alpha: opacity);
  }

  static Color shadow(double opacity) {
    return emerald.withValues(alpha: opacity);
  }

  static LinearGradient get primaryGradient {
    return const LinearGradient(
      colors: [emerald, emeraldDark],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );
  }
}
