import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/values/app_strings.dart';
import '../../../core/values/app_styles.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text.dart';
import '../../../core/widgets/custom_snackbar.dart';
import '../../routes/app_pages.dart';

class OtpVerificationView extends StatefulWidget {
  const OtpVerificationView({super.key});

  @override
  State<OtpVerificationView> createState() => _OtpVerificationViewState();
}

class _OtpVerificationViewState extends State<OtpVerificationView>
    with SingleTickerProviderStateMixin {
  final List<TextEditingController> _controllers = List.generate(
    4,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  late String _email;
  bool _isLoading = false;
  int _resendCountdown = 60;
  Timer? _timer;
  bool _isForgotPasswordFlow = false;

  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments as Map<String, dynamic>?;
    _email = args?['email'] ?? '';
    _isForgotPasswordFlow = args?['isForgotPassword'] ?? false;
    _startResendTimer();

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

  void _startResendTimer() {
    _resendCountdown = 60;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendCountdown > 0) {
        setState(() => _resendCountdown--);
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animController.dispose();
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String get _otp => _controllers.map((c) => c.text).join();

  Future<void> _verify() async {
    if (_otp.length != 4) {
      CustomSnackBar.showError(message: AppStrings.enterValidOtp);
      return;
    }

    setState(() => _isLoading = true);

    try {
      // TODO: Implement API call for OTP verification
      await Future.delayed(const Duration(seconds: 2));

      if (_isForgotPasswordFlow) {
        CustomSnackBar.showSuccess(message: AppStrings.emailVerified);
        Get.offNamed(Routes.CHANGE_PASSWORD, arguments: {'email': _email});
      } else {
        CustomSnackBar.showSuccess(message: AppStrings.emailVerified);
        await Future.delayed(const Duration(seconds: 1));
        Get.offAllNamed(Routes.SIGN_IN);
      }
    } catch (e) {
      CustomSnackBar.showError(message: AppStrings.verificationFailed);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _resendOtp() async {
    if (_resendCountdown > 0) return;

    try {
      // TODO: Implement API call for resend OTP
      await Future.delayed(const Duration(seconds: 1));

      CustomSnackBar.showSuccess(message: AppStrings.otpResent);
      _startResendTimer();
    } catch (e) {
      CustomSnackBar.showError(message: AppStrings.otpResendFailed);
    }
  }

  String get _maskedEmail {
    if (_email.isEmpty) return '';
    final parts = _email.split('@');
    if (parts.length != 2) return _email;
    final name = parts[0];
    final domain = parts[1];
    if (name.length <= 4) return _email;
    return '${name.substring(0, 2)}*****${name.substring(name.length - 2)}@$domain';
  }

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

            // Scrollable content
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
                                Icons.mail_outline_rounded,
                                size: 28,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          SizedBox(height: size.height * 0.03),

                          // Title
                          CustomText(
                            AppStrings.verifyEmail,
                            fontSize: size.width * 0.065,
                            fontWeight: FontWeight.w700,
                            color: AppColors.TEXT_PRIMARY,
                            textAlign: TextAlign.center,
                            fontFamily: 'Cormorant Garamond',
                          ),

                          SizedBox(height: size.height * 0.01),

                          // Subtitle
                          CustomText(
                            AppStrings.otpSentTo,
                            color: AppColors.TEXT_SECONDARY,
                            textAlign: TextAlign.center,
                            fontSize: 13,
                          ),
                          const SizedBox(height: 4),
                          CustomText(
                            _maskedEmail,
                            color: AppColors.TEXT_PRIMARY,
                            fontWeight: FontWeight.w600,
                            textAlign: TextAlign.center,
                            fontSize: 13,
                          ),

                          SizedBox(height: size.height * 0.045),

                          // OTP Input Fields
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(4, (index) {
                              final hasValue =
                                  _controllers[index].text.isNotEmpty;
                              return Container(
                                width: 56,
                                height: 56,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: hasValue
                                        ? AppColors.champagne
                                        : AppColors.champagne.withValues(
                                            alpha: 0.2,
                                          ),
                                    width: hasValue ? 1.8 : 1.2,
                                  ),
                                  boxShadow: hasValue
                                      ? [
                                          BoxShadow(
                                            color: AppColors.champagne
                                                .withValues(alpha: 0.15),
                                            blurRadius: 8,
                                            offset: const Offset(0, 2),
                                          ),
                                        ]
                                      : null,
                                ),
                                child: KeyboardListener(
                                  focusNode: FocusNode(),
                                  onKeyEvent: (event) {
                                    if (event is KeyDownEvent &&
                                        event.logicalKey ==
                                            LogicalKeyboardKey.backspace) {
                                      if (_controllers[index].text.isEmpty &&
                                          index > 0) {
                                        _controllers[index - 1].clear();
                                        _focusNodes[index - 1].requestFocus();
                                        setState(() {});
                                      }
                                    }
                                  },
                                  child: TextFormField(
                                    controller: _controllers[index],
                                    focusNode: _focusNodes[index],
                                    textAlign: TextAlign.center,
                                    keyboardType: TextInputType.number,
                                    maxLength: 1,
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      color: hasValue
                                          ? AppColors.TEXT_PRIMARY
                                          : AppColors.TEXT_MUTED,
                                    ),
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                    decoration: const InputDecoration(
                                      counterText: '',
                                      border: InputBorder.none,
                                      contentPadding: EdgeInsets.zero,
                                    ),
                                    onChanged: (value) {
                                      if (value.isNotEmpty && index < 3) {
                                        _focusNodes[index + 1].requestFocus();
                                      }
                                      if (_otp.length == 4) {
                                        FocusScope.of(context).unfocus();
                                      }
                                      setState(() {});
                                    },
                                  ),
                                ),
                              );
                            }),
                          ),

                          SizedBox(height: size.height * 0.015),

                          // Timer indicator
                          if (_resendCountdown > 0)
                            TweenAnimationBuilder<double>(
                              tween: Tween(begin: 1.0, end: 0.0),
                              duration: Duration(seconds: _resendCountdown),
                              builder: (context, value, _) {
                                return Column(
                                  children: [
                                    const SizedBox(height: 8),
                                    SizedBox(
                                      width: size.width * 0.5,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(2),
                                        child: LinearProgressIndicator(
                                          value: _resendCountdown / 60,
                                          minHeight: 3,
                                          backgroundColor: AppColors.champagne
                                              .withValues(alpha: 0.12),
                                          valueColor:
                                              const AlwaysStoppedAnimation(
                                                AppColors.champagne,
                                              ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),

                          SizedBox(height: size.height * 0.04),

                          // Verify Button
                          CustomButton(
                            text: AppStrings.verify,
                            onPressed: _verify,
                            isLoading: _isLoading,
                            textColor: AppColors.TEXT_INVERTED,
                          ),

                          SizedBox(height: size.height * 0.03),

                          // Resend section
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomText(
                                AppStrings.didntReceiveOtp,
                                color: AppColors.TEXT_SECONDARY,
                                fontSize: 12,
                              ),
                              const SizedBox(width: 4),
                              GestureDetector(
                                onTap: _resendCountdown == 0
                                    ? _resendOtp
                                    : null,
                                child: CustomText(
                                  _resendCountdown > 0
                                      ? '${AppStrings.resendIn} ${_resendCountdown}s'
                                      : AppStrings.resendOtp,
                                  color: _resendCountdown > 0
                                      ? AppColors.TEXT_MUTED
                                      : AppColors.PRIMARY_GOLD,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ],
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
