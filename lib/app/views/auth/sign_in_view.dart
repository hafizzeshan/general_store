import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/custom_text.dart';
import '../../controllers/sign_in_controller.dart';
import '../../../core/values/app_strings.dart';
import '../../../core/values/app_styles.dart';

class SignInView extends GetView<SignInController> {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.BG_APP,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.08),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),

              // Welcome Back Title
              CustomText(
                AppStrings.welcomeBack,
                fontSize: size.width * 0.095,
                fontWeight: FontWeight.w700,
                color: AppColors.TEXT_PRIMARY,
                textAlign: TextAlign.center,
                fontFamily: 'Cormorant Garamond',
              ),

              SizedBox(height: size.height * 0.015),

              // Subtitle
              CustomText(
                AppStrings.signInSubtitle,
                color: AppColors.TEXT_SECONDARY,
                textAlign: TextAlign.center,
                style: AppStyles.textBody,
              ),

              SizedBox(height: size.height * 0.05),

              // Store ID TextField
              CustomTextField(
                controller: controller.storeIdController,
                hintText: AppStrings.storeId,
                prefixIcon: Icons.store_outlined,
                keyboardType: TextInputType.text,
              ),

              SizedBox(height: size.height * 0.02),

              // Password TextField
              Obx(
                () => CustomTextField(
                  controller: controller.passwordController,
                  hintText: AppStrings.password,
                  prefixIcon: Icons.lock_outline,
                  isPassword: !controller.isPasswordVisible.value,
                  suffixIcon: GestureDetector(
                    onTap: controller.togglePasswordVisibility,
                    child: Icon(
                      controller.isPasswordVisible.value
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: AppColors.TEXT_SECONDARY,
                      size: 20,
                    ),
                  ),
                ),
              ),

              SizedBox(height: size.height * 0.01),

              // Forgot Password Link
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: controller.navigateToForgotPassword,
                    child: CustomText(
                      AppStrings.forgotPassword,
                      color: AppColors.PRIMARY_GOLD,
                      style: AppStyles.textBody,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),

              SizedBox(height: size.height * 0.04),

              // Sign In Button
              Obx(
                () => CustomButton(
                  text: AppStrings.signIn,
                  onPressed: controller.signIn,
                  isLoading: controller.isLoading.value,
                  textColor: AppColors.TEXT_INVERTED,
                ),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
