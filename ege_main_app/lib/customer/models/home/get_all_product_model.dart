import 'carbonfoot_print.dart';
import 'category_model.dart';
import 'nutrition_info_model.dart';

class GetAllProductModel {
  final String? id;
  final String? name;
  final dynamic totalStockKg;
  final dynamic reservedKg;
  final dynamic soldKg;
  final dynamic pricePerKg;
  dynamic seasonalCapacity;
  final List<String>? productSKUs;
  final List<String>? images;
  final String? description;
  final String? status;
  final CategoryModel? category;
  final String? userId;
  final String? sourceLocation;
  final dynamic averageRating;
  final dynamic ratingCount;
  final List<dynamic>? ratings;
  final CarbonFootprint? carbonFootprint;
  final NutritionInfo? nutritionInfo;
  final String? barcodeValue;
  final String? barcodeImage;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final dynamic v;
  final bool? notify;
  final bool? isMostSelling;
  final String? coldStorageId;
  final Map<String, dynamic>? barcodeMetadata;
  final DateTime? expiryDate;
  final dynamic displayPrice;
  final dynamic basePrice;
  final dynamic b2bPrice;
  final dynamic b2cPrice;
  final String? offer;
  final String? weight;
  final String? mrp;
  bool? isLiked;
  final dynamic averageCo2Rating;
  final dynamic co2RatingCount;
  final dynamic retailMarkupPercent;
  final bool? isSubscribed;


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
    this.coldStorageId,
    this.barcodeMetadata,
    this.expiryDate,
    this.displayPrice,
    this.basePrice,
    this.b2bPrice,
    this.b2cPrice,
    this.offer,
    this.weight,
    this.mrp,
    this.isLiked,
    this.averageCo2Rating,
    this.co2RatingCount,
    this.retailMarkupPercent,
    this.isSubscribed,
  });

  factory GetAllProductModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return GetAllProductModel();

    try {
      return GetAllProductModel(
        id: json['_id'] as String?,
        name: json['name'] as String?,
        totalStockKg: json['total_stock_kg'],
        reservedKg: json['reserved_kg'],
        soldKg: json['sold_kg'],
        pricePerKg: json['price_per_kg'],
        seasonalCapacity: json['seasonalCapacity'],
        productSKUs: json['productSKUs'] is List ? (json['productSKUs'] as List).map((e) => e.toString()).toList() : null,
        images: json['images'] is List ? (json['images'] as List).map((e) => e.toString()).toList() : null,
        description: json['description'] as String?,
        status: json['status'] as String?,
        category: CategoryModel.fromJson(json['category'] as Map<String, dynamic>?),
        userId: json['userId'] as String?,
        sourceLocation: json['source_location'] as String?,
        averageRating: json['average_rating'] is int ? (json['average_rating'] as int).toDouble() : json['average_rating'],
        ratingCount: json['rating_count'] is int ? json['rating_count'] : json['rating_count'],
        ratings: json['ratings'] is List ? json['ratings'] as List<dynamic> : null,
        carbonFootprint: CarbonFootprint.fromJson(json['carbon_footprint'] as Map<String, dynamic>?),
        nutritionInfo: NutritionInfo.fromJson(json['nutrition_info'] as Map<String, dynamic>?),
        barcodeValue: json['barcode_value'] as String?,
        barcodeImage: json['barcode_image'] as String?,
        createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt']) : null,
        updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt']) : null,
        v: json['__v'],
        notify: json['notify'] as bool?,
        isMostSelling: json['isMostSelling'] as bool?,
        coldStorageId: json['coldStorageId'] as String?,
        barcodeMetadata: json['barcode_metadata'] as Map<String, dynamic>?,
        expiryDate: json['expiryDate'] != null ? DateTime.tryParse(json['expiryDate']) : null,
        displayPrice: json['displayPrice'] is int ? (json['displayPrice'] as int).toDouble() : json['displayPrice'],
        basePrice: json['basePrice'] is int ? (json['basePrice'] as int).toDouble() : json['basePrice'],
        b2bPrice: json['b2bPrice'] is int ? (json['b2bPrice'] as int).toDouble() : json['b2bPrice'],
        b2cPrice: json['b2cPrice'] is int ? (json['b2cPrice'] as int).toDouble() : json['b2cPrice'],
        offer: json['offer'] as String?,
        weight: json['weight'] as String?,
        mrp: json['mrp'] as String?,
        isLiked: json['isLiked'] as bool?,
        averageCo2Rating: json['average_co2_rating'],
        co2RatingCount: json['co2_rating_count'],
        retailMarkupPercent: json['retailMarkupPercent'],
        isSubscribed: json['isSubscribed'] as bool?,
      );
    } catch (e) {
      print('Error parsing GetAllProductModel: $e');
      print('JSON data: $json');
      return GetAllProductModel();
    }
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
      'coldStorageId': coldStorageId,
      'barcode_metadata': barcodeMetadata,
      'expiryDate': expiryDate?.toIso8601String(),
      'displayPrice': displayPrice,
      'basePrice': basePrice,
      'b2bPrice': b2bPrice,
      'b2cPrice': b2cPrice,
      'offer': offer,
      'weight': weight,
      'mrp': mrp,
      'isLiked': isLiked,
      'average_co2_rating': averageCo2Rating,
      'co2_rating_count': co2RatingCount,
      'retailMarkupPercent': retailMarkupPercent,
      'isSubscribed': isSubscribed,
    };
  }
}
