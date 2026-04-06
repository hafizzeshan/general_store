import 'package:flutter/material.dart';
import '../values/app_colors.dart';

class CustomLoader extends StatelessWidget {
  final double size;
  final Color? color;
  final double strokeWidth;

  const CustomLoader({
    super.key,
    this.size = 40,
    this.color,
    this.strokeWidth = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: size,
        height: size,
        child: CircularProgressIndicator(
          color: color ?? AppColors.PRIMARY_GOLD,
          strokeWidth: strokeWidth,
        ),
      ),
    );
  }

  static Widget fullScreen({Color? backgroundColor}) {
    return Container(
      color: backgroundColor ?? Colors.black.withValues(alpha: 0.3),
      child: const Center(
        child: CustomLoader(),
      ),
    );
  }
}
