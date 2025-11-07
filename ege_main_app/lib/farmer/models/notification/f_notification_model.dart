/// Added 15/09
class NotificationModel {
  final String id;
  final UserModel user;
  final String type;
  final String message;
  final String timestamp;

  NotificationModel({
    required this.id,
    required this.user,
    required this.type,
    required this.message,
    required this.timestamp,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json["_id"] ?? "",
      user: UserModel.fromJson(json["userId"] ?? {}),
      type: json["type"] ?? "",
      message: json["message"] ?? "",
      timestamp: json["timestamp"] ?? "",
    );
  }
}

class UserModel {
  final String id;
  final String firstName;
  final String lastName;
  final String profileImage;
  final String role;

  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.profileImage,
    required this.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["_id"] ?? "",
      firstName: json["firstName"] ?? "",
      lastName: json["lastName"] ?? "",
      profileImage: json["profileImage"] ?? "",
      role: json["role"] ?? "",
    );
  }
}
