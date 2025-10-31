class WishlistProductModel {
  final String id;
  final String name;
  final double pricePerKg;
  final List<String> images;
  final String description;
  final String status;
  final String category;
  final double averageRating;
  final int ratingCount;
  final bool isMostSelling;
  final String? expiryDate;
  final double totalStockKg;
  final String barcodeValue;

  WishlistProductModel({
    required this.id,
    required this.name,
    required this.pricePerKg,
    required this.images,
    required this.description,
    required this.status,
    required this.category,
    required this.averageRating,
    required this.ratingCount,
    required this.isMostSelling,
    this.expiryDate,
    required this.totalStockKg,
    required this.barcodeValue,
  });

  factory WishlistProductModel.fromJson(Map<String, dynamic> json) {
    return WishlistProductModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? 'Unknown Product',
      pricePerKg: (json['price_per_kg'] ?? 0).toDouble(),
      images: json['images'] != null ? List<String>.from(json['images']) : [],
      description: json['description'] ?? '',
      status: json['status'] ?? 'Available',
      category: json['category'] ?? '',
      averageRating: (json['average_rating'] ?? 0.0).toDouble(),
      ratingCount: json['rating_count'] ?? 0,
      isMostSelling: json['isMostSelling'] ?? false,
      expiryDate: json['expiryDate'],
      totalStockKg: (json['total_stock_kg'] ?? 0).toDouble(),
      barcodeValue: json['barcode_value'] ?? '',
    );
  }
}

class WishlistItemModel {
  final String id;
  final String user;
  final WishlistProductModel? product;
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
      product: json['product'] != null && json['product'] is Map<String, dynamic> ? WishlistProductModel.fromJson(json['product']) : null,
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
