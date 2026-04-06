import 'package:get/get.dart';
import '../views/splash/splash_view.dart';
import '../views/auth/sign_in_view.dart';
import '../views/auth/sign_up_view.dart';
import '../views/auth/forgot_password_view.dart';
import '../views/auth/otp_verification_view.dart';
import '../views/auth/change_password_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(name: _Paths.SPLASH, page: () => const SplashView()),
    GetPage(name: _Paths.SIGN_IN, page: () => const SignInView()),
    GetPage(name: _Paths.SIGN_UP, page: () => const SignUpView()),
    GetPage(
      name: _Paths.FORGOT_PASSWORD,
      page: () => const ForgotPasswordView(),
    ),
    GetPage(
      name: _Paths.OTP_VERIFICATION,
      page: () => const OtpVerificationView(),
    ),
    GetPage(
      name: _Paths.CHANGE_PASSWORD,
      page: () => const ChangePasswordView(),
    ),
  ];
}
