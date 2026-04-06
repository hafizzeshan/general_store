import 'package:get/get.dart';

class Validators {
  Validators._();

  static bool isValidEmail(String email) {
    return GetUtils.isEmail(email);
  }

  static bool isValidPassword(String password, {int minLength = 6}) {
    return password.length >= minLength;
  }

  static bool isValidName(String name) {
    if (name.isEmpty) return false;
    if (name.length > 15) return false;
    return RegExp(r'^[a-zA-Z\s]+$').hasMatch(name);
  }

  static bool isValidPhone(String phone) {
    if (phone.isEmpty) return false;
    if (phone.length > 11) return false;
    return RegExp(r'^[0-9]+$').hasMatch(phone);
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email';
    }
    if (!GetUtils.isEmail(value.trim())) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  static String? validatePassword(String? value, {int minLength = 6}) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your password';
    }
    if (value.trim().length < minLength) {
      return 'Password must be at least $minLength characters';
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your full name';
    }
    if (value.trim().length > 15) {
      return 'Name must be 15 characters or less';
    }
    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value.trim())) {
      return 'Name can only contain letters and spaces';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your phone number';
    }
    if (value.trim().length > 11) {
      return 'Phone number must be 11 digits or less';
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(value.trim())) {
      return 'Phone number can only contain digits';
    }
    return null;
  }
}
