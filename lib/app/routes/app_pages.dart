import 'package:get/get.dart';
import '../views/splash/splash_view.dart';
import '../views/auth/sign_in_view.dart';
import '../views/auth/sign_up_view.dart';
import '../views/auth/forgot_password_view.dart';
import '../views/auth/otp_verification_view.dart';
import '../views/auth/change_password_view.dart';
import '../views/main/main_navigation_view.dart';
import '../views/profile/edit_profile_view.dart';
import '../views/profile/change_password_profile_view.dart';
import '../views/riders/rider_list_view.dart';
import '../views/riders/rider_form_view.dart';
import '../views/purchase_items/purchase_item_list_view.dart';
import '../views/purchase_items/purchase_item_form_view.dart';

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
    GetPage(name: _Paths.HOME, page: () => const MainNavigationView()),
    GetPage(name: _Paths.EDIT_PROFILE, page: () => const EditProfileView()),
    GetPage(
      name: _Paths.CHANGE_PASSWORD_PROFILE,
      page: () => const ChangePasswordProfileView(),
    ),
    GetPage(name: _Paths.RIDERS, page: () => const RiderListView()),
    GetPage(name: _Paths.RIDER_FORM, page: () => const RiderFormView()),
    GetPage(
      name: _Paths.PURCHASE_ITEMS,
      page: () => const PurchaseItemListView(),
    ),
    GetPage(
      name: _Paths.PURCHASE_ITEM_FORM,
      page: () => const PurchaseItemFormView(),
    ),
  ];
}
