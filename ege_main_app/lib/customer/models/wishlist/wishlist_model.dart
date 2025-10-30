class WishlistItemModel {
  final String id;
  final String user;
  final String? product;
  final DateTime createdAt;
  final DateTime updatedAt;

  WishlistItemModel({
    required this.id,
    required this.user,
    this.product,
    required this.createdAt,
    required this.updatedAt,
  });

  factory WishlistItemModel.fromJson(Map<String, dynamic> json) {
    return WishlistItemModel(
      id: json['_id'] ?? '',
      user: json['user'] ?? '',
      product: json['product'],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime.now(),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : DateTime.now(),
    );
  }
}

class WishlistResponse {
  final bool success;
  final List<WishlistItemModel> wishlist;

  WishlistResponse({
    required this.success,
    required this.wishlist,
  });

  factory WishlistResponse.fromJson(Map<String, dynamic> json) {
    return WishlistResponse(
      success: json['success'] ?? false,
      wishlist: (json['wishlist'] as List?)?.map((item) => WishlistItemModel.fromJson(item)).toList() ?? [],
    );
  }
}
