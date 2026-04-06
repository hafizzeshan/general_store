import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/values/app_strings.dart';
import '../../../core/values/app_styles.dart';
import '../../../core/widgets/custom_text.dart';
import '../../routes/app_pages.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _scaleAnim = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _animController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutBack),
      ),
    );

    _animController.forward();

    _navigateToAuth();
  }

  Future<void> _navigateToAuth() async {
    await Future.delayed(const Duration(seconds: 3));
    Get.offAllNamed(Routes.SIGN_IN);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.BG_APP,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.pearl, AppColors.cream, AppColors.pearl],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 3),

              // Logo with loader
              FadeTransition(
                opacity: _fadeAnim,
                child: ScaleTransition(
                  scale: _scaleAnim,
                  child: Column(
                    children: [
                      // App logo
                      Container(
                        width: size.width * 0.3,
                        height: size.width * 0.3,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.champagne.withValues(
                                alpha: 0.15,
                              ),
                              blurRadius: 30,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/icon/app_logo.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      SizedBox(height: size.height * 0.04),

                      // App Name
                      CustomText(
                        AppStrings.appName,
                        fontSize: size.width * 0.09,
                        fontWeight: FontWeight.w700,
                        color: AppColors.TEXT_PRIMARY,
                        textAlign: TextAlign.center,
                        fontFamily: 'Cormorant Garamond',
                        letterSpacing: 4,
                      ),

                      SizedBox(height: size.height * 0.015),

                      // Tagline
                      CustomText(
                        AppStrings.splashTagline,
                        color: AppColors.TEXT_SECONDARY,
                        textAlign: TextAlign.center,
                        style: AppStyles.textBody,
                        letterSpacing: 1.5,
                      ),

                      SizedBox(height: size.height * 0.03),

                      // Horizontal loader
                      SizedBox(
                        width: size.width * 0.35,
                        height: 4,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(
                            AppStyles.radiusFull,
                          ),
                          child: LinearProgressIndicator(
                            backgroundColor: AppColors.champagne.withValues(
                              alpha: 0.15,
                            ),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              AppColors.champagne,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(flex: 2),

              // Bottom text
              FadeTransition(
                opacity: _fadeAnim,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.1),
                  child: Column(
                    children: [
                      // Gold divider
                      Container(
                        width: size.width * 0.15,
                        height: 1.5,
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(1),
                        ),
                      ),

                      SizedBox(height: size.height * 0.025),

                      CustomText(
                        AppStrings.splashDescription,
                        color: AppColors.TEXT_MUTED,
                        textAlign: TextAlign.center,
                        fontSize: 12,
                        lineHeight: 1.6,
                      ),

                      SizedBox(height: size.height * 0.04),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
