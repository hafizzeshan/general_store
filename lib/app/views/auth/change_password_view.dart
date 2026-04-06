import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/values/app_strings.dart';
import '../../../core/values/app_styles.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text.dart';
import '../../../core/widgets/custom_snackbar.dart';
import '../../routes/app_pages.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({super.key});

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView>
    with SingleTickerProviderStateMixin {
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;
  bool _isPasswordVisible = false;
  bool _isConfirmVisible = false;

  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _changePassword() async {
    final password = _passwordController.text.trim();
    final confirm = _confirmPasswordController.text.trim();

    if (password.length < 8) {
      CustomSnackBar.showError(message: AppStrings.passwordMinLength8);
      return;
    }
    if (password != confirm) {
      CustomSnackBar.showError(message: AppStrings.passwordsDoNotMatch);
      return;
    }

    setState(() => _isLoading = true);

    try {
      // TODO: Implement API call for password change
      await Future.delayed(const Duration(seconds: 2));

      CustomSnackBar.showSuccess(message: AppStrings.passwordResetSuccess);
      await Future.delayed(const Duration(seconds: 1));
      Get.offAllNamed(Routes.SIGN_IN);
    } catch (e) {
      CustomSnackBar.showError(message: AppStrings.passwordResetFailed);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.BG_APP,
      body: SafeArea(
        child: Column(
          children: [
            // Back button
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
                        borderRadius: BorderRadius.circular(AppStyles.radiusSm),
                        border: Border.all(
                          color: Colors.grey.withValues(alpha: 0.2),
                        ),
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

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: FadeTransition(
                  opacity: _fadeAnim,
                  child: SlideTransition(
                    position: _slideAnim,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.08,
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: size.height * 0.02),

                          // Icon
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.PRIMARY_GOLD.withValues(
                                alpha: 0.08,
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(14),
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.champagne,
                                    AppColors.bronze,
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.lock_reset_rounded,
                                size: 28,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          SizedBox(height: size.height * 0.03),

                          CustomText(
                            AppStrings.resetPassword,
                            fontSize: size.width * 0.065,
                            fontWeight: FontWeight.w700,
                            color: AppColors.TEXT_PRIMARY,
                            textAlign: TextAlign.center,
                            fontFamily: 'Cormorant Garamond',
                          ),

                          SizedBox(height: size.height * 0.01),

                          CustomText(
                            AppStrings.enterNewPassword,
                            color: AppColors.TEXT_SECONDARY,
                            textAlign: TextAlign.center,
                            fontSize: 13,
                          ),

                          SizedBox(height: size.height * 0.045),

                          // New Password
                          TextFormField(
                            controller: _passwordController,
                            obscureText: !_isPasswordVisible,
                            onTapOutside: (_) =>
                                FocusManager.instance.primaryFocus?.unfocus(),
                            style: const TextStyle(
                              color: AppColors.TEXT_PRIMARY,
                              fontSize: 14,
                            ),
                            decoration: InputDecoration(
                              hintText: AppStrings.newPassword,
                              hintStyle: TextStyle(
                                color: AppColors.TEXT_MUTED.withValues(
                                  alpha: 0.8,
                                ),
                                fontSize: 13,
                              ),
                              prefixIcon: const Icon(
                                Icons.lock_outline,
                                color: AppColors.primary,
                                size: 20,
                              ),
                              suffixIcon: GestureDetector(
                                onTap: () => setState(
                                  () =>
                                      _isPasswordVisible = !_isPasswordVisible,
                                ),
                                child: Icon(
                                  _isPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  color: AppColors.TEXT_SECONDARY,
                                  size: 18,
                                ),
                              ),
                              filled: true,
                              fillColor: AppColors.surface,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  AppStyles.radiusMd,
                                ),
                                borderSide: BorderSide.none,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  AppStyles.radiusMd,
                                ),
                                borderSide: BorderSide(
                                  color: AppColors.champagne.withValues(
                                    alpha: 0.2,
                                  ),
                                  width: 1.2,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  AppStyles.radiusMd,
                                ),
                                borderSide: const BorderSide(
                                  color: AppColors.champagne,
                                  width: 1.5,
                                ),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                            ),
                          ),

                          SizedBox(height: size.height * 0.02),

                          // Confirm Password
                          TextFormField(
                            controller: _confirmPasswordController,
                            obscureText: !_isConfirmVisible,
                            onTapOutside: (_) =>
                                FocusManager.instance.primaryFocus?.unfocus(),
                            style: const TextStyle(
                              color: AppColors.TEXT_PRIMARY,
                              fontSize: 14,
                            ),
                            decoration: InputDecoration(
                              hintText: AppStrings.confirmPassword,
                              hintStyle: TextStyle(
                                color: AppColors.TEXT_MUTED.withValues(
                                  alpha: 0.8,
                                ),
                                fontSize: 13,
                              ),
                              prefixIcon: const Icon(
                                Icons.lock_outline,
                                color: AppColors.primary,
                                size: 20,
                              ),
                              suffixIcon: GestureDetector(
                                onTap: () => setState(
                                  () => _isConfirmVisible = !_isConfirmVisible,
                                ),
                                child: Icon(
                                  _isConfirmVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  color: AppColors.TEXT_SECONDARY,
                                  size: 18,
                                ),
                              ),
                              filled: true,
                              fillColor: AppColors.surface,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  AppStyles.radiusMd,
                                ),
                                borderSide: BorderSide.none,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  AppStyles.radiusMd,
                                ),
                                borderSide: BorderSide(
                                  color: AppColors.champagne.withValues(
                                    alpha: 0.2,
                                  ),
                                  width: 1.2,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  AppStyles.radiusMd,
                                ),
                                borderSide: const BorderSide(
                                  color: AppColors.champagne,
                                  width: 1.5,
                                ),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                            ),
                          ),

                          SizedBox(height: size.height * 0.04),

                          CustomButton(
                            text: AppStrings.resetPassword,
                            onPressed: _changePassword,
                            isLoading: _isLoading,
                            textColor: AppColors.TEXT_INVERTED,
                          ),

                          SizedBox(height: size.height * 0.04),
                        ],
                      ),
                    ),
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
