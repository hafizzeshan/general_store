import 'package:get/get.dart' hide Response;
import '../models/login_response.dart';
import '../models/user_model.dart';
import 'api_service.dart';
import 'storage_service.dart';

class AuthService {
  final ApiService _api = Get.find<ApiService>();
  final StorageService _storage = Get.find<StorageService>();

  Future<UserModel> register({
    required String employeeId,
    required String password,
    required String fullName,
    String? phoneNumber,
  }) async {
    final body = {
      'employee_id': employeeId,
      'password': password,
      'full_name': fullName,
      if (phoneNumber != null && phoneNumber.isNotEmpty)
        'phone_number': phoneNumber,
    };
    final response = await _api.post('/auth/register', data: body);
    final data = response.data['data'] ?? response.data;
    return UserModel.fromJson(data);
  }

  Future<LoginResponse> login({
    required String employeeId,
    required String password,
    String? deviceId,
    String? fcmToken,
  }) async {
    final body = {
      'employee_id': employeeId,
      'password': password,
      if (deviceId != null) 'device_id': deviceId,
      if (fcmToken != null) 'fcm_token': fcmToken,
    };
    final response = await _api.post('/auth/login', data: body);
    final data = response.data['data'] ?? response.data;
    final loginResponse = LoginResponse.fromJson(data);

    await _storage.saveTokens(
      accessToken: loginResponse.accessToken,
      refreshToken: loginResponse.refreshToken,
    );
    await _storage.saveEmployeeId(employeeId);

    return loginResponse;
  }

  Future<void> logout({String? refreshToken, bool revokeAll = false}) async {
    try {
      final token = refreshToken ?? _storage.getRefreshToken();
      await _api.post(
        '/auth/logout',
        data: {
          if (token != null) 'refresh_token': token,
          'revoke_all': revokeAll,
        },
      );
    } finally {
      await _storage.clearAll();
    }
  }

  Future<UserModel> getCurrentUser() async {
    final response = await _api.get('/auth/me');
    final data = response.data['data'] ?? response.data;
    return UserModel.fromJson(data);
  }

  Future<UserModel> updateProfile({
    String? email,
    String? fullName,
    String? phoneNumber,
    String? location,
    String? bio,
    String? dateOfBirth,
  }) async {
    final body = <String, dynamic>{};
    if (email != null) body['email'] = email;
    if (fullName != null) body['full_name'] = fullName;
    if (phoneNumber != null) body['phone_number'] = phoneNumber;
    if (location != null) body['location'] = location;
    if (bio != null) body['bio'] = bio;
    if (dateOfBirth != null) body['date_of_birth'] = dateOfBirth;

    final response = await _api.patch('/auth/me/profile', data: body);
    final data = response.data['data'] ?? response.data;
    return UserModel.fromJson(data);
  }

  Future<void> verifyOtp({required String email, required String code}) async {
    await _api.post('/auth/verify-otp', data: {'email': email, 'code': code});
  }

  Future<void> resendOtp({required String email}) async {
    await _api.post('/auth/resend-otp', data: {'email': email});
  }

  Future<void> forgotPassword({required String email}) async {
    await _api.post('/auth/forgot-password', data: {'email': email});
  }

  Future<String> verifyResetOtp({
    required String email,
    required String code,
  }) async {
    final response = await _api.post(
      '/auth/verify-reset-otp',
      data: {'email': email, 'code': code},
    );
    final data = response.data['data'] ?? response.data;
    return data['reset_token'] ?? '';
  }

  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    await _api.post(
      '/auth/reset-password',
      data: {'token': token, 'new_password': newPassword},
    );
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await _api.post(
      '/auth/change-password',
      data: {'current_password': currentPassword, 'new_password': newPassword},
    );
  }
}
