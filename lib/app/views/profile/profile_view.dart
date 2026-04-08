import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/values/app_styles.dart';
import '../../../core/values/app_strings.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_snackbar.dart';
import '../../controllers/auth_controller.dart';
import '../../data/services/auth_service.dart';
import '../../routes/app_pages.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final authController = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: AppColors.bgMain,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
            child: Column(
              children: [
                const SizedBox(height: 16),

                // Header
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.emeraldLight,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.person_rounded,
                        size: 22,
                        color: AppColors.emerald,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      AppStrings.profile,
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // Profile Card
                Obx(() {
                  final user = authController.user;
                  final name = user?.fullName ?? 'User';
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: AppStyles.cardDecoration,
                    child: Column(
                      children: [
                        // Avatar
                        Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            color: AppColors.emeraldLight,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              name.isNotEmpty ? name[0].toUpperCase() : 'U',
                              style: GoogleFonts.inter(
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                                color: AppColors.emerald,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          name,
                          style: GoogleFonts.inter(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          user?.employeeId ?? '',
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: AppColors.textMuted,
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Email verification badge
                        _buildEmailBadge(user, authController),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 16),

                // Info Section
                Obx(() {
                  final user = authController.user;
                  return Container(
                    width: double.infinity,
                    decoration: AppStyles.cardDecoration,
                    child: Column(
                      children: [
                        _InfoRow(
                          icon: Icons.email_outlined,
                          label: AppStrings.emailAddress,
                          value: (user != null && user.hasProfileEmail)
                              ? user.email!
                              : 'Not set',
                        ),
                        _divider(),
                        _InfoRow(
                          icon: Icons.phone_outlined,
                          label: AppStrings.phoneNumber,
                          value: user?.phoneNumber ?? 'Not set',
                        ),
                        _divider(),
                        _InfoRow(
                          icon: Icons.location_on_outlined,
                          label: AppStrings.location,
                          value: user?.location ?? 'Not set',
                        ),
                        _divider(),
                        _InfoRow(
                          icon: Icons.info_outline,
                          label: AppStrings.bio,
                          value: user?.bio ?? 'Not set',
                        ),
                        _divider(),
                        _InfoRow(
                          icon: Icons.cake_outlined,
                          label: AppStrings.dateOfBirth,
                          value: user?.dateOfBirth ?? 'Not set',
                        ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 16),

                // Actions
                Container(
                  width: double.infinity,
                  decoration: AppStyles.cardDecoration,
                  child: Column(
                    children: [
                      _ActionRow(
                        icon: Icons.edit_outlined,
                        label: AppStrings.editProfile,
                        onTap: () => Get.toNamed(Routes.EDIT_PROFILE),
                      ),
                      _divider(),
                      _ActionRow(
                        icon: Icons.lock_outline,
                        label: AppStrings.changePassword,
                        onTap: () {
                          final user = authController.user;
                          if (user == null || !user.hasProfileEmail) {
                            Get.snackbar(
                              AppStrings.error,
                              AppStrings.addEmailFirst,
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: AppColors.error,
                              colorText: Colors.white,
                            );
                            return;
                          }
                          Get.toNamed(Routes.CHANGE_PASSWORD_PROFILE);
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Logout
                CustomButton(
                  text: AppStrings.logout,
                  onPressed: () => _showLogoutDialog(context, authController),
                  textColor: AppColors.lightBackground,
                  icon: Icons.logout,
                ),

                SizedBox(height: size.height * 0.05),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmailBadge(dynamic user, AuthController authController) {
    if (user == null || !user.hasProfileEmail) {
      return GestureDetector(
        onTap: () => Get.toNamed(Routes.EDIT_PROFILE),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.warningLight,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                size: 14,
                color: AppColors.warning,
              ),
              const SizedBox(width: 6),
              Text(
                AppStrings.addEmailFirst,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.warning,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final verified = user.isEmailVerified;
    return GestureDetector(
      onTap: verified
          ? null
          : () async {
              try {
                await AuthService().resendOtp(email: user.email!);
                CustomSnackBar.showSuccess(
                  message: AppStrings.verificationSent,
                );
                Get.toNamed(
                  Routes.OTP_VERIFICATION,
                  arguments: {'email': user.email, 'isEmailVerification': true},
                );
              } catch (e) {
                CustomSnackBar.showError(message: e.toString());
              }
            },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: verified ? AppColors.successLight : AppColors.warningLight,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              verified ? Icons.verified_outlined : Icons.warning_amber_rounded,
              size: 14,
              color: verified ? AppColors.success : AppColors.warning,
            ),
            const SizedBox(width: 6),
            Text(
              verified ? AppStrings.emailVerifiedLabel : AppStrings.tapToVerify,
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: verified ? AppColors.success : AppColors.warning,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider() => const Divider(height: 1, color: AppColors.divider);

  void _showLogoutDialog(BuildContext context, AuthController authController) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          AppStrings.logout,
          style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        content: Text(
          AppStrings.logoutConfirm,
          style: GoogleFonts.inter(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              AppStrings.cancel,
              style: GoogleFonts.inter(color: AppColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              authController.logout();
            },
            child: Text(
              AppStrings.logout,
              style: GoogleFonts.inter(
                color: AppColors.error,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: AppColors.textMuted, size: 20),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _ActionRow({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: AppColors.emerald, size: 20),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: AppColors.textMuted,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
