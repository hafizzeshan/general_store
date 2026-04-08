import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/values/app_styles.dart';
import '../../../core/values/app_strings.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../controllers/profile_controller.dart';

class ChangePasswordProfileView extends StatelessWidget {
  const ChangePasswordProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final controller = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: AppColors.bgMain,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.04, vertical: 8),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Container(
                      width: 38, height: 38,
                      decoration: BoxDecoration(
                        color: AppColors.bgCard,
                        borderRadius: BorderRadius.circular(AppStyles.radiusSm),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(Icons.arrow_back, size: 18, color: AppColors.textPrimary),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Text(AppStrings.changePassword, style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
                  child: Column(
                    children: [
                      const SizedBox(height: 24),

                      Container(
                        width: 56, height: 56,
                        decoration: BoxDecoration(
                          color: AppColors.emeraldLight,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(Icons.lock_outline, size: 28, color: AppColors.emerald),
                      ),

                      const SizedBox(height: 24),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: AppStyles.cardDecoration,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _FieldLabel(AppStrings.currentPassword),
                            const SizedBox(height: 8),
                            Obx(() => CustomTextField(
                              controller: controller.currentPasswordController,
                              hintText: AppStrings.currentPassword,
                              prefixIcon: Icons.lock_outline,
                              isPassword: !controller.isCurrentPasswordVisible.value,
                              suffixIcon: GestureDetector(
                                onTap: () => controller.isCurrentPasswordVisible.value = !controller.isCurrentPasswordVisible.value,
                                child: Icon(controller.isCurrentPasswordVisible.value ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: AppColors.textMuted, size: 20),
                              ),
                            )),

                            const SizedBox(height: 18),
                            _FieldLabel(AppStrings.newPassword),
                            const SizedBox(height: 8),
                            Obx(() => CustomTextField(
                              controller: controller.newPasswordController,
                              hintText: 'Min 8 characters',
                              prefixIcon: Icons.lock_reset,
                              isPassword: !controller.isNewPasswordVisible.value,
                              suffixIcon: GestureDetector(
                                onTap: () => controller.isNewPasswordVisible.value = !controller.isNewPasswordVisible.value,
                                child: Icon(controller.isNewPasswordVisible.value ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: AppColors.textMuted, size: 20),
                              ),
                            )),

                            const SizedBox(height: 18),
                            _FieldLabel(AppStrings.confirmPassword),
                            const SizedBox(height: 8),
                            Obx(() => CustomTextField(
                              controller: controller.confirmPasswordController,
                              hintText: AppStrings.confirmPassword,
                              prefixIcon: Icons.lock_reset,
                              isPassword: !controller.isConfirmPasswordVisible.value,
                              suffixIcon: GestureDetector(
                                onTap: () => controller.isConfirmPasswordVisible.value = !controller.isConfirmPasswordVisible.value,
                                child: Icon(controller.isConfirmPasswordVisible.value ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: AppColors.textMuted, size: 20),
                              ),
                            )),

                            const SizedBox(height: 28),
                            Obx(() => CustomButton(text: AppStrings.changePassword, onPressed: controller.changePassword, isLoading: controller.isChangingPassword.value)),
                          ],
                        ),
                      ),

                      SizedBox(height: size.height * 0.05),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);
  @override
  Widget build(BuildContext context) {
    return Text(text, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textPrimary));
  }
}
