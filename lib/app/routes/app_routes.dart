part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const SPLASH = _Paths.SPLASH;
  static const SIGN_IN = _Paths.SIGN_IN;
  static const SIGN_UP = _Paths.SIGN_UP;
  static const FORGOT_PASSWORD = _Paths.FORGOT_PASSWORD;
  static const OTP_VERIFICATION = _Paths.OTP_VERIFICATION;
  static const CHANGE_PASSWORD = _Paths.CHANGE_PASSWORD;
  static const HOME = _Paths.HOME;
  static const PROFILE = _Paths.PROFILE;
  static const EDIT_PROFILE = _Paths.EDIT_PROFILE;
  static const CHANGE_PASSWORD_PROFILE = _Paths.CHANGE_PASSWORD_PROFILE;
  static const RIDERS = _Paths.RIDERS;
  static const RIDER_FORM = _Paths.RIDER_FORM;
  static const PURCHASE_ITEMS = _Paths.PURCHASE_ITEMS;
  static const PURCHASE_ITEM_FORM = _Paths.PURCHASE_ITEM_FORM;
}

abstract class _Paths {
  _Paths._();
  static const SPLASH = '/splash';
  static const SIGN_IN = '/sign-in';
  static const SIGN_UP = '/sign-up';
  static const FORGOT_PASSWORD = '/forgot-password';
  static const OTP_VERIFICATION = '/otp-verification';
  static const CHANGE_PASSWORD = '/change-password';
  static const HOME = '/home';
  static const PROFILE = '/profile';
  static const EDIT_PROFILE = '/edit-profile';
  static const CHANGE_PASSWORD_PROFILE = '/change-password-profile';
  static const RIDERS = '/riders';
  static const RIDER_FORM = '/rider-form';
  static const PURCHASE_ITEMS = '/purchase-items';
  static const PURCHASE_ITEM_FORM = '/purchase-item-form';
}
