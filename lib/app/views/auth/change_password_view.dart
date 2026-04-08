import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/values/app_styles.dart';
import '../../../core/values/app_strings.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/custom_snackbar.dart';
import '../../data/services/auth_service.dart';
import '../../routes/app_pages.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({super.key});

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;
  bool _isPasswordVisible = false;
  bool _isConfirmVisible = false;

  late String _resetToken;
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    final args = Get.arguments as Map<String, dynamic>?;
    _resetToken = args?['reset_token'] ?? '';
  }

  @override
  void dispose() {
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
      await _authService.resetPassword(token: _resetToken, newPassword: password);
      CustomSnackBar.showSuccess(message: AppStrings.passwordResetSuccess);
      await Future.delayed(const Duration(seconds: 1));
      Get.offAllNamed(Routes.SIGN_IN);
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.bgMain,
      body: SafeArea(
        child: Column(
          children: [
            _buildBackButton(size),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.08),
                  child: Column(
                    children: [
                      SizedBox(height: size.height * 0.06),

                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: AppColors.emeraldLight,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(Icons.lock_reset_rounded, size: 28, color: AppColors.emerald),
                      ),
                      const SizedBox(height: 16),

                      Text(
                        AppStrings.resetPassword,
                        style: GoogleFonts.inter(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppStrings.enterNewPassword,
                        style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary),
                      ),

                      SizedBox(height: size.height * 0.04),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: AppStyles.cardDecoration,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppStrings.newPassword,
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            CustomTextField(
                              controller: _passwordController,
                              hintText: 'Min 8 characters',
                              prefixIcon: Icons.lock_outline,
                              isPassword: !_isPasswordVisible,
                              suffixIcon: GestureDetector(
                                onTap: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                                child: Icon(
                                  _isPasswordVisible
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: AppColors.textMuted,
                                  size: 20,
                                ),
                              ),
                            ),

                            const SizedBox(height: 18),
                            Text(
                              AppStrings.confirmPassword,
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            CustomTextField(
                              controller: _confirmPasswordController,
                              hintText: AppStrings.confirmPassword,
                              prefixIcon: Icons.lock_outline,
                              isPassword: !_isConfirmVisible,
                              suffixIcon: GestureDetector(
                                onTap: () => setState(() => _isConfirmVisible = !_isConfirmVisible),
                                child: Icon(
                                  _isConfirmVisible
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: AppColors.textMuted,
                                  size: 20,
                                ),
                              ),
                            ),

                            SizedBox(height: size.height * 0.03),

                            CustomButton(
                              text: AppStrings.resetPassword,
                              onPressed: _changePassword,
                              isLoading: _isLoading,
                            ),
                          ],
                        ),
                      ),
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
