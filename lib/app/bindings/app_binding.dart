import 'package:get/get.dart';
import '../controllers/sign_in_controller.dart';
import '../controllers/sign_up_controller.dart';
import '../controllers/forgot_password_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<SignInController>(SignInController());
    Get.put<SignUpController>(SignUpController());
    Get.put<ForgotPasswordController>(ForgotPasswordController());
  }
}
