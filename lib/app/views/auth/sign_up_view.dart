import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/values/app_styles.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../controllers/sign_up_controller.dart';
import '../../../core/values/app_strings.dart';

class SignUpView extends GetView<SignUpController> {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.bgMain,
      body: SafeArea(
        child: Column(
          children: [
            // Back button
            _buildBackButton(size),

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.08),
                  child: Column(
                    children: [
                      SizedBox(height: size.height * 0.02),

                      // Icon
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: AppColors.emeraldLight,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(Icons.person_add_outlined, size: 28, color: AppColors.emerald),
                      ),

                      const SizedBox(height: 16),

                      Text(
                        AppStrings.createAccount,
                        style: GoogleFonts.inter(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppStrings.joinApp,
                        style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary),
                      ),

                      SizedBox(height: size.height * 0.03),

                      // Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: AppStyles.cardDecoration,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _FieldLabel('${AppStrings.employeeId} *'),
                            const SizedBox(height: 8),
                            CustomTextField(
                              controller: controller.employeeIdController,
                              hintText: 'e.g. AB1#X9',
                              prefixIcon: Icons.badge_outlined,
                              maxLength: 10,
                            ),

                            const SizedBox(height: 18),
                            _FieldLabel('${AppStrings.fullName} *'),
                            const SizedBox(height: 8),
                            CustomTextField(
                              controller: controller.fullNameController,
                              hintText: AppStrings.fullName,
                              prefixIcon: Icons.person_outline,
                              inputFormatters: [LengthLimitingTextInputFormatter(255)],
                            ),

                            const SizedBox(height: 18),
                            _FieldLabel(AppStrings.phoneNumber),
                            const SizedBox(height: 8),
                            CustomTextField(
                              controller: controller.phoneController,
                              hintText: '${AppStrings.phoneNumber} (optional)',
                              prefixIcon: Icons.phone_outlined,
                              keyboardType: TextInputType.phone,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(20),
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                            ),

                            const SizedBox(height: 18),
                            _FieldLabel('${AppStrings.password} *'),
                            const SizedBox(height: 8),
                            Obx(() => CustomTextField(
                              controller: controller.passwordController,
                              hintText: 'Min 8 characters',
                              prefixIcon: Icons.lock_outline,
                              isPassword: !controller.isPasswordVisible.value,
                              suffixIcon: GestureDetector(
                                onTap: controller.togglePasswordVisibility,
                                child: Icon(
                                  controller.isPasswordVisible.value
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: AppColors.textMuted,
                                  size: 20,
                                ),
                              ),
                            )),

                            SizedBox(height: size.height * 0.03),

                            Obx(() => CustomButton(
                              text: AppStrings.signUp,
                              onPressed: controller.signUp,
                              isLoading: controller.isLoading.value,
                            )),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            AppStrings.alreadyHaveAccount,
                            style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary),
                          ),
                          GestureDetector(
                            onTap: controller.navigateToSignIn,
                            child: Text(
                              AppStrings.signIn,
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.emerald,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: size.height * 0.06),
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

  Widget _buildBackButton(Size size) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.04, vertical: 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: AppColors.bgCard,
                borderRadius: BorderRadius.circular(AppStyles.radiusSm),
                border: Border.all(color: AppColors.border),
              ),
              child: const Icon(Icons.arrow_back, size: 18, color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: AppColors.textPrimary,
      ),
    );
  }
}
