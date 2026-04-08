import 'package:get/get.dart';
import '../data/models/user_model.dart';
import '../data/services/auth_service.dart';
import '../data/services/storage_service.dart';
import '../routes/app_pages.dart';
import '../../core/utils/logger.dart';

class AuthController extends GetxController {
  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);
  final isLoggedIn = false.obs;
  final isLoading = false.obs;

  final AuthService _authService = AuthService();
  final StorageService _storage = Get.find<StorageService>();

  UserModel? get user => currentUser.value;

  @override
  void onInit() {
    super.onInit();
    checkAuthStatus();
  }

  Future<void> checkAuthStatus() async {
    final token = _storage.getAccessToken();
    if (token != null && token.isNotEmpty) {
      try {
        isLoading.value = true;
        final user = await _authService.getCurrentUser();
        currentUser.value = user;
        isLoggedIn.value = true;
        Logger.success('Session restored for ${user.fullName}', tag: 'Auth');
      } catch (e) {
        Logger.error('Auth check failed, clearing session', tag: 'Auth', error: e);
        await _storage.clearAll();
        isLoggedIn.value = false;
      } finally {
        isLoading.value = false;
      }
    } else {
      Logger.info('No saved token found', tag: 'Auth');
    }
  }

  void setUser(UserModel user) {
    currentUser.value = user;
    isLoggedIn.value = true;
  }

  Future<void> refreshUser() async {
    try {
      final user = await _authService.getCurrentUser();
      currentUser.value = user;
    } catch (e) {
      Logger.error('Failed to refresh user', tag: 'Auth', error: e);
    }
  }

  Future<void> logout() async {
    try {
      await _authService.logout();
    } catch (_) {}
    currentUser.value = null;
    isLoggedIn.value = false;
    Get.offAllNamed(Routes.SIGN_IN);
  }
}
