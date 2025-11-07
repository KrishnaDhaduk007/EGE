class LogoutResponse {
  final String message;
  final bool invalidated;

  LogoutResponse({
    required this.message,
    required this.invalidated,
  });

  factory LogoutResponse.fromJson(Map<String, dynamic> json) {
    return LogoutResponse(
      message: json['message'] ?? '',
      invalidated: json['invalidated'] ?? false,
    );
  }
}
