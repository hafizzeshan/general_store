import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_pages.dart';
import '../../core/widgets/custom_snackbar.dart';
import '../../core/values/app_strings.dart';

class SignInController extends GetxController {
  late TextEditingController storeIdController;
  late TextEditingController passwordController;

  final isPasswordVisible = false.obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    storeIdController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void onClose() {
    storeIdController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> signIn() async {
    if (!_validateInputs()) return;

    try {
      isLoading.value = true;

      // TODO: Implement API call
      await Future.delayed(const Duration(seconds: 2));

      CustomSnackBar.showSuccess(message: AppStrings.welcomeBackMessage);
      // TODO: Navigate to dashboard after successful login
      // Get.offAllNamed(Routes.DASHBOARD);
    } catch (e) {
      CustomSnackBar.showError(message: '${AppStrings.unexpectedError}: $e');
    } finally {
      isLoading.value = false;
    }
  }

  bool _validateInputs() {
    final storeId = storeIdController.text.trim();
    final password = passwordController.text.trim();

    if (storeId.isEmpty) {
      CustomSnackBar.showError(message: AppStrings.enterStoreId);
      return false;
    }

    if (password.isEmpty) {
      CustomSnackBar.showError(message: AppStrings.enterPassword);
      return false;
    }

    if (password.length < 6) {
      CustomSnackBar.showError(message: AppStrings.passwordMinLength6);
      return false;
    }

    return true;
  }

  void navigateToForgotPassword() {
    Get.toNamed(Routes.FORGOT_PASSWORD);
  }
}
