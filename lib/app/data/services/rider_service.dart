import 'package:get/get.dart' hide Response;
import '../models/rider_model.dart';
import 'api_service.dart';

class RiderService {
  final ApiService _api = Get.find<ApiService>();

  Future<RiderModel> createRider({
    required String fullName,
    required String phoneNumber,
    String? email,
    String? profileImage,
  }) async {
    final body = {
      'full_name': fullName,
      'phone_number': phoneNumber,
      if (email != null && email.isNotEmpty) 'email': email,
      if (profileImage != null) 'profile_image': profileImage,
    };
    final response = await _api.post('/riders', data: body);
    final data = response.data['data'] ?? response.data;
    return RiderModel.fromJson(data);
  }

  Future<List<RiderModel>> listRiders() async {
    final response = await _api.get('/riders');
    final data = response.data['data'] ?? response.data;
    if (data is List) return RiderModel.fromJsonList(data);
    return [];
  }

  Future<RiderModel> getRider(String riderId) async {
    final response = await _api.get('/riders/$riderId');
    final data = response.data['data'] ?? response.data;
    return RiderModel.fromJson(data);
  }

  Future<RiderModel> updateRider(String riderId, {
    String? fullName,
    String? phoneNumber,
    String? email,
    String? profileImage,
  }) async {
    final body = <String, dynamic>{};
    if (fullName != null) body['full_name'] = fullName;
    if (phoneNumber != null) body['phone_number'] = phoneNumber;
    if (email != null) body['email'] = email;
    if (profileImage != null) body['profile_image'] = profileImage;

    final response = await _api.put('/riders/$riderId', data: body);
    final data = response.data['data'] ?? response.data;
    return RiderModel.fromJson(data);
  }

  Future<void> deleteRider(String riderId) async {
    await _api.delete('/riders/$riderId');
  }
}
