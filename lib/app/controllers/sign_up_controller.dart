import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/widgets/custom_snackbar.dart';
import '../../core/values/app_strings.dart';

class SignUpController extends GetxController {
  late TextEditingController fullNameController;
  late TextEditingController phoneController;
  late TextEditingController emailController;
  late TextEditingController passwordController;

  final isPasswordVisible = false.obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fullNameController = TextEditingController();
    phoneController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void onClose() {
    fullNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> signUp() async {
    if (!_validateInputs()) return;

    try {
      isLoading.value = true;

      // TODO: Implement API call
      await Future.delayed(const Duration(seconds: 2));

      CustomSnackBar.showSuccess(message: AppStrings.accountCreatedSuccess);
      // TODO: Navigate to OTP or dashboard
    } catch (e) {
      CustomSnackBar.showError(message: '${AppStrings.unexpectedError}: $e');
    } finally {
      isLoading.value = false;
    }
  }

  bool _validateInputs() {
    final name = fullNameController.text.trim();
    final phone = phoneController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (name.isEmpty) {
      CustomSnackBar.showError(message: AppStrings.enterFullName);
      return false;
    }
    if (name.length > 15) {
      CustomSnackBar.showError(message: AppStrings.nameMaxLength15);
      return false;
    }
    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(name)) {
      CustomSnackBar.showError(message: AppStrings.nameLettersSpacesOnly);
      return false;
    }

    if (phone.isEmpty) {
      CustomSnackBar.showError(message: AppStrings.enterPhoneNumber);
      return false;
    }
    if (phone.length > 11) {
      CustomSnackBar.showError(message: AppStrings.phoneNumberMaxLength11);
      return false;
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(phone)) {
      CustomSnackBar.showError(message: AppStrings.phoneNumberDigitsOnly);
      return false;
    }

    if (!GetUtils.isEmail(email)) {
      CustomSnackBar.showError(message: AppStrings.enterValidEmail);
      return false;
    }

    if (password.length < 8) {
      CustomSnackBar.showError(message: AppStrings.passwordMinLength8);
      return false;
    }

    return true;
  }

  void navigateToSignIn() {
    Get.back();
  }
}
