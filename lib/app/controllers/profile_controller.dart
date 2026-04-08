import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/services/auth_service.dart';
import '../../core/widgets/custom_snackbar.dart';
import '../../core/values/app_strings.dart';
import 'auth_controller.dart';

class ProfileController extends GetxController {
  late TextEditingController emailController;
  late TextEditingController fullNameController;
  late TextEditingController phoneController;
  late TextEditingController locationController;
  late TextEditingController bioController;
  late TextEditingController dobController;

  late TextEditingController currentPasswordController;
  late TextEditingController newPasswordController;
  late TextEditingController confirmPasswordController;

  final isLoading = false.obs;
  final isChangingPassword = false.obs;
  final isCurrentPasswordVisible = false.obs;
  final isNewPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;

  final AuthService _authService = AuthService();
  final AuthController _authController = Get.find<AuthController>();

  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController();
    fullNameController = TextEditingController();
    phoneController = TextEditingController();
    locationController = TextEditingController();
    bioController = TextEditingController();
    dobController = TextEditingController();
    currentPasswordController = TextEditingController();
    newPasswordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    _populateFields();
  }

  @override
  void onClose() {
    emailController.dispose();
    fullNameController.dispose();
    phoneController.dispose();
    locationController.dispose();
    bioController.dispose();
    dobController.dispose();
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  void _populateFields() {
    final user = _authController.user;
    if (user != null) {
      emailController.text = user.hasProfileEmail ? user.email! : '';
      fullNameController.text = user.fullName;
      phoneController.text = user.phoneNumber ?? '';
      locationController.text = user.location ?? '';
      bioController.text = user.bio ?? '';
      dobController.text = user.dateOfBirth ?? '';
    }
  }

  Future<void> updateProfile() async {
    final name = fullNameController.text.trim();
    if (name.isEmpty || name.length < 2) {
      CustomSnackBar.showError(message: AppStrings.enterFullName);
      return;
    }

    try {
      isLoading.value = true;

      final email = emailController.text.trim();
      final oldEmail = _authController.user?.email ?? '';
      final emailChanged = email.isNotEmpty && email != oldEmail;

      final updatedUser = await _authService.updateProfile(
        email: email.isNotEmpty ? email : null,
        fullName: name,
        phoneNumber: phoneController.text.trim().isNotEmpty
            ? phoneController.text.trim()
            : null,
        location: locationController.text.trim().isNotEmpty
            ? locationController.text.trim()
            : null,
        bio: bioController.text.trim().isNotEmpty
            ? bioController.text.trim()
            : null,
        dateOfBirth: dobController.text.trim().isNotEmpty
            ? dobController.text.trim()
            : null,
      );

      _authController.setUser(updatedUser);

      if (emailChanged) {
        CustomSnackBar.showSuccess(message: AppStrings.verificationSent);
      } else {
        CustomSnackBar.showSuccess(message: AppStrings.profileUpdated);
      }

      Get.back();
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> changePassword() async {
    final current = currentPasswordController.text.trim();
    final newPass = newPasswordController.text.trim();
    final confirm = confirmPasswordController.text.trim();

    if (current.isEmpty) {
      CustomSnackBar.showError(message: 'Please enter current password');
      return;
    }
    if (newPass.length < 8) {
      CustomSnackBar.showError(message: AppStrings.passwordMinLength8);
      return;
    }
    if (newPass != confirm) {
      CustomSnackBar.showError(message: AppStrings.passwordsDoNotMatch);
      return;
    }

    try {
      isChangingPassword.value = true;

      await _authService.changePassword(
        currentPassword: current,
        newPassword: newPass,
      );

      CustomSnackBar.showSuccess(message: AppStrings.passwordChanged);
      currentPasswordController.clear();
      newPasswordController.clear();
      confirmPasswordController.clear();
      Get.back();
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    } finally {
      isChangingPassword.value = false;
    }
  }

  Future<void> sendVerificationOtp() async {
    final email = _authController.user?.email;
    if (email == null || email.isEmpty) {
      CustomSnackBar.showError(message: AppStrings.addEmailFirst);
      return;
    }

    try {
      await _authService.resendOtp(email: email);
      CustomSnackBar.showSuccess(message: AppStrings.verificationSent);
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    }
  }
}
