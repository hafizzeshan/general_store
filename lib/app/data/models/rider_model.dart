class RiderModel {
  final String id;
  final String ownerUserId;
  final String fullName;
  final String phoneNumber;
  final String? email;
  final String? profileImage;
  final String? createdAt;
  final String? updatedAt;

  RiderModel({
    required this.id,
    required this.ownerUserId,
    required this.fullName,
    required this.phoneNumber,
    this.email,
    this.profileImage,
    this.createdAt,
    this.updatedAt,
  });

  factory RiderModel.fromJson(Map<String, dynamic> json) {
    return RiderModel(
      id: json['id']?.toString() ?? '',
      ownerUserId: json['owner_user_id']?.toString() ?? '',
      fullName: json['full_name'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      email: json['email'],
      profileImage: json['profile_image'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  static List<RiderModel> fromJsonList(List<dynamic> list) {
    return list.map((e) => RiderModel.fromJson(e)).toList();
  }
}
