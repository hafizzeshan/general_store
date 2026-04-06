import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ============================================================================
  // G STORE DESIGN SYSTEM - COLOR PALETTE
  // ============================================================================
  static const Color pearl = Color(0xFFFDFBF7);
  static const Color cream = Color(0xFFF8F6F1);
  static const Color champagne = Color(0xFFD4AF37);
  static const Color champagneLight = Color(0xFFE5C158);
  static const Color bronze = Color(0xFFCD7F32);
  static const Color charcoal = Color(0xFF2C2C2E);
  static const Color charcoalLight = Color(0xFF3C3C3E);
  static const Color stone = Color(0xFFE8E3D5);
  static const Color warmGrey = Color(0xFFC8C3B8);

  // Semantic Colors
  static const Color colorSuccess = Color(0xFF4A7C2C);
  static const Color colorWarning = Color(0xFFC49A3A);
  static const Color colorError = Color(0xFFB85450);
  static const Color colorInfo = Color(0xFF5B8FC4);

  // Text Colors
  static const Color textColorPrimary = Color(0xFF1A1A1C);
  static const Color textColorSecondary = Color(0xFF5C5850);
  static const Color textColorTertiary = Color(0xFF8B8680);
  static const Color textColorInverse = Color(0xFFFDFBF7);

  // ============================================================================
  // CONSTANTS ALIASES
  // ============================================================================
  static const Color PRIMARY_GOLD = champagne;
  static const Color GOLD_SECONDARY = bronze;
  static const Color GOLD_LIGHT = Color(0x1AD4AF37);

  static const Color BG_APP = pearl;
  static const Color BG_CARD = Colors.white;
  static const Color BG_SECTION = cream;

  static const Color BG_APP_DARK = charcoal;
  static const Color BG_CARD_DARK = charcoalLight;

  static const Color TEXT_PRIMARY = textColorPrimary;
  static const Color TEXT_SECONDARY = textColorSecondary;
  static const Color TEXT_MUTED = textColorTertiary;
  static const Color TEXT_INVERTED = textColorInverse;

  static const Color BORDER_DEFAULT = Color(0x33D4AF37);
  static const Color BORDER_FOCUS = champagne;
  static const Color BORDER_DARK = Color(0x4DD4AF37);

  static const Color SUCCESS = colorSuccess;
  static const Color WARNING = colorWarning;
  static const Color ERROR = colorError;
  static const Color INFO = colorInfo;

  static const Color SHADOW_SOFT = Color(0x1AD4AF37);
  static const Color SHADOW_MEDIUM = Color(0x1ED4AF37);

  // Compatibility Aliases
  static const Color primary = champagne;
  static const Color primaryLight = champagneLight;
  static const Color primaryDark = bronze;
  static const Color secondary = textColorPrimary;

  static const Color background = pearl;
  static const Color surface = Colors.white;

  static const Color textPrimary = textColorPrimary;
  static const Color textSecondary = textColorSecondary;
  static const Color textLight = textColorTertiary;

  static const Color goldGradientStart = champagne;
  static const Color goldGradientEnd = bronze;

  static const Color premiumGradientStart = champagne;
  static const Color premiumGradientEnd = bronze;

  static const Color warmGradientStart = champagneLight;
  static const Color warmGradientEnd = champagne;

  static const Color lightGradientStart = Colors.white;
  static const Color lightGradientEnd = pearl;

  static const Color lightBackground = pearl;
  static const Color lightSurface = Colors.white;
  static const Color lightOnBackground = textColorPrimary;
  static const Color lightOnSurface = textColorPrimary;

  static const Color darkBackground = charcoal;
  static const Color darkSurface = charcoalLight;
  static const Color darkOnBackground = pearl;
  static const Color darkOnSurface = cream;

  static const Color tabBackground = cream;
  static const Color tabInactive = textColorTertiary;

  static const Color error = colorError;
  static const Color errorLight = Color(0xFFFFEBEE);
  static const Color success = colorSuccess;
  static const Color warning = colorWarning;
  static const Color info = colorInfo;

  static const Color border = BORDER_DEFAULT;
  static const Color divider = Color(0xFFEEEEEE);

  static Color withOpacity(Color color, double opacity) {
    return color.withValues(alpha: opacity);
  }

  static Color shadow(double opacity) {
    return champagne.withValues(alpha: opacity);
  }

  static LinearGradient get primaryGradient {
    return const LinearGradient(
      colors: [champagne, bronze],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );
  }
}
