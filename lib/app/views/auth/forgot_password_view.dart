import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/custom_text.dart';
import '../../controllers/forgot_password_controller.dart';
import '../../../core/values/app_strings.dart';
import '../../../core/values/app_styles.dart';

class ForgotPasswordView extends GetView<ForgotPasswordController> {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.BG_APP,
      body: SafeArea(
        child: Column(
          children: [
            // Back button row
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.04,
                vertical: 8,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(AppStyles.radiusSm),
                        border:
                            Border.all(color: Colors.grey.withValues(alpha: 0.2)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        size: 20,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.08),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: size.height * 0.04),

                      // Title
                      CustomText(
                        AppStrings.resetPassword,
                        fontSize: size.width * 0.095,
                        fontWeight: FontWeight.w700,
                        color: AppColors.TEXT_PRIMARY,
                        textAlign: TextAlign.center,
                        fontFamily: 'Cormorant Garamond',
                      ),

                      SizedBox(height: size.height * 0.015),

                      // Subtitle
                      CustomText(
                        AppStrings.resetPasswordSubtitleOtp,
                        color: AppColors.TEXT_SECONDARY,
                        textAlign: TextAlign.center,
                        style: AppStyles.textBody,
                      ),

                      SizedBox(height: size.height * 0.08),

                      // Email TextField
                      CustomTextField(
                        controller: controller.emailController,
                        hintText: AppStrings.emailAddress,
                        prefixIcon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                      ),

                      SizedBox(height: size.height * 0.05),

                      // Send OTP Button
                      Obx(
                        () => CustomButton(
                          text: AppStrings.sendOtp,
                          onPressed: controller.sendOtp,
                          isLoading: controller.isLoading.value,
                          textColor: AppColors.TEXT_INVERTED,
                        ),
                      ),

                      SizedBox(height: size.height * 0.04),

                      // Back to Sign In Link
                      GestureDetector(
                        onTap: controller.navigateToSignIn,
                        child: CustomText(
                          AppStrings.backToSignIn,
                          color: AppColors.TEXT_SECONDARY,
                          style: AppStyles.textBody,
                        ),
                      ),

                      SizedBox(height: size.height * 0.08),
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
