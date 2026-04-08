import 'package:get/get.dart';
import '../data/models/rider_model.dart';
import '../data/models/purchase_item_model.dart';
import '../data/services/rider_service.dart';
import '../data/services/purchase_item_service.dart';
import '../../core/utils/logger.dart';

class HomeController extends GetxController {
  final riders = <RiderModel>[].obs;
  final recentItems = <PurchaseItemModel>[].obs;
  final isLoading = false.obs;

  final RiderService _riderService = RiderService();
  final PurchaseItemService _itemService = PurchaseItemService();

  @override
  void onInit() {
    super.onInit();
    loadDashboard();
  }

  Future<void> loadDashboard() async {
    try {
      isLoading.value = true;
      final results = await Future.wait([
        _riderService.listRiders(),
        _itemService.listItems(),
      ]);
      riders.value = results[0] as List<RiderModel>;
      final allItems = results[1] as List<PurchaseItemModel>;
      recentItems.value = allItems.take(5).toList();
    } catch (e) {
      Logger.error('Dashboard load failed', tag: 'Home', error: e);
    } finally {
      isLoading.value = false;
    }
  }
}
