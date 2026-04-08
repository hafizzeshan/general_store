import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../values/app_colors.dart';
import '../values/app_styles.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? color;
  final Gradient? gradient;
  final Color? textColor;
  final double? width;
  final double? height;
  final bool isLoading;
  final double? fontSize;
  final String? fontFamily;
  final IconData? icon;
  final bool iconAtEnd;
  final bool outlined;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color,
    this.gradient,
    this.textColor,
    this.width,
    this.height = 48,
    this.isLoading = false,
    this.fontSize,
    this.fontFamily,
    this.icon,
    this.iconAtEnd = false,
    this.outlined = false,
  });

  @override
  Widget build(BuildContext context) {
    if (outlined) {
      return SizedBox(
        width: width ?? double.infinity,
        height: height,
        child: OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: color ?? AppColors.emerald),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppStyles.radiusMd),
            ),
          ),
          child: _buildChild(textColor ?? color ?? AppColors.emerald),
        ),
      );
    }

    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: color == null ? (gradient ?? AppColors.primaryGradient) : null,
          color: color,
          borderRadius: BorderRadius.circular(AppStyles.radiusMd),
          boxShadow: [
            if (!isLoading)
              BoxShadow(
                color: (color ?? AppColors.emerald).withValues(alpha: 0.25),
                offset: const Offset(0, 4),
                blurRadius: 12,
              ),
          ],
        ),
        child: MaterialButton(
          onPressed: isLoading ? null : onPressed,
          color: Colors.transparent,
          elevation: 0,
          highlightElevation: 0,
          hoverElevation: 0,
          focusElevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppStyles.radiusMd),
          ),
          child: _buildChild(textColor ?? AppColors.textInverse),
        ),
      ),
    );
  }

  Widget _buildChild(Color effectiveTextColor) {
    if (isLoading) {
      return SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          color: effectiveTextColor,
          strokeWidth: 2,
        ),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null && !iconAtEnd) ...[
          Icon(icon, color: effectiveTextColor, size: 18),
          const SizedBox(width: 8),
        ],
        Text(
          text,
          style: GoogleFonts.inter(
            color: effectiveTextColor,
            fontSize: fontSize ?? 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
        if (icon != null && iconAtEnd) ...[
          const SizedBox(width: 8),
          Icon(icon, color: effectiveTextColor, size: 18),
        ],
      ],
    );
  }
}
