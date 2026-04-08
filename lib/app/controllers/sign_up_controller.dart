import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/services/auth_service.dart';
import '../routes/app_pages.dart';
import '../../core/widgets/custom_snackbar.dart';
import '../../core/values/app_strings.dart';

class SignUpController extends GetxController {
  late TextEditingController employeeIdController;
  late TextEditingController fullNameController;
  late TextEditingController phoneController;
  late TextEditingController passwordController;

  final isPasswordVisible = false.obs;
  final isLoading = false.obs;

  final AuthService _authService = AuthService();

  @override
  void onInit() {
    super.onInit();
    employeeIdController = TextEditingController();
    fullNameController = TextEditingController();
    phoneController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void onClose() {
    employeeIdController.dispose();
    fullNameController.dispose();
    phoneController.dispose();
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

      await _authService.register(
        employeeId: employeeIdController.text.trim(),
        password: passwordController.text.trim(),
        fullName: fullNameController.text.trim(),
        phoneNumber: phoneController.text.trim().isNotEmpty
            ? phoneController.text.trim()
            : null,
      );

      CustomSnackBar.showSuccess(message: AppStrings.accountCreatedSuccess);
      Get.offAllNamed(Routes.SIGN_IN);
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  bool _validateInputs() {
    final employeeId = employeeIdController.text.trim();
    final name = fullNameController.text.trim();
    final password = passwordController.text.trim();

    if (employeeId.isEmpty) {
      CustomSnackBar.showError(message: AppStrings.employeeIdRequired);
      return false;
    }
    if (employeeId.length > 10) {
      CustomSnackBar.showError(message: AppStrings.employeeIdMaxLength);
      return false;
    }
    final hasLetter = RegExp(r'[a-zA-Z]').hasMatch(employeeId);
    final hasDigit = RegExp(r'[0-9]').hasMatch(employeeId);
    final hasSpecial = RegExp(r'[^a-zA-Z0-9]').hasMatch(employeeId);
    if (!hasLetter || !hasDigit || !hasSpecial) {
      CustomSnackBar.showError(message: AppStrings.employeeIdFormat);
      return false;
    }

    if (name.isEmpty) {
      CustomSnackBar.showError(message: AppStrings.enterFullName);
      return false;
    }
    if (name.length < 2) {
      CustomSnackBar.showError(message: 'Name must be at least 2 characters');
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
