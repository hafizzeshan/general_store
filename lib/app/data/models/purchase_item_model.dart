class PurchaseItemModel {
  final String id;
  final String ownerUserId;
  final String riderProfileId;
  final String itemName;
  final String? itemCode;
  final String? barcode;
  final String? category;
  final String? brand;
  final double quantity;
  final String? unit;
  final double? unitSize;
  final double unitPrice;
  final double? costPrice;
  final double? totalAmount;
  final double? totalPrice;
  final String purchaseDate;
  final String? expiryDate;
  final String? batchNumber;
  final String? supplierName;
  final String? supplierContact;
  final String? status;
  final String? paymentStatus;
  final String? notes;
  final String? createdBy;
  final String? createdAt;
  final String? updatedAt;

  PurchaseItemModel({
    required this.id,
    required this.ownerUserId,
    required this.riderProfileId,
    required this.itemName,
    this.itemCode,
    this.barcode,
    this.category,
    this.brand,
    required this.quantity,
    this.unit,
    this.unitSize,
    required this.unitPrice,
    this.costPrice,
    this.totalAmount,
    this.totalPrice,
    required this.purchaseDate,
    this.expiryDate,
    this.batchNumber,
    this.supplierName,
    this.supplierContact,
    this.status,
    this.paymentStatus,
    this.notes,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
  });

  factory PurchaseItemModel.fromJson(Map<String, dynamic> json) {
    return PurchaseItemModel(
      id: json['id']?.toString() ?? '',
      ownerUserId: json['owner_user_id']?.toString() ?? '',
      riderProfileId: json['rider_profile_id']?.toString() ?? '',
      itemName: json['item_name'] ?? '',
      itemCode: json['item_code'],
      barcode: json['barcode'],
      category: json['category'],
      brand: json['brand'],
      quantity: _toDouble(json['quantity']),
      unit: json['unit'],
      unitSize: json['unit_size'] != null ? _toDouble(json['unit_size']) : null,
      unitPrice: _toDouble(json['unit_price']),
      costPrice: json['cost_price'] != null ? _toDouble(json['cost_price']) : null,
      totalAmount: json['total_amount'] != null ? _toDouble(json['total_amount']) : null,
      totalPrice: json['total_price'] != null ? _toDouble(json['total_price']) : null,
      purchaseDate: json['purchase_date'] ?? '',
      expiryDate: json['expiry_date'],
      batchNumber: json['batch_number'],
      supplierName: json['supplier_name'],
      supplierContact: json['supplier_contact'],
      status: json['status'],
      paymentStatus: json['payment_status'],
      notes: json['notes'],
      createdBy: json['created_by']?.toString(),
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  static double _toDouble(dynamic value) {
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  double get effectiveTotal => totalPrice ?? totalAmount ?? (quantity * unitPrice);

  static List<PurchaseItemModel> fromJsonList(List<dynamic> list) {
    return list.map((e) => PurchaseItemModel.fromJson(e)).toList();
  }
}
