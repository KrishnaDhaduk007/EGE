class CO2ReviewResponseModel {
  final String message;
  final List<CO2ReviewModel> data;

  CO2ReviewResponseModel({
    required this.message,
    required this.data,
  });

  factory CO2ReviewResponseModel.fromJson(Map<String, dynamic> json) {
    return CO2ReviewResponseModel(
        message: json["message"] ?? '',
        data: (json["data"] as List<dynamic>?)?.map((e) => CO2ReviewModel.fromJson(e)).toList() ?? []
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "message": message,
      "data": data.map((e) => e.toJson()).toList(),
    };
  }
}

class CO2ReviewModel {
  final String id;
  final String productId;
  final ReviewUserModel? userId;
  final double rating;
  final String review;
  final String type;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;
  final String userName;

  CO2ReviewModel({
    required this.id,
    required this.productId,
    this.userId,
    required this.rating,
    required this.review,
    required this.type,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.userName,
  });

  factory CO2ReviewModel.fromJson(Map<String, dynamic> json) {
    return CO2ReviewModel(
      id: json["_id"] ?? '',
      productId: json["productId"] ?? '',
      userId: json["userId"] != null
          ? ReviewUserModel.fromJson(json["userId"])
          : null,
      rating: (json["rating"] != null) ? double.tryParse(json["rating"].toString()) ?? 0.0 : 0.0,
      review: json["review"] ?? '',
      type: json["type"] ?? '',
      createdAt: DateTime.parse(json["createdAt"] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json["updatedAt"] ?? DateTime.now().toIso8601String()),
      v: json["__v"] ?? 0,
      userName: json["userName"] ?? 'Anonymous User',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "productId": productId,
      "userId": userId,
      "rating": rating,
      "review": review,
      "type": type,
      "createdAt": createdAt.toIso8601String(),
      "updatedAt": updatedAt.toIso8601String(),
      "__v": v,
      "userName": userName,
    };
  }
}

class ReviewUserModel {
  final String id;
  final String firstName;
  final String lastName;

  ReviewUserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
  });

  factory ReviewUserModel.fromJson(Map<String, dynamic> json) {
    return ReviewUserModel(
      id: json["_id"] ?? json["id"] ?? '',
      firstName: json["firstName"] ?? '',
      lastName: json["lastName"] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "firstName": firstName,
      "lastName": lastName,
    };
  }

  String get fullName => "$firstName $lastName";
}