class GetCartModel {
  final bool success;
  final List<CartItemModel> cart;
  final num originalSubtotal;
  final num subtotal;
  final num discount;
  final AppliedCoupon? appliedCoupon;
  final num carbonImpactPoints;
  final num carbonDiscountAmount;
  final num deliveryFee;
  final num totalAmount;

  GetCartModel({
    required this.success,
    required this.cart,
    required this.originalSubtotal,
    required this.subtotal,
    required this.discount,
    this.appliedCoupon,
    required this.carbonImpactPoints,
    required this.carbonDiscountAmount,
    required this.deliveryFee,
    required this.totalAmount,
  });

  factory GetCartModel.fromJson(Map<String, dynamic> json) {
    return GetCartModel(
      success: json['success'] ?? false,
      cart: json['cart'] != null 
          ? (json['cart'] as List)
              .map((e) => CartItemModel.fromJson(e ?? {}))
              .toList()
          : [],
      originalSubtotal: json['originalSubtotal'] ?? 0,
      subtotal: json['subtotal'] ?? 0,
      discount: json['discount'] ?? 0,
      appliedCoupon: json['appliedCoupon'] != null 
    ? AppliedCoupon.fromJson(json['appliedCoupon']) 
    : null,
      carbonImpactPoints: json['carbonImpactPoints'] ?? 0,
      carbonDiscountAmount: json['carbonDiscountAmount'] ?? 0,
      deliveryFee: json['deliveryFee'] ?? 0,
      totalAmount: json['totalAmount'] ?? 0,
    );
  }
}

class CartItemModel {
  final String id;
  final ProductModel product;
  final int quantity;
  final num itemTotal;

  CartItemModel({
    required this.id,
    required this.product,
    required this.quantity,
    required this.itemTotal,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['_id'] ?? '',
      product: ProductModel.fromJson(json['product'] ?? {}),
      quantity: json['quantity'] ?? 0,
      itemTotal: json['itemTotal'] ?? 0,
    );
  }
}

class ProductModel {
  final String id;
  final String name;
  final dynamic totalStockKg;
  final dynamic soldKg;
  final dynamic seasonalCapacity;
  final List<String> productSKUs;
  final List<String> images;
  final String description;
  final String status;
  final String category;
  final String userId;
  final dynamic pricePerKg;
  final dynamic reservedKg;
  final String sourceLocation;
  final dynamic averageRating;
  final dynamic ratingCount;
  final List<dynamic> ratings;
  final bool isMostSelling;
  final bool isLiked;
  final String? expiryDate;
  final String? barcodeValue;
  final String? barcodeImage;
  final BarcodeMetadata? barcodeMetadata;
  final bool notify;
  final dynamic retailMarkupPercent;
  final dynamic averageCo2Rating;
  final dynamic co2RatingCount;
  final String? coldStorageId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? flashSaleEndTime;
  final CarbonFootprint? carbonFootprint;
  final NutritionInfo? nutritionInfo;
  final dynamic basePrice;
  final dynamic markupPercent;

  ProductModel({
    required this.id,
    required this.name,
    required this.totalStockKg,
    required this.soldKg,
    required this.seasonalCapacity,
    required this.productSKUs,
    required this.images,
    required this.description,
    required this.status,
    required this.category,
    required this.userId,
    required this.pricePerKg,
    required this.reservedKg,
    required this.sourceLocation,
    required this.averageRating,
    required this.ratingCount,
    required this.ratings,
    required this.isMostSelling,
    required this.isLiked,
    this.expiryDate,
    this.barcodeValue,
    this.barcodeImage,
    this.barcodeMetadata,
    required this.notify,
    required this.retailMarkupPercent,
    required this.averageCo2Rating,
    required this.co2RatingCount,
    this.coldStorageId,
    required this.createdAt,
    required this.updatedAt,
    this.flashSaleEndTime,
    this.carbonFootprint,
    this.nutritionInfo,
    required this.basePrice,
    required this.markupPercent,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      totalStockKg: json['total_stock_kg'] ?? 0,
      soldKg: json['sold_kg'] ?? 0,
      seasonalCapacity: json['seasonalCapacity'] ?? 0,
      productSKUs: List<String>.from(json['productSKUs'] ?? []),
      images: List<String>.from(json['images'] ?? []),
      description: json['description'] ?? '',
      status: json['status'] ?? '',
      category: json['category'] ?? '',
      userId: json['userId'] ?? '',
      pricePerKg: json['price_per_kg'] ?? 0,
      reservedKg: json['reserved_kg'] ?? 0,
      sourceLocation: json['source_location'] ?? '',
      averageRating: (json['average_rating'] ?? 0.0).toDouble(),
      ratingCount: json['rating_count'] ?? 0,
      ratings: List<dynamic>.from(json['ratings'] ?? []),
      isMostSelling: json['isMostSelling'] ?? false,
      isLiked: json['isLiked'] ?? false,
      expiryDate: json['expiryDate'],
      barcodeValue: json['barcode_value'],
      barcodeImage: json['barcode_image'],
      barcodeMetadata: json['barcode_metadata'] != null
          ? BarcodeMetadata.fromJson(json['barcode_metadata'])
          : null,
      notify: json['notify'] ?? false,
      retailMarkupPercent: json['retailMarkupPercent'] ?? 0,
      averageCo2Rating: json['average_co2_rating'] ?? 0,
      co2RatingCount: json['co2_rating_count'] ?? 0,
      coldStorageId: json['coldStorageId'],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime.now(),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : DateTime.now(),
      flashSaleEndTime: json['flashSaleEndTime'],
      carbonFootprint: json['carbon_footprint'] != null
          ? CarbonFootprint.fromJson(json['carbon_footprint'])
          : null,
      nutritionInfo: json['nutrition_info'] != null
          ? NutritionInfo.fromJson(json['nutrition_info'])
          : null,
      basePrice: json['basePrice'] ?? 0,
      markupPercent: json['markupPercent'] ?? 0,
    );
  }
}

class CarbonFootprint {
  final dynamic rating;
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
  final num energyKj;
  final num proteinG;
  final num carbohydrateG;
  final num sugarsG;
  final num dietaryFiberG;
  final num sodiumMg;
  final num servingSizeG;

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
      proteinG: json['protein_g'] ?? 0,
      carbohydrateG: json['carbohydrate_g'] ?? 0,
      sugarsG: json['sugars_g'] ?? 0,
      dietaryFiberG: json['dietary_fiber_g'] ?? 0,
      sodiumMg: json['sodium_mg'] ?? 0,
      servingSizeG: json['serving_size_g'] ?? 0,
    );
  }
}

class BarcodeMetadata {
  final String productId;
  final String categoryId;
  final String name;
  final String status;
  final DateTime generatedAt;

  BarcodeMetadata({
    required this.productId,
    required this.categoryId,
    required this.name,
    required this.status,
    required this.generatedAt,
  });

  factory BarcodeMetadata.fromJson(Map<String, dynamic> json) {
    return BarcodeMetadata(
      productId: json['productId'] ?? '',
      categoryId: json['categoryId'] ?? '',
      name: json['name'] ?? '',
      status: json['status'] ?? '',
      generatedAt: json['generatedAt'] != null 
          ? DateTime.parse(json['generatedAt']) 
          : DateTime.now(),
    );
  }
}

class AppliedCoupon {
  final String code;
  final String description;
  final dynamic discountType;
  final dynamic discountValue;

  AppliedCoupon({
    required this.code,
    required this.description,
    required this.discountType,
    required this.discountValue,
  });

  factory AppliedCoupon.fromJson(Map<String, dynamic> json) {
    return AppliedCoupon(
      code: json['code'] ?? '',
      description: json['description'] ?? '',
      discountType: json['discountType'] ?? 0,
      discountValue: json['discountValue'] ?? 0,
    );
  }
}
