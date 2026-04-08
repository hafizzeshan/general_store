class ApiException implements Exception {
  final String message;
  final Map<String, dynamic>? details;
  final int? statusCode;

  ApiException(this.message, {this.details, this.statusCode});

  bool get isEmailNotVerified =>
      message.toLowerCase().contains('email not verified') ||
      (details != null && details!['is_verified'] == false);

  @override
  String toString() => message;
}
