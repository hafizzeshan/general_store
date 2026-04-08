import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  late String _employeeId;
  bool _isLoading = false;
  int _resendCountdown = 60;
  Timer? _timer;
  bool _isForgotPasswordFlow = false;
  bool _isEmailVerificationFlow = false;

  final AuthService _authService = AuthService();

  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments as Map<String, dynamic>?;
    _email = args?['email'] ?? '';
    _employeeId = args?['employee_id'] ?? '';
    _isForgotPasswordFlow = args?['isForgotPassword'] ?? false;
    _isEmailVerificationFlow = args?['isEmailVerification'] ?? false;
    _startResendTimer();

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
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
      if (_isForgotPasswordFlow) {
        final resetToken = await _authService.verifyResetOtp(
          email: _email,
          code: _otp,
        );
        CustomSnackBar.showSuccess(message: AppStrings.emailVerified);
        Get.offNamed(
          Routes.CHANGE_PASSWORD,
          arguments: {'reset_token': resetToken},
        );
      } else if (_isEmailVerificationFlow) {
        await _authService.verifyOtp(email: _email, code: _otp);
        // Refresh user so profile badge updates to verified
        await Get.find<AuthController>().refreshUser();
        CustomSnackBar.showSuccess(message: AppStrings.emailVerified);
        Get.back(result: true);
      } else {
        await _authService.verifyOtp(email: _email, code: _otp);
        CustomSnackBar.showSuccess(message: AppStrings.emailVerified);
        Get.offAllNamed(Routes.SIGN_IN);
      }
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _resendOtp() async {
    if (_resendCountdown > 0) return;
    try {
      if (_isForgotPasswordFlow) {
        await _authService.forgotPassword(email: _email);
      } else {
        await _authService.resendOtp(email: _email);
      }
      CustomSnackBar.showSuccess(message: AppStrings.otpResent);
      _startResendTimer();
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    }
  }

  String get _maskedEmail {
    if (_email.isEmpty) return _employeeId;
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
      backgroundColor: AppColors.bgMain,
      body: SafeArea(
        child: Column(
          children: [
            _buildBackButton(size),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: FadeTransition(
                  opacity: _fadeAnim,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.08,
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: size.height * 0.04),

                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: AppColors.emeraldLight,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.mail_outline_rounded,
                            size: 28,
                            color: AppColors.emerald,
                          ),
                        ),
                        const SizedBox(height: 16),

                        Text(
                          AppStrings.verifyEmail,
                          style: GoogleFonts.inter(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppStrings.otpSentTo,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _maskedEmail,
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),

                        SizedBox(height: size.height * 0.04),

                        // OTP Fields
                        Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 24,
                            horizontal: 20,
                          ),
                          decoration: AppStyles.cardDecoration,
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: List.generate(4, (index) {
                                  final hasValue =
                                      _controllers[index].text.isNotEmpty;
                                  return Expanded(
                                    child: Container(
                                      height: 54,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.bgSection,
                                        borderRadius: BorderRadius.circular(
                                          AppStyles.radiusMd,
                                        ),
                                        border: Border.all(
                                          color: hasValue
                                              ? AppColors.emerald
                                              : AppColors.border,
                                          width: hasValue ? 1.5 : 1,
                                        ),
                                      ),
                                      child: KeyboardListener(
                                        focusNode: FocusNode(),
                                        onKeyEvent: (event) {
                                          if (event is KeyDownEvent &&
                                              event.logicalKey ==
                                                  LogicalKeyboardKey
                                                      .backspace) {
                                            if (_controllers[index]
                                                    .text
                                                    .isEmpty &&
                                                index > 0) {
                                              _controllers[index - 1].clear();
                                              _focusNodes[index - 1]
                                                  .requestFocus();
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
                                          style: GoogleFonts.inter(
                                            fontSize: 22,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.textPrimary,
                                          ),
                                          inputFormatters: [
                                            FilteringTextInputFormatter
                                                .digitsOnly,
                                          ],
                                          decoration: const InputDecoration(
                                            counterText: '',
                                            border: InputBorder.none,
                                            contentPadding: EdgeInsets.zero,
                                          ),
                                          onChanged: (value) {
                                            if (value.isNotEmpty && index < 3) {
                                              _focusNodes[index + 1]
                                                  .requestFocus();
                                            }
                                            if (_otp.length == 4) {
                                              FocusScope.of(context).unfocus();
                                            }
                                            setState(() {});
                                          },
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ),

                              if (_resendCountdown > 0) ...[
                                const SizedBox(height: 16),
                                SizedBox(
                                  width: size.width * 0.5,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(2),
                                    child: LinearProgressIndicator(
                                      value: _resendCountdown / 60,
                                      minHeight: 3,
                                      backgroundColor: AppColors.border,
                                      valueColor: const AlwaysStoppedAnimation(
                                        AppColors.emerald,
                                      ),
                                    ),
                                  ),
                                ),
                              ],

                              SizedBox(height: size.height * 0.03),

                              CustomButton(
                                text: AppStrings.verify,
                                onPressed: _verify,
                                isLoading: _isLoading,
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: size.height * 0.03),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              AppStrings.didntReceiveOtp,
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(width: 4),
                            GestureDetector(
                              onTap: _resendCountdown == 0 ? _resendOtp : null,
                              child: Text(
                                _resendCountdown > 0
                                    ? '${AppStrings.resendIn} ${_resendCountdown}s'
                                    : AppStrings.resendOtp,
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: _resendCountdown > 0
                                      ? AppColors.textMuted
                                      : AppColors.emerald,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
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
              child: const Icon(
                Icons.arrow_back,
                size: 18,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
