/*
class CarbonFootprint {
  final int rating;
  final String tag;

  CarbonFootprint({
    required this.rating,
    required this.tag,
  });

  factory CarbonFootprint.fromJson(Map<String, dynamic> json) {
    return CarbonFootprint(
      rating: json['rating'] ?? 0,
      tag: json['tag'] ?? '',
    );
  }
}

class NutritionInfo {
  final int energyKj;
  final double proteinG;
  final double carbohydrateG;
  final double sugarsG;
  final double dietaryFiberG;
  final int sodiumMg;
  final int servingSizeG;

  NutritionInfo({
    required this.energyKj,
    required this.proteinG,
    required this.carbohydrateG,
    required this.sugarsG,
    required this.dietaryFiberG,
    required this.sodiumMg,
    required this.servingSizeG,
  });

  factory NutritionInfo.fromJson(Map<String, dynamic> json) {
    return NutritionInfo(
      energyKj: json['energy_kj'] ?? 0,
      proteinG: (json['protein_g'] ?? 0).toDouble(),
      carbohydrateG: (json['carbohydrate_g'] ?? 0).toDouble(),
      sugarsG: (json['sugars_g'] ?? 0).toDouble(),
      dietaryFiberG: (json['dietary_fiber_g'] ?? 0).toDouble(),
      sodiumMg: json['sodium_mg'] ?? 0,
      servingSizeG: json['serving_size_g'] ?? 0,
    );
  }
}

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
  final double reservedKg;
  final double soldKg;
  final int seasonalCapacity;
  final List<String> productSKUs;
  final String barcodeValue;
  final String? barcodeImage;
  final String? barcodeMetadata;
  final String userId;
  final String sourceLocation;
  final bool notify;
  final CarbonFootprint carbonFootprint;
  final NutritionInfo nutritionInfo;
  final int retailMarkupPercent;
  final String? coldStorageId;
  final DateTime createdAt;
  final DateTime updatedAt;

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
    required this.reservedKg,
    required this.soldKg,
    required this.seasonalCapacity,
    required this.productSKUs,
    required this.barcodeValue,
    this.barcodeImage,
    this.barcodeMetadata,
    required this.userId,
    required this.sourceLocation,
    required this.notify,
    required this.carbonFootprint,
    required this.nutritionInfo,
    required this.retailMarkupPercent,
    this.coldStorageId,
    required this.createdAt,
    required this.updatedAt,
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
      reservedKg: (json['reserved_kg'] ?? 0).toDouble(),
      soldKg: (json['sold_kg'] ?? 0).toDouble(),
      seasonalCapacity: json['seasonalCapacity'] ?? 0,
      productSKUs: json['productSKUs'] != null ? List<String>.from(json['productSKUs']) : [],
      barcodeValue: json['barcode_value'] ?? '',
      barcodeImage: json['barcode_image'],
      barcodeMetadata: json['barcode_metadata'],
      userId: json['userId'] ?? '',
      sourceLocation: json['source_location'] ?? '',
      notify: json['notify'] ?? false,
      carbonFootprint: json['carbon_footprint'] != null ? CarbonFootprint.fromJson(json['carbon_footprint']) : CarbonFootprint(rating: 0, tag: ''),
      nutritionInfo: json['nutrition_info'] != null ? NutritionInfo.fromJson(json['nutrition_info']) : NutritionInfo(
        energyKj: 0,
        proteinG: 0.0,
        carbohydrateG: 0.0,
        sugarsG: 0.0,
        dietaryFiberG: 0.0,
        sodiumMg: 0,
        servingSizeG: 0,
      ),
      retailMarkupPercent: (json['retailMarkupPercent'] ?? 0).toInt(),
      coldStorageId: json['coldStorageId'],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime.now(),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : DateTime.now(),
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
*/
class CarbonFootprint {
  final double  rating;
  final String tag;

  CarbonFootprint({
    required this.rating,
    required this.tag,
  });

  factory CarbonFootprint.fromJson(Map<String, dynamic> json) {
    return CarbonFootprint(
      rating: (json['rating'] ?? 0).toDouble(),
      tag: json['tag'] ?? '',
    );
  }
}

class NutritionInfo {
  final int energyKj;
  final double proteinG;
  final double carbohydrateG;
  final double sugarsG;
  final double dietaryFiberG;
  final int sodiumMg;
  final int servingSizeG;

  NutritionInfo({
    required this.energyKj,
    required this.proteinG,
    required this.carbohydrateG,
    required this.sugarsG,
    required this.dietaryFiberG,
    required this.sodiumMg,
    required this.servingSizeG,
  });

  factory NutritionInfo.fromJson(Map<String, dynamic> json) {
    return NutritionInfo(
      energyKj: json['energy_kj'] ?? 0,
      proteinG: (json['protein_g'] ?? 0).toDouble(),
      carbohydrateG: (json['carbohydrate_g'] ?? 0).toDouble(),
      sugarsG: (json['sugars_g'] ?? 0).toDouble(),
      dietaryFiberG: (json['dietary_fiber_g'] ?? 0).toDouble(),
      sodiumMg: json['sodium_mg'] ?? 0,
      servingSizeG: json['serving_size_g'] ?? 0,
    );
  }
}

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
  final List<dynamic> ratings;
  final bool isMostSelling;
  final bool isLiked;
  final String? expiryDate;
  final String? sourceLocation;
  final double totalStockKg;
  final double reservedKg;
  final double soldKg;
  final int seasonalCapacity;
  final List<String> productSKUs;
  final String barcodeValue;
  final String? barcodeImage;
  final  Map<String, dynamic>? barcodeMetadata;
  final String userId;
  final bool notify;
  final CarbonFootprint? carbonFootprint;
  final NutritionInfo? nutritionInfo;
  final int retailMarkupPercent;
  final int averageCo2Rating;
  final int co2RatingCount;
  final int b2bDiscountPercent;
  final double displayPrice;
  final double basePrice;
  final double b2bPrice;
  final double b2cPrice;
  final String offer;
  final String weight;
  final String mrp;
  final String? coldStorageId;
  final DateTime createdAt;
  final DateTime updatedAt;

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
    required this.ratings,
    required this.isMostSelling,
    required this.isLiked,
    this.expiryDate,
    this.sourceLocation,
    required this.totalStockKg,
    required this.reservedKg,
    required this.soldKg,
    required this.seasonalCapacity,
    required this.productSKUs,
    required this.barcodeValue,
    this.barcodeImage,
    this.barcodeMetadata,
    required this.userId,
    required this.notify,
    this.carbonFootprint,
    this.nutritionInfo,
    required this.retailMarkupPercent,
    required this.averageCo2Rating,
    required this.co2RatingCount,
    required this.b2bDiscountPercent,
    required this.displayPrice,
    required this.basePrice,
    required this.b2bPrice,
    required this.b2cPrice,
    required this.offer,
    required this.weight,
    required this.mrp,
    this.coldStorageId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory WishlistProductModel.fromJson(Map<String, dynamic> json) {
    return WishlistProductModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      pricePerKg: (json['price_per_kg'] ?? 0).toDouble(),
      images: List<String>.from(json['images'] ?? []),
      description: json['description'] ?? '',
      status: json['status'] ?? '',
      category: json['category'] is String
          ? json['category']
          : json['category']?['name'] ?? '',
      averageRating: (json['average_rating'] ?? 0).toDouble(),
      ratingCount: json['rating_count'] ?? 0,
      ratings: json['ratings'] ?? [],
      isMostSelling: json['isMostSelling'] ?? false,
      isLiked: json['isLiked'] ?? false,
      expiryDate: json['expiryDate'],
      sourceLocation: json['source_location'],
      totalStockKg: (json['total_stock_kg'] ?? 0).toDouble(),
      reservedKg: (json['reserved_kg'] ?? 0).toDouble(),
      soldKg: (json['sold_kg'] ?? 0).toDouble(),
      seasonalCapacity: json['seasonalCapacity'] ?? 0,
      productSKUs: List<String>.from(json['productSKUs'] ?? []),
      barcodeValue: json['barcode_value'] ?? '',
      barcodeImage: json['barcode_image'],
      barcodeMetadata: json['barcode_metadata'],
      userId: json['userId'] ?? '',
      notify: json['notify'] ?? false,
      carbonFootprint: json['carbon_footprint'] != null
          ? CarbonFootprint.fromJson(json['carbon_footprint'])
          : null,
      nutritionInfo: json['nutrition_info'] != null
          ? NutritionInfo.fromJson(json['nutrition_info'])
          : null,
      retailMarkupPercent: json['retailMarkupPercent'] ?? 0,
      averageCo2Rating: json['average_co2_rating'] ?? 0,
      co2RatingCount: json['co2_rating_count'] ?? 0,
      b2bDiscountPercent: json['b2bDiscountPercent'] ?? 0,
      displayPrice: (json['displayPrice'] ?? 0).toDouble(),
      basePrice: (json['basePrice'] ?? 0).toDouble(),
      b2bPrice: (json['b2bPrice'] ?? 0).toDouble(),
      b2cPrice: (json['b2cPrice'] ?? 0).toDouble(),
      offer: json['offer'] ?? '',
      weight: json['weight'] ?? '',
      mrp: json['mrp'] ?? '',
      coldStorageId: json['coldStorageId'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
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
      product: json['product'] != null
          ? WishlistProductModel.fromJson(json['product'])
          : null,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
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
      wishlist: (json['wishlist'] as List? ?? [])
          .map((e) => WishlistItemModel.fromJson(e))
          .toList(),
    );
  }
}
