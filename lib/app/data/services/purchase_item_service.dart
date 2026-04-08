import 'package:get/get.dart' hide Response;
import '../models/purchase_item_model.dart';
import 'api_service.dart';

class PurchaseItemService {
  final ApiService _api = Get.find<ApiService>();

  Future<PurchaseItemModel> createItem(Map<String, dynamic> data) async {
    final response = await _api.post('/rider-purchase-items', data: data);
    final resData = response.data['data'] ?? response.data;
    return PurchaseItemModel.fromJson(resData);
  }

  Future<List<PurchaseItemModel>> listItems({String? riderProfileId}) async {
    final queryParams = <String, dynamic>{};
    if (riderProfileId != null) queryParams['rider_profile_id'] = riderProfileId;

    final response = await _api.get('/rider-purchase-items', queryParameters: queryParams);
    final data = response.data['data'] ?? response.data;
    if (data is List) return PurchaseItemModel.fromJsonList(data);
    return [];
  }

  Future<PurchaseItemModel> getItem(String itemId) async {
    final response = await _api.get('/rider-purchase-items/$itemId');
    final data = response.data['data'] ?? response.data;
    return PurchaseItemModel.fromJson(data);
  }

  Future<PurchaseItemModel> updateItem(String itemId, Map<String, dynamic> data) async {
    final response = await _api.put('/rider-purchase-items/$itemId', data: data);
    final resData = response.data['data'] ?? response.data;
    return PurchaseItemModel.fromJson(resData);
  }

  Future<void> deleteItem(String itemId) async {
    await _api.delete('/rider-purchase-items/$itemId');
  }
}
