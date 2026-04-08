class UserModel {
  final String id;
  final String employeeId;
  final String? email;
  final String fullName;
  final String? phoneNumber;
  final bool isActive;
  final bool isSuperuser;
  final bool isEmailVerified;
  final String? createdAt;
  final String? lastLoginAt;
  final String? profilePictureUrl;
  final String? location;
  final String? bio;
  final String? dateOfBirth;

  UserModel({
    required this.id,
    required this.employeeId,
    this.email,
    required this.fullName,
    this.phoneNumber,
    this.isActive = true,
    this.isSuperuser = false,
    this.isEmailVerified = false,
    this.createdAt,
    this.lastLoginAt,
    this.profilePictureUrl,
    this.location,
    this.bio,
    this.dateOfBirth,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id']?.toString() ?? json['user_id']?.toString() ?? '',
      employeeId: json['employee_id'] ?? '',
      email: json['email'],
      fullName: json['full_name'] ?? '',
      phoneNumber: json['phone_number'],
      isActive: json['is_active'] ?? true,
      isSuperuser: json['is_superuser'] ?? false,
      isEmailVerified: json['is_email_verified'] ?? false,
      createdAt: json['created_at'],
      lastLoginAt: json['last_login_at'],
      profilePictureUrl: json['profile_picture_url'],
      location: json['location'],
      bio: json['bio'],
      dateOfBirth: json['date_of_birth'],
    );
  }

  bool get hasProfileEmail => email != null && email!.isNotEmpty && !email!.contains('@placeholder');
}
