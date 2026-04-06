import 'package:flutter/material.dart';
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

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color,
    this.gradient,
    this.textColor,
    this.width,
    this.height = 45,
    this.isLoading = false,
    this.fontSize,
    this.fontFamily,
    this.icon,
    this.iconAtEnd = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool useGradient = color == null;
    final Gradient? effectiveGradient = useGradient
        ? (gradient ?? AppColors.primaryGradient)
        : null;

    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: effectiveGradient,
          color: color,
          borderRadius: BorderRadius.circular(AppStyles.radiusSm),
          boxShadow: [
            if (!isLoading)
              BoxShadow(
                color: AppColors.SHADOW_MEDIUM,
                offset: const Offset(0, 4),
                blurRadius: 16,
              ),
          ],
        ),
        child: MaterialButton(
          onPressed: isLoading ? null : onPressed,
          color: Colors.transparent,
          textColor: textColor ?? AppColors.textColorInverse,
          elevation: 0,
          highlightElevation: 0,
          hoverElevation: 0,
          focusElevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppStyles.radiusMd),
          ),
          child: isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: AppColors.surface,
                    strokeWidth: 2,
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (icon != null && !iconAtEnd) ...[
                      Icon(icon, color: textColor ?? Colors.white, size: 18),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      text,
                      style: AppStyles.buttonText.copyWith(
                        color: textColor ?? AppColors.textColorInverse,
                        fontSize: fontSize ?? 16,
                        letterSpacing: 16 * 0.03,
                        fontFamily: fontFamily,
                      ),
                    ),
                    if (icon != null && iconAtEnd) ...[
                      const SizedBox(width: 8),
                      Icon(icon, color: textColor ?? Colors.white, size: 18),
                    ],
                  ],
                ),
        ),
      ),
    );
  }
}
