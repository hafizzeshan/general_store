import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../values/app_colors.dart';
import '../values/app_styles.dart';

class CustomSnackBar {
  static void showError({String title = "Error", required String message}) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.error,
      colorText: Colors.white,
      icon: const Icon(Icons.error_outline, color: Colors.white, size: 22),
      margin: const EdgeInsets.all(AppStyles.spaceMd),
      borderRadius: AppStyles.radiusMd,
      duration: const Duration(seconds: 4),
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOutCubic,
    );
  }

  static void showSuccess({String title = "Success", required String message}) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.emeraldDark,
      colorText: Colors.white,
      icon: const Icon(Icons.check_circle_outline, color: Colors.white, size: 22),
      margin: const EdgeInsets.all(AppStyles.spaceMd),
      borderRadius: AppStyles.radiusMd,
      duration: const Duration(seconds: 3),
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOutCubic,
    );
  }

  static void showInfo({String title = "Info", required String message}) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.info,
      colorText: Colors.white,
      icon: const Icon(Icons.info_outline, color: Colors.white, size: 22),
      margin: const EdgeInsets.all(AppStyles.spaceMd),
      borderRadius: AppStyles.radiusMd,
      duration: const Duration(seconds: 3),
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOutCubic,
    );
  }
}
