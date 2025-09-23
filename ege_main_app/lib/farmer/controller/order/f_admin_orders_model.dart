import 'package:ege_main_app/model/pagination/pagination_model.dart';

class AdminOrdersResponse {
  final List<FarmerAdminOrderModel> orders;
  final PaginationModel pagination;

  AdminOrdersResponse({required this.orders,required this.pagination,});

  factory AdminOrdersResponse.fromJson(Map<String, dynamic> json) {
    return AdminOrdersResponse(
      orders: (json['orders'] as List<dynamic>)
          .map((e) => FarmerAdminOrderModel.fromJson(e))
          .toList(),
      pagination: PaginationModel.fromJson(json['pagination']),

    );
  }
}

class FarmerAdminOrderModel {
  final String id;
  final UserModel? user;
  final List<OrderProduct> products;
  final double totalAmount;
  final String status;
  final String trackingStatus;
  final String paymentStatus;
  final String paymentType;
  final String? deliveryAddress;
  final String? pincode;
  final String? cancellationReason;
  final String? estimatedDeliveryTime;
  final String? deliveryNotes;
  final DateTime createdAt;
  final DateTime updatedAt;

  FarmerAdminOrderModel({
    required this.id,
    this.user,
    required this.products,
    required this.totalAmount,
    required this.status,
    required this.trackingStatus,
    required this.paymentStatus,
    required this.paymentType,
    this.deliveryAddress,
    this.pincode,
    this.cancellationReason,
    this.estimatedDeliveryTime,
    this.deliveryNotes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory FarmerAdminOrderModel.fromJson(Map<String, dynamic> json) {
    return FarmerAdminOrderModel(
      id: json['_id'] ?? '',
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
      products: (json['products'] as List<dynamic>)
          .map((e) => OrderProduct.fromJson(e))
          .toList(),
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      status: json['status'] ?? '',
      trackingStatus: json['trackingStatus'] ?? '',
      paymentStatus: json['paymentStatus'] ?? '',
      paymentType: json['paymentType'] ?? '',
      deliveryAddress: json['deliveryAddress'],
      pincode: json['pincode'],
      cancellationReason: json['cancellationReason'],
      estimatedDeliveryTime: json['estimatedDeliveryTime'],
      deliveryNotes: json['deliveryNotes'],
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
    );
  }
}

class UserModel {
  final String id;
  final String firstName;
  final String lastName;
  final String email;

  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
    );
  }
}

class OrderProduct {
  final ProductModel product;
  final int quantity;
  final double price;

  OrderProduct({
    required this.product,
    required this.quantity,
    required this.price,
  });

  factory OrderProduct.fromJson(Map<String, dynamic> json) {
    return OrderProduct(
      product: ProductModel.fromJson(json['product']),
      quantity: json['quantity'] ?? 0,
      price: (json['price'] ?? 0).toDouble(),
    );
  }
}

class ProductModel {
  final String id;
  final String name;
  final int totalStockKg;
  final int reservedKg;
  final int soldKg;
  final int seasonalCapacity;
  final List<String> productSKUs;
  final double pricePerKg;
  final List<String> images;
  final String barcodeValue;
  final String barcodeImage;
  final String description;
  final String status;
  final String category;
  final String userId;
  final String? sourceLocation;
  final double averageRating;
  final int ratingCount;
  final List<dynamic> ratings;
  final bool notify;
  final bool isMostSelling;
  final String expiryDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  final CarbonFootprint? carbonFootprint;
  final NutritionInfo? nutritionInfo;

  ProductModel({
    required this.id,
    required this.name,
    required this.totalStockKg,
    required this.reservedKg,
    required this.soldKg,
    required this.seasonalCapacity,
    required this.productSKUs,
    required this.pricePerKg,
    required this.images,
    required this.barcodeValue,
    required this.barcodeImage,
    required this.description,
    required this.status,
    required this.category,
    required this.userId,
    this.sourceLocation,
    required this.averageRating,
    required this.ratingCount,
    required this.ratings,
    required this.notify,
    required this.isMostSelling,
    required this.expiryDate,
    required this.createdAt,
    required this.updatedAt,
    this.carbonFootprint,
    this.nutritionInfo,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      totalStockKg: json['total_stock_kg'] ?? 0,
      reservedKg: json['reserved_kg'] ?? 0,
      soldKg: json['sold_kg'] ?? 0,
      seasonalCapacity: json['seasonalCapacity'] ?? 0,
      productSKUs: (json['productSKUs'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      pricePerKg: (json['price_per_kg'] ?? 0).toDouble(),
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      barcodeValue: json['barcode_value']?.toString() ?? '',
      barcodeImage: json['barcode_image']?.toString() ?? '',
      description: json['description'] ?? '',
      status: json['status'] ?? '',
      category: json['category'] ?? '',
      userId: json['userId'] ?? '',
      sourceLocation: json['source_location'],
      averageRating: (json['average_rating'] ?? 0).toDouble(),
      ratingCount: json['rating_count'] ?? 0,
      ratings: json['ratings'] ?? [],
      notify: json['notify'] ?? false,
      isMostSelling: json['isMostSelling'] ?? false,
      expiryDate: json['expiryDate'] ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
      carbonFootprint: json['carbon_footprint'] != null
          ? CarbonFootprint.fromJson(json['carbon_footprint'])
          : null,
      nutritionInfo: json['nutrition_info'] != null
          ? NutritionInfo.fromJson(json['nutrition_info'])
          : null,
    );
  }
}

class CarbonFootprint {
  final int rating;
  final String tag;

  CarbonFootprint({required this.rating, required this.tag});

  factory CarbonFootprint.fromJson(Map<String, dynamic> json) {
    return CarbonFootprint(
      rating: json['rating'] ?? 0,
      tag: json['tag'] ?? '',
    );
  }
}

class NutritionInfo {
  final int? energyKj;
  final double? proteinG;
  final double? carbohydrateG;
  final double? sugarsG;
  final double? dietaryFiberG;
  final double? sodiumMg;
  final int? servingSizeG;

  NutritionInfo({
    this.energyKj,
    this.proteinG,
    this.carbohydrateG,
    this.sugarsG,
    this.dietaryFiberG,
    this.sodiumMg,
    this.servingSizeG,
  });

  factory NutritionInfo.fromJson(Map<String, dynamic> json) {
    return NutritionInfo(
      energyKj: json['energy_kj'],
      proteinG: (json['protein_g'] != null)
          ? (json['protein_g'] as num).toDouble()
          : null,
      carbohydrateG: (json['carbohydrate_g'] != null)
          ? (json['carbohydrate_g'] as num).toDouble()
          : null,
      sugarsG:
      (json['sugars_g'] != null) ? (json['sugars_g'] as num).toDouble() : null,
      dietaryFiberG: (json['dietary_fiber_g'] != null)
          ? (json['dietary_fiber_g'] as num).toDouble()
          : null,
      sodiumMg: (json['sodium_mg'] != null)
          ? (json['sodium_mg'] as num).toDouble()
          : null,
      servingSizeG: json['serving_size_g'],
    );
  }
}
