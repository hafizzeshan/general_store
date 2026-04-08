import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../data/models/purchase_item_model.dart';
import '../data/models/rider_model.dart';
import '../data/services/purchase_item_service.dart';
import '../data/services/rider_service.dart';
import '../../core/widgets/custom_snackbar.dart';
import '../../core/values/app_strings.dart';

class PurchaseItemController extends GetxController {
  final items = <PurchaseItemModel>[].obs;
  final riders = <RiderModel>[].obs;
  final isLoading = false.obs;
  final isSubmitting = false.obs;
  final selectedRiderFilter = Rx<String?>(null);
  final selectedRiderId = Rx<String?>(null);

  late TextEditingController itemNameController;
  late TextEditingController itemCodeController;
  late TextEditingController barcodeController;
  late TextEditingController categoryController;
  late TextEditingController brandController;
  late TextEditingController quantityController;
  late TextEditingController unitController;
  late TextEditingController unitSizeController;
  late TextEditingController unitPriceController;
  late TextEditingController costPriceController;
  late TextEditingController totalPriceController;
  late TextEditingController purchaseDateController;
  late TextEditingController expiryDateController;
  late TextEditingController batchNumberController;
  late TextEditingController supplierNameController;
  late TextEditingController supplierContactController;
  late TextEditingController statusController;
  late TextEditingController paymentStatusController;
  late TextEditingController notesController;

  final PurchaseItemService _itemService = PurchaseItemService();
  final RiderService _riderService = RiderService();

  @override
  void onInit() {
    super.onInit();
    itemNameController = TextEditingController();
    itemCodeController = TextEditingController();
    barcodeController = TextEditingController();
    categoryController = TextEditingController();
    brandController = TextEditingController();
    quantityController = TextEditingController();
    unitController = TextEditingController();
    unitSizeController = TextEditingController();
    unitPriceController = TextEditingController();
    costPriceController = TextEditingController();
    totalPriceController = TextEditingController();
    purchaseDateController = TextEditingController(
      text: DateFormat('yyyy-MM-dd').format(DateTime.now()),
    );
    expiryDateController = TextEditingController();
    batchNumberController = TextEditingController();
    supplierNameController = TextEditingController();
    supplierContactController = TextEditingController();
    statusController = TextEditingController(text: 'delivered');
    paymentStatusController = TextEditingController(text: 'paid');
    notesController = TextEditingController();
    _loadData();
  }

  @override
  void onClose() {
    itemNameController.dispose();
    itemCodeController.dispose();
    barcodeController.dispose();
    categoryController.dispose();
    brandController.dispose();
    quantityController.dispose();
    unitController.dispose();
    unitSizeController.dispose();
    unitPriceController.dispose();
    costPriceController.dispose();
    totalPriceController.dispose();
    purchaseDateController.dispose();
    expiryDateController.dispose();
    batchNumberController.dispose();
    supplierNameController.dispose();
    supplierContactController.dispose();
    statusController.dispose();
    paymentStatusController.dispose();
    notesController.dispose();
    super.onClose();
  }

  Future<void> _loadData() async {
    try {
      isLoading.value = true;
      final results = await Future.wait([
        _itemService.listItems(),
        _riderService.listRiders(),
      ]);
      items.value = results[0] as List<PurchaseItemModel>;
      riders.value = results[1] as List<RiderModel>;
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadItems() async {
    try {
      isLoading.value = true;
      items.value = await _itemService.listItems(
        riderProfileId: selectedRiderFilter.value,
      );
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void filterByRider(String? riderId) {
    selectedRiderFilter.value = riderId;
    loadItems();
  }

  void clearForm() {
    itemNameController.clear();
    itemCodeController.clear();
    barcodeController.clear();
    categoryController.clear();
    brandController.clear();
    quantityController.clear();
    unitController.clear();
    unitSizeController.clear();
    unitPriceController.clear();
    costPriceController.clear();
    totalPriceController.clear();
    purchaseDateController.text = DateFormat('yyyy-MM-dd').format(DateTime.now());
    expiryDateController.clear();
    batchNumberController.clear();
    supplierNameController.clear();
    supplierContactController.clear();
    statusController.text = 'delivered';
    paymentStatusController.text = 'paid';
    notesController.clear();
    selectedRiderId.value = null;
  }

  void populateForm(PurchaseItemModel item) {
    selectedRiderId.value = item.riderProfileId;
    itemNameController.text = item.itemName;
    itemCodeController.text = item.itemCode ?? '';
    barcodeController.text = item.barcode ?? '';
    categoryController.text = item.category ?? '';
    brandController.text = item.brand ?? '';
    quantityController.text = item.quantity.toString();
    unitController.text = item.unit ?? '';
    unitSizeController.text = item.unitSize?.toString() ?? '';
    unitPriceController.text = item.unitPrice.toString();
    costPriceController.text = item.costPrice?.toString() ?? '';
    totalPriceController.text = item.totalPrice?.toString() ?? '';
    purchaseDateController.text = item.purchaseDate;
    expiryDateController.text = item.expiryDate ?? '';
    batchNumberController.text = item.batchNumber ?? '';
    supplierNameController.text = item.supplierName ?? '';
    supplierContactController.text = item.supplierContact ?? '';
    statusController.text = item.status ?? 'delivered';
    paymentStatusController.text = item.paymentStatus ?? 'paid';
    notesController.text = item.notes ?? '';
  }

  Map<String, dynamic> _buildBody() {
    final body = <String, dynamic>{
      'rider_profile_id': selectedRiderId.value,
      'item_name': itemNameController.text.trim(),
      'quantity': double.tryParse(quantityController.text.trim()) ?? 0,
      'unit_price': double.tryParse(unitPriceController.text.trim()) ?? 0,
      'purchase_date': purchaseDateController.text.trim(),
    };

    void addIfNotEmpty(String key, String value) {
      if (value.isNotEmpty) body[key] = value;
    }

    void addDoubleIfNotEmpty(String key, String value) {
      if (value.isNotEmpty) {
        final v = double.tryParse(value);
        if (v != null) body[key] = v;
      }
    }

    addIfNotEmpty('item_code', itemCodeController.text.trim());
    addIfNotEmpty('barcode', barcodeController.text.trim());
    addIfNotEmpty('category', categoryController.text.trim());
    addIfNotEmpty('brand', brandController.text.trim());
    addIfNotEmpty('unit', unitController.text.trim());
    addDoubleIfNotEmpty('unit_size', unitSizeController.text.trim());
    addDoubleIfNotEmpty('cost_price', costPriceController.text.trim());
    addDoubleIfNotEmpty('total_price', totalPriceController.text.trim());
    addIfNotEmpty('expiry_date', expiryDateController.text.trim());
    addIfNotEmpty('batch_number', batchNumberController.text.trim());
    addIfNotEmpty('supplier_name', supplierNameController.text.trim());
    addIfNotEmpty('supplier_contact', supplierContactController.text.trim());
    addIfNotEmpty('status', statusController.text.trim());
    addIfNotEmpty('payment_status', paymentStatusController.text.trim());
    addIfNotEmpty('notes', notesController.text.trim());

    return body;
  }

  Future<void> createItem() async {
    if (!_validate()) return;

    try {
      isSubmitting.value = true;
      await _itemService.createItem(_buildBody());
      CustomSnackBar.showSuccess(message: AppStrings.itemCreated);
      clearForm();
      await loadItems();
      Get.back();
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> updateItem(String itemId) async {
    if (!_validate()) return;

    try {
      isSubmitting.value = true;
      await _itemService.updateItem(itemId, _buildBody());
      CustomSnackBar.showSuccess(message: AppStrings.itemUpdated);
      await loadItems();
      Get.back();
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> deleteItem(String itemId) async {
    try {
      await _itemService.deleteItem(itemId);
      CustomSnackBar.showSuccess(message: AppStrings.itemDeleted);
      await loadItems();
    } catch (e) {
      CustomSnackBar.showError(message: e.toString());
    }
  }

  bool _validate() {
    if (selectedRiderId.value == null) {
      CustomSnackBar.showError(message: AppStrings.selectRider);
      return false;
    }
    if (itemNameController.text.trim().isEmpty) {
      CustomSnackBar.showError(message: 'Please enter item name');
      return false;
    }
    if (quantityController.text.trim().isEmpty ||
        (double.tryParse(quantityController.text.trim()) ?? 0) <= 0) {
      CustomSnackBar.showError(message: 'Please enter a valid quantity');
      return false;
    }
    if (unitPriceController.text.trim().isEmpty ||
        (double.tryParse(unitPriceController.text.trim()) ?? 0) <= 0) {
      CustomSnackBar.showError(message: 'Please enter a valid unit price');
      return false;
    }
    if (purchaseDateController.text.trim().isEmpty) {
      CustomSnackBar.showError(message: 'Please enter purchase date');
      return false;
    }
    return true;
  }

  String getRiderName(String riderId) {
    final rider = riders.firstWhereOrNull((r) => r.id == riderId);
    return rider?.fullName ?? 'Unknown Rider';
  }
}
