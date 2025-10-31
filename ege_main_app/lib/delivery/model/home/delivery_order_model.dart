
class DeliveryOrderModel {
  final String id;
  final String user;
  final String status;
  final String trackingStatus;
  final double totalAmount;
  final String? deliveryAddress;
  final String? deliveryAddressId;
  final String? pincode;
  final String paymentStatus;
  final String paymentType;
  final String? stripePaymentIntentId;
  final String? deliveryPartner;
  final String? cancellationReason;
  final String? estimatedDeliveryTime;
  final String? deliveryNotes;
  final CurrentLocation? currentLocation;
  final List<OrderProduct> products;
  final String createdAt;
  final String updatedAt;

  DeliveryOrderModel({
    required this.id,
    required this.user,
    required this.status,
    required this.trackingStatus,
    required this.totalAmount,
    this.deliveryAddress,
    this.deliveryAddressId,
    this.pincode,
    required this.paymentStatus,
    required this.paymentType,
    this.stripePaymentIntentId,
    this.deliveryPartner,
    this.cancellationReason,
    this.estimatedDeliveryTime,
    this.deliveryNotes,
    this.currentLocation,
    required this.products,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DeliveryOrderModel.fromJson(Map<String, dynamic> json) {
    return DeliveryOrderModel(
      id: json["_id"] ?? "",
      user: json["user"] ?? "",
      status: json["status"] ?? "",
      trackingStatus: json["trackingStatus"] ?? "",
      totalAmount: (json["totalAmount"] ?? 0).toDouble(),
      deliveryAddress: json["deliveryAddress"],
      deliveryAddressId: json["deliveryAddressId"],
      pincode: json["pincode"],
      paymentStatus: json["paymentStatus"] ?? "",
      paymentType: json["paymentType"] ?? "",
      stripePaymentIntentId: json["stripePaymentIntentId"],
      deliveryPartner: json["deliveryPartner"],
      cancellationReason: json["cancellationReason"],
      estimatedDeliveryTime: json["estimatedDeliveryTime"],
      deliveryNotes: json["deliveryNotes"],
      currentLocation: json["currentLocation"] != null
          ? CurrentLocation.fromJson(json["currentLocation"])
          : null,
      products: (json["products"] as List<dynamic>? ?? [])
          .map((e) => OrderProduct.fromJson(e))
          .toList(),
      createdAt: json["createdAt"] ?? "",
      updatedAt: json["updatedAt"] ?? "",
    );
  }
}

class CurrentLocation {
  final double? latitude;
  final double? longitude;

  CurrentLocation({
    this.latitude,
    this.longitude,
  });

  factory CurrentLocation.fromJson(Map<String, dynamic> json) {
    return CurrentLocation(
      latitude: json["latitude"]?.toDouble(),
      longitude: json["longitude"]?.toDouble(),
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
      product: ProductModel.fromJson(json["product"] ?? {}),
      quantity: json["quantity"] ?? 0,
      price: (json["price"] ?? 0).toDouble(),
    );
  }
}

class ProductModel {
  final String id;
  final String name;
  final List<String> images;
  final double totalStockKg;
  final double reservedKg;
  final double soldKg;
  final double seasonalCapacity;
  final List<String> productSKUs;
  final double pricePerKg;
  final String? barcodeValue;
  final String? barcodeImage;
  final String? description;
  final String status;
  final String category;
  final String userId;
  final String? sourceLocation;
  final double averageRating;
  final int ratingCount;
  final bool notify;
  final bool isMostSelling;
  final String? expiryDate;
  final String? coldStorageId;
  final CarbonFootprint? carbonFootprint;
  final NutritionInfo? nutritionInfo;
  final String createdAt;
  final String updatedAt;

  ProductModel({
    required this.id,
    required this.name,
    required this.images,
    required this.totalStockKg,
    required this.reservedKg,
    required this.soldKg,
    required this.seasonalCapacity,
    required this.productSKUs,
    required this.pricePerKg,
    this.barcodeValue,
    this.barcodeImage,
    this.description,
    required this.status,
    required this.category,
    required this.userId,
    this.sourceLocation,
    required this.averageRating,
    required this.ratingCount,
    required this.notify,
    required this.isMostSelling,
    this.expiryDate,
    this.coldStorageId,
    this.carbonFootprint,
    this.nutritionInfo,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["_id"] ?? "",
      name: json["name"] ?? "",
      images: (json["images"] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      totalStockKg: (json["total_stock_kg"] ?? 0).toDouble(),
      reservedKg: (json["reserved_kg"] ?? 0).toDouble(),
      soldKg: (json["sold_kg"] ?? 0).toDouble(),
      seasonalCapacity: (json["seasonalCapacity"] ?? 0).toDouble(),
      productSKUs: (json["productSKUs"] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      pricePerKg: (json["price_per_kg"] ?? 0).toDouble(),
      barcodeValue: json["barcode_value"],
      barcodeImage: json["barcode_image"],
      description: json["description"],
      status: json["status"] ?? "",
      category: json["category"] ?? "",
      userId: json["userId"] ?? "",
      sourceLocation: json["source_location"],
      averageRating: (json["average_rating"] ?? 0).toDouble(),
      ratingCount: json["rating_count"] ?? 0,
      notify: json["notify"] ?? false,
      isMostSelling: json["isMostSelling"] ?? false,
      expiryDate: json["expiryDate"],
      coldStorageId: json["coldStorageId"],
      carbonFootprint: json["carbon_footprint"] != null
          ? CarbonFootprint.fromJson(json["carbon_footprint"])
          : null,
      nutritionInfo: json["nutrition_info"] != null
          ? NutritionInfo.fromJson(json["nutrition_info"])
          : null,
      createdAt: json["createdAt"] ?? "",
      updatedAt: json["updatedAt"] ?? "",
    );
  }
}

class CarbonFootprint {
  final int rating;
  final String tag;

  CarbonFootprint({
    required this.rating,
    required this.tag,
  });

  factory CarbonFootprint.fromJson(Map<String, dynamic> json) {
    return CarbonFootprint(
      rating: json["rating"] ?? 0,
      tag: json["tag"] ?? "",
    );
  }
}

class NutritionInfo {
  final double energyKj;
  final double proteinG;
  final double carbohydrateG;
  final double sugarsG;
  final double dietaryFiberG;
  final double sodiumMg;
  final double servingSizeG;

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
      energyKj: (json["energy_kj"] ?? 0).toDouble(),
      proteinG: (json["protein_g"] ?? 0).toDouble(),
      carbohydrateG: (json["carbohydrate_g"] ?? 0).toDouble(),
      sugarsG: (json["sugars_g"] ?? 0).toDouble(),
      dietaryFiberG: (json["dietary_fiber_g"] ?? 0).toDouble(),
      sodiumMg: (json["sodium_mg"] ?? 0).toDouble(),
      servingSizeG: (json["serving_size_g"] ?? 0).toDouble(),
    );
  }
}
