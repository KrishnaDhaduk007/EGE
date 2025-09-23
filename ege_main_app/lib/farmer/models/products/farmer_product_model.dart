import '../../../customer/models/home/nutrition_info_model.dart';

/// Added 05/09

class FarmerProductModel {
  final String? id;
  final String? name;
  final double? totalStockKg;
  final double? reservedKg;
  final double? soldKg;
  late final double? seasonalCapacity;
  final List<String>? productSKUs;
  final double? pricePerKg;
  final List<String>? images;
  final String? description;
  final String? status;
  final String? category;
  final String? userId;
  final double? averageRating;
  final int? ratingCount;
  final List<dynamic>? ratings;
   bool? notify;
  final bool? isMostSelling;
  final String? barcodeImage;
  final String? barcodeValue;
  final NutritionInfo? nutritionInfo;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  FarmerProductModel({
    this.id,
    this.name,
    this.totalStockKg,
    this.reservedKg,
    this.soldKg,
    this.seasonalCapacity,
    this.productSKUs,
    this.pricePerKg,
    this.images,
    this.description,
    this.status,
    this.category,
    this.userId,
    this.averageRating,
    this.ratingCount,
    this.ratings,
    this.notify,
    this.isMostSelling,
    this.barcodeImage,
    this.barcodeValue,
    this.nutritionInfo,
    this.createdAt,
    this.updatedAt,
  });

  factory FarmerProductModel.fromJson(Map<String, dynamic> json) {
    return FarmerProductModel(
      id: json['_id'] as String?,
      name: json['name'] as String?,
      totalStockKg: (json['total_stock_kg'] as num?)?.toDouble(),
      reservedKg: (json['reserved_kg'] as num?)?.toDouble(),
      soldKg: (json['sold_kg'] as num?)?.toDouble(),
      seasonalCapacity: (json['seasonalCapacity'] as num?)?.toDouble(),
      productSKUs: (json['productSKUs'] as List?)?.map((e) => e.toString()).toList(),
      pricePerKg: (json['price_per_kg'] as num?)?.toDouble(),
      images: (json['images'] as List?)?.map((e) => e.toString()).toList(),
      description: json['description'] as String?,
      status: json['status'] as String?,
      category: json['category'] as String?,
      userId: json['userId'] as String?,
      averageRating: (json['average_rating'] as num?)?.toDouble(),
      ratingCount: json['rating_count'] as int?,
      ratings: json['ratings'] as List<dynamic>?,
      notify: json['notify'] as bool?,
      isMostSelling: json['isMostSelling'] as bool?,
      barcodeImage: json['barcode_image'] as String?,
      barcodeValue: json['barcode_value'] as String?,
      nutritionInfo: NutritionInfo.fromJson(json['nutrition_info'] as Map<String, dynamic>?),
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'total_stock_kg': totalStockKg,
      'reserved_kg': reservedKg,
      'sold_kg': soldKg,
      'seasonalCapacity': seasonalCapacity,
      'productSKUs': productSKUs,
      'price_per_kg': pricePerKg,
      'images': images,
      'description': description,
      'status': status,
      'category': category,
      'userId': userId,
      'average_rating': averageRating,
      'rating_count': ratingCount,
      'ratings': ratings,
      'notify': notify,
      'isMostSelling': isMostSelling,
      'barcode_image': barcodeImage,
      'barcode_value': barcodeValue,
      'nutrition_info': nutritionInfo?.toJson(),
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
}

