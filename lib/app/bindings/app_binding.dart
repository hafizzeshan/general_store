import 'package:get/get.dart';
import '../controllers/sign_in_controller.dart';
import '../controllers/sign_up_controller.dart';
import '../controllers/forgot_password_controller.dart';
import '../controllers/auth_controller.dart';
import '../controllers/home_controller.dart';
import '../controllers/rider_controller.dart';
import '../controllers/purchase_item_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    // Auth controllers
    Get.put<SignInController>(SignInController());
    Get.put<SignUpController>(SignUpController());
    Get.put<ForgotPasswordController>(ForgotPasswordController());

    // Global auth state
    Get.put<AuthController>(AuthController());

    // Feature controllers (lazy)
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    Get.lazyPut<RiderController>(() => RiderController(), fenix: true);
    Get.lazyPut<PurchaseItemController>(() => PurchaseItemController(), fenix: true);
  }
}
