import 'carbonfoot_print.dart';
import 'category_model.dart';
import 'nutrition_info_model.dart';

class GetAllProductModel {
  final String? id;
  final String? name;
  final double? totalStockKg;
  final double? reservedKg;
  final double? soldKg;
  final double? pricePerKg;
   double? seasonalCapacity;
  final List<String>? productSKUs;
  final List<String>? images;
  final String? description;
  final String? status;
  final CategoryModel? category;
  final String? userId;
  final String? sourceLocation;
  final double? averageRating;
  final int? ratingCount;
  final List<dynamic>? ratings;
  final CarbonFootprint? carbonFootprint;
  final NutritionInfo? nutritionInfo;
  final String? barcodeValue;
  final String? barcodeImage;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;
  final bool? notify;
  final bool? isMostSelling;

  GetAllProductModel({
    this.id,
    this.name,
    this.totalStockKg,
    this.reservedKg,
    this.soldKg,
    this.pricePerKg,
    this.seasonalCapacity,
    this.productSKUs,
    this.images,
    this.description,
    this.status,
    this.category,
    this.userId,
    this.sourceLocation,
    this.averageRating,
    this.ratingCount,
    this.ratings,
    this.carbonFootprint,
    this.nutritionInfo,
    this.barcodeValue,
    this.barcodeImage,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.notify,
    this.isMostSelling,
  });

  factory GetAllProductModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return GetAllProductModel();

    return GetAllProductModel(
      id: json['_id'] as String?,
      name: json['name'] as String?,
      totalStockKg: (json['total_stock_kg'] as num?)?.toDouble(),
      reservedKg: (json['reserved_kg'] as num?)?.toDouble(),
      soldKg: (json['sold_kg'] as num?)?.toDouble(),
      pricePerKg: (json['price_per_kg'] as num?)?.toDouble(),
      seasonalCapacity: (json['seasonalCapacity'] as num?)?.toDouble(),
      productSKUs: (json['productSKUs'] as List?)?.map((e) => e.toString()).toList(),
      images: (json['images'] as List?)?.map((e) => e.toString()).toList(),
      description: json['description'] as String?,
      status: json['status'] as String?,
      category: CategoryModel.fromJson(json['category'] as Map<String, dynamic>?),
      userId: json['userId'] as String?,
      sourceLocation: json['source_location'] as String?,
      averageRating: (json['average_rating'] as num?)?.toDouble(),
      ratingCount: json['rating_count'] as int?,
      ratings: json['ratings'] as List<dynamic>?,
      carbonFootprint: CarbonFootprint.fromJson(json['carbon_footprint'] as Map<String, dynamic>?),
      nutritionInfo: NutritionInfo.fromJson(json['nutrition_info'] as Map<String, dynamic>?),
      barcodeValue: json['barcode_value'] as String?,
      barcodeImage: json['barcode_image'] as String?,
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt']) : null,
      v: json['__v'] as int?,
      notify: json['notify'] as bool?,
      isMostSelling: json['isMostSelling'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'total_stock_kg': totalStockKg,
      'reserved_kg': reservedKg,
      'sold_kg': soldKg,
      'price_per_kg': pricePerKg,
      'seasonalCapacity': seasonalCapacity,
      'productSKUs': productSKUs,
      'images': images,
      'description': description,
      'status': status,
      'category': category?.toJson(),
      'userId': userId,
      'source_location': sourceLocation,
      'average_rating': averageRating,
      'rating_count': ratingCount,
      'ratings': ratings,
      'carbon_footprint': carbonFootprint?.toJson(),
      'nutrition_info': nutritionInfo?.toJson(),
      'barcode_value': barcodeValue,
      'barcode_image': barcodeImage,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      '__v': v,
      'notify': notify,
      'isMostSelling': isMostSelling,
    };
  }
}
