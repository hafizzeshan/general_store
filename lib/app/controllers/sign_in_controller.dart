import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/models/api_exception.dart';
import '../data/services/auth_service.dart';
import '../routes/app_pages.dart';
import '../../core/widgets/custom_snackbar.dart';
import '../../core/values/app_strings.dart';
import 'auth_controller.dart';

class SignInController extends GetxController {
  late TextEditingController employeeIdController;
  late TextEditingController passwordController;

  final isPasswordVisible = false.obs;
  final isLoading = false.obs;

  final AuthService _authService = AuthService();

  @override
  void onInit() {
    super.onInit();
    employeeIdController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void onClose() {
    employeeIdController.dispose();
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

      final loginResponse = await _authService.login(
        employeeId: employeeIdController.text.trim(),
        password: passwordController.text.trim(),
        deviceId: 'mobile-app-android-v1.0',
        fcmToken: 'YOUR_FCM_TOKEN',
      );

      // Persist user in global auth state
      Get.find<AuthController>().setUser(loginResponse.user);

      CustomSnackBar.showSuccess(
        message:
            '${AppStrings.welcomeBackMessage} ${loginResponse.user.fullName}',
      );

      Get.offAllNamed(Routes.HOME);
    } on ApiException catch (e) {
      if (e.isEmailNotVerified) {
        CustomSnackBar.showInfo(message: e.message);
        Get.toNamed(
          Routes.OTP_VERIFICATION,
          arguments: {
            'email': e.details?['email'] ?? '',
            'employee_id': employeeIdController.text.trim(),
            'isEmailVerification': true,
          },
        );
      } else {
        CustomSnackBar.showError(message: e.message);
      }
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  bool _validateInputs() {
    final employeeId = employeeIdController.text.trim();
    final password = passwordController.text.trim();

    if (employeeId.isEmpty) {
      CustomSnackBar.showError(message: AppStrings.enterStoreId);
      return false;
    }

    if (password.isEmpty) {
      CustomSnackBar.showError(message: AppStrings.enterPassword);
      return false;
    }

    if (password.length < 8) {
      CustomSnackBar.showError(message: AppStrings.passwordMinLength8);
      return false;
    }

    return true;
  }

  void navigateToForgotPassword() {
    Get.toNamed(Routes.FORGOT_PASSWORD);
  }

  void navigateToSignUp() {
    Get.toNamed(Routes.SIGN_UP);
  }
}
