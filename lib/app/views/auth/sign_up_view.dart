import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/custom_text.dart';
import '../../controllers/sign_up_controller.dart';
import '../../../core/values/app_strings.dart';
import '../../../core/values/app_styles.dart';

class SignUpView extends GetView<SignUpController> {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.BG_APP,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.08),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: size.height * 0.05),

                // Title
                CustomText(
                  AppStrings.createAccount,
                  fontSize: size.width * 0.095,
                  fontWeight: FontWeight.w700,
                  color: AppColors.TEXT_PRIMARY,
                  textAlign: TextAlign.center,
                  fontFamily: 'Cormorant Garamond',
                ),

                SizedBox(height: size.height * 0.015),

                // Subtitle
                CustomText(
                  AppStrings.joinApp,
                  color: AppColors.TEXT_SECONDARY,
                  textAlign: TextAlign.center,
                  style: AppStyles.textBody,
                ),

                SizedBox(height: size.height * 0.05),

                // Full Name
                CustomTextField(
                  controller: controller.fullNameController,
                  hintText: AppStrings.fullName,
                  prefixIcon: Icons.person_outline,
                  keyboardType: TextInputType.name,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(15),
                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
                  ],
                ),

                SizedBox(height: size.height * 0.02),

                // Phone Number
                CustomTextField(
                  controller: controller.phoneController,
                  hintText: AppStrings.phoneNumber,
                  prefixIcon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(11),
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                ),

                SizedBox(height: size.height * 0.02),

                // Email Address
                CustomTextField(
                  controller: controller.emailController,
                  hintText: AppStrings.emailAddress,
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                ),

                SizedBox(height: size.height * 0.02),

                // Password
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

                SizedBox(height: size.height * 0.05),

                // Sign Up Button
                Obx(
                  () => CustomButton(
                    text: AppStrings.signUp,
                    onPressed: controller.signUp,
                    isLoading: controller.isLoading.value,
                    textColor: AppColors.TEXT_INVERTED,
                    height: 56,
                  ),
                ),

                SizedBox(height: size.height * 0.04),

                // Already have an account? Sign In
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomText(
                      AppStrings.alreadyHaveAccount,
                      color: AppColors.TEXT_SECONDARY,
                      style: AppStyles.textSmall,
                    ),
                    GestureDetector(
                      onTap: controller.navigateToSignIn,
                      child: CustomText(
                        AppStrings.signIn,
                        color: AppColors.PRIMARY_GOLD,
                        style: AppStyles.textSmall,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: size.height * 0.08),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
