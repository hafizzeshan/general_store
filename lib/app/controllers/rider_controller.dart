import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/models/rider_model.dart';
import '../data/services/rider_service.dart';
import '../../core/widgets/custom_snackbar.dart';
import '../../core/values/app_strings.dart';

class RiderController extends GetxController {
  final riders = <RiderModel>[].obs;
  final isLoading = false.obs;
  final isSubmitting = false.obs;

  late TextEditingController fullNameController;
  late TextEditingController phoneController;
  late TextEditingController emailController;

  final RiderService _riderService = RiderService();

  @override
  void onInit() {
    super.onInit();
    fullNameController = TextEditingController();
    phoneController = TextEditingController();
    emailController = TextEditingController();
    loadRiders();
  }

  @override
  void onClose() {
    fullNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    super.onClose();
  }

  Future<void> loadRiders() async {
    try {
      isLoading.value = true;
      riders.value = await _riderService.listRiders();
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void clearForm() {
    fullNameController.clear();
    phoneController.clear();
    emailController.clear();
  }

  void populateForm(RiderModel rider) {
    fullNameController.text = rider.fullName;
    phoneController.text = rider.phoneNumber;
    emailController.text = rider.email ?? '';
  }

  Future<void> createRider() async {
    if (!_validate()) return;

    try {
      isSubmitting.value = true;
      await _riderService.createRider(
        fullName: fullNameController.text.trim(),
        phoneNumber: phoneController.text.trim(),
        email: emailController.text.trim().isNotEmpty
            ? emailController.text.trim()
            : null,
      );
      CustomSnackBar.showSuccess(message: AppStrings.riderCreated);
      clearForm();
      await loadRiders();
      Get.back();
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> updateRider(String riderId) async {
    if (!_validate()) return;

    try {
      isSubmitting.value = true;
      await _riderService.updateRider(
        riderId,
        fullName: fullNameController.text.trim(),
        phoneNumber: phoneController.text.trim(),
        email: emailController.text.trim().isNotEmpty
            ? emailController.text.trim()
            : null,
      );
      CustomSnackBar.showSuccess(message: AppStrings.riderUpdated);
      await loadRiders();
      Get.back();
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> deleteRider(String riderId) async {
    try {
      await _riderService.deleteRider(riderId);
      CustomSnackBar.showSuccess(message: AppStrings.riderDeleted);
      await loadRiders();
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    }
  }

  bool _validate() {
    if (fullNameController.text.trim().isEmpty) {
      CustomSnackBar.showError(message: AppStrings.enterFullName);
      return false;
    }
    if (phoneController.text.trim().isEmpty) {
      CustomSnackBar.showError(message: AppStrings.enterPhoneNumber);
      return false;
    }
    return true;
  }
}
