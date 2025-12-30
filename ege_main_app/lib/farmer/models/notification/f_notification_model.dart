/// Added 15/09
class NotificationModel {
  final String id;
  final UserModel user;
  final String type;
  final String message;
  final String timestamp;
  final bool isRead;
  final NotificationMetadata? metadata;

  NotificationModel({
    required this.id,
    required this.user,
    required this.type,
    required this.message,
    required this.timestamp,
    required this.isRead,
    this.metadata,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json["_id"] ?? "",
      user: UserModel.fromJson(json["userId"] ?? {}),
      type: json["type"] ?? "",
      message: json["message"] ?? "",
      timestamp: json["timestamp"] ?? "",
      isRead: json["isRead"] ?? false,
      metadata: json["metadata"] != null ? NotificationMetadata.fromJson(json["metadata"]) : null,
    );
  }
}

class NotificationMetadata {
  final String? restockRequestId;
  final String? productId;
  final String? status;

  NotificationMetadata({
    this.restockRequestId,
    this.productId,
    this.status,
  });

  factory NotificationMetadata.fromJson(Map<String, dynamic> json) {
    return NotificationMetadata(
      restockRequestId: json["restockRequestId"],
      productId: json["productId"],
      status: json["status"],
    );
  }
}

class NotificationResponseModel {
  final List<NotificationModel> notifications;
  final int unreadCount;
  final PaginationModel pagination;

  NotificationResponseModel({
    required this.notifications,
    required this.unreadCount,
    required this.pagination,
  });

  factory NotificationResponseModel.fromJson(Map<String, dynamic> json) {
    return NotificationResponseModel(
      notifications: (json["notifications"] as List?)
          ?.map((item) => NotificationModel.fromJson(item))
          .toList() ?? [],
      unreadCount: json["unreadCount"] ?? 0,
      pagination: PaginationModel.fromJson(json["pagination"] ?? {}),
    );
  }
}

class PaginationModel {
  final int current;
  final int pages;
  final int total;
  final int limit;

  PaginationModel({
    required this.current,
    required this.pages,
    required this.total,
    required this.limit,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      current: json["current"] ?? 1,
      pages: json["pages"] ?? 1,
      total: json["total"] ?? 0,
      limit: json["limit"] ?? 10,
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
