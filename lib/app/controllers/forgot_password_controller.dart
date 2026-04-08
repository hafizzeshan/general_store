import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/services/auth_service.dart';
import '../routes/app_pages.dart';
import '../../core/values/app_strings.dart';
import '../../core/widgets/custom_snackbar.dart';

class ForgotPasswordController extends GetxController {
  late TextEditingController emailController;
  final isLoading = false.obs;

  final AuthService _authService = AuthService();

  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController();
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }

  Future<void> sendOtp() async {
    final email = emailController.text.trim();
    if (!GetUtils.isEmail(email)) {
      CustomSnackBar.showError(message: AppStrings.enterValidEmail);
      return;
    }

    try {
      isLoading.value = true;

      await _authService.forgotPassword(email: email);

      CustomSnackBar.showSuccess(
        message: '${AppStrings.otpSent} $email',
      );

      Get.toNamed(Routes.OTP_VERIFICATION, arguments: {
        'email': email,
        'isForgotPassword': true,
      });
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void navigateToSignIn() {
    Get.back();
  }
}
