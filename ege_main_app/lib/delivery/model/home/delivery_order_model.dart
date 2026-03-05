
class DeliveryOrderModel {
  String id;
  final User? user;
  final String? farmer;
  final String? farmerStatus;
  final String status;
  final String trackingStatus;
  final dynamic totalAmount;
  final String? deliveryAddress;
  final DeliveryAddressId? deliveryAddressId;
  final String? pinCode;
  final String paymentStatus;
  final String paymentType;
  final String? stripePaymentIntentId;
  final String? razorpayOrderId;
  final String? razorpayPaymentId;
  final String? deliveryPartner;
  final String? cancellationReason;
  final String? estimatedDeliveryTime;
  final String? deliveryNotes;
  final CurrentLocation? currentLocation;
  final List<OrderProduct> products;
  final String createdAt;
  final String updatedAt;
  final String? customerContactNumber;
  final String? alternateContactNumber;
  final String? deliveryInstructions;
  final String? specialRequirements;
  final String? preferredDeliveryTime;
  final String? rescheduledDeliveryTime;
  final String? customerNotes;
  final LastUpdatedBy? lastUpdatedBy;
  final List<dynamic>? updateHistory;
  dynamic deliveryDistance;
  final dynamic co2SavedGrams;
  final String? co2CalculatedAt;
  final String orderType;
  final String? deliverySpeed;
  final String? subscriptionId;
  final dynamic coupon;
  final String? couponCode;
  final dynamic discountAmount;
  dynamic customerLatitude;
  dynamic customerLongitude;

  DeliveryOrderModel({
    required this.id,
    this.user,
    this.farmer,
    this.farmerStatus,
    required this.status,
    required this.trackingStatus,
    required this.totalAmount,
    this.deliveryAddress,
    this.deliveryAddressId,
    this.pinCode,
    required this.paymentStatus,
    required this.paymentType,
    this.stripePaymentIntentId,
    this.razorpayOrderId,
    this.razorpayPaymentId,
    this.deliveryPartner,
    this.cancellationReason,
    this.estimatedDeliveryTime,
    this.deliveryNotes,
    this.currentLocation,
    required this.products,
    required this.createdAt,
    required this.updatedAt,
    this.customerContactNumber,
    this.alternateContactNumber,
    this.deliveryInstructions,
    this.specialRequirements,
    this.preferredDeliveryTime,
    this.rescheduledDeliveryTime,
    this.customerNotes,
    this.lastUpdatedBy,
    this.updateHistory,
    this.deliveryDistance,
    this.co2SavedGrams,
    this.co2CalculatedAt,
    required this.orderType,
    this.deliverySpeed,
    this.subscriptionId,
    this.coupon,
    this.couponCode,
    required this.discountAmount,
    this.customerLatitude,
    this.customerLongitude,
  });

  static String? _extractString(dynamic value, {String? mapKey}) {
    if (value == null) return null;
    if (value is String) return value;
    if (value is Map) {
      return value[mapKey ?? "_id"]?.toString();
    }
    return value.toString();
  }

  factory DeliveryOrderModel.fromJson(Map<String, dynamic> json) {
    return DeliveryOrderModel(
      id: json["_id"] ?? "",
      user: json["user"] != null ? User.fromJson(json["user"]) : null,
      farmer: _extractString(json["farmer"]),
      farmerStatus: _extractString(json["farmerStatus"]),
      status: json["status"] ?? "",
      trackingStatus: json["trackingStatus"] ?? "",
      totalAmount: (json["totalAmount"] ?? 0).toDouble(),
      deliveryAddress: json["deliveryAddress"],
      deliveryAddressId: json["deliveryAddressId"] != null ? DeliveryAddressId.fromJson(json["deliveryAddressId"]) : null,
      pinCode: _extractString(json["pincode"]),
      paymentStatus: json["paymentStatus"] ?? "",
      paymentType: json["paymentType"] ?? "",
      stripePaymentIntentId: _extractString(json["stripePaymentIntentId"]),
      razorpayOrderId: _extractString(json["razorpayOrderId"]),
      razorpayPaymentId: _extractString(json["razorpayPaymentId"]),
      deliveryPartner: _extractString(json["deliveryPartner"]),
      cancellationReason: _extractString(json["cancellationReason"]),
      estimatedDeliveryTime: _extractString(json["estimatedDeliveryTime"]),
      deliveryNotes: _extractString(json["deliveryNotes"]),
      currentLocation: json["currentLocation"] != null
          ? CurrentLocation.fromJson(json["currentLocation"])
          : null,
      products: (json["products"] as List<dynamic>? ?? [])
          .map((e) => OrderProduct.fromJson(e))
          .toList(),
      createdAt: json["createdAt"] ?? "",
      updatedAt: json["updatedAt"] ?? "",
      customerContactNumber: _extractString(json["customerContactNumber"]),
      alternateContactNumber: _extractString(json["alternateContactNumber"]),
      deliveryInstructions: _extractString(json["deliveryInstructions"]),
      specialRequirements: _extractString(json["specialRequirements"]),
      preferredDeliveryTime: _extractString(json["preferredDeliveryTime"]),
      rescheduledDeliveryTime: _extractString(json["rescheduledDeliveryTime"]),
      customerNotes: _extractString(json["customerNotes"]),
      lastUpdatedBy: json["lastUpdatedBy"] != null
          ? LastUpdatedBy.fromJson(json["lastUpdatedBy"])
          : null,
      updateHistory: json["updateHistory"] as List<dynamic>?,
      deliveryDistance: json["deliveryDistance"]?.toDouble(),
      co2SavedGrams: json["co2SavedGrams"]?.toDouble(),
      co2CalculatedAt: _extractString(json["co2CalculatedAt"]),
      orderType: json["orderType"] ?? "regular",
      deliverySpeed: _extractString(json["deliverySpeed"]),
      subscriptionId: _extractString(json["subscriptionId"]),
      coupon: json["coupon"],
      couponCode: _extractString(json["couponCode"]),
      discountAmount: (json["discountAmount"] ?? 0).toDouble(),
      customerLatitude: json["customerLatitude"]?.toDouble(),
      customerLongitude: json["customerLongitude"]?.toDouble(),
    );
  }
}

class DeliveryAddressId {
  final String id;
  final String userId;
  final String type;
  final String label;
  final String address;
  final String city;
  final String province;
  final String postalCode;
  final String country;
  final String phone;
  final dynamic latitude;
  final dynamic longitude;
  final String createdAt;
  final String updatedAt;
  final dynamic v;

  DeliveryAddressId({
    required this.id,
    required this.userId,
    required this.type,
    required this.label,
    required this.address,
    required this.city,
    required this.province,
    required this.postalCode,
    required this.country,
    required this.phone,
    required this.latitude,
    required this.longitude,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory DeliveryAddressId.fromJson(Map<String, dynamic> json) {
    return DeliveryAddressId(
      id: json["_id"] ?? "",
      userId: json["userId"] ?? "",
      type: json["type"] ?? "",
      label: json["label"] ?? "",
      address: json["address"] ?? "",
      city: json["city"] ?? "",
      province: json["province"] ?? "",
      postalCode: json["postalCode"] ?? "",
      country: json["country"] ?? "",
      phone: json["phone"] ?? "",
      latitude: (json["latitude"] ?? 0).toDouble(),
      longitude: (json["longitude"] ?? 0).toDouble(),
      createdAt: json["createdAt"] ?? "",
      updatedAt: json["updatedAt"] ?? "",
      v: json["__v"] ?? 0,
    );
  }
}

class CurrentLocation {
  final dynamic latitude;
  final dynamic longitude;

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
  final dynamic quantity;
  final dynamic price;
  final String id;

  OrderProduct({
    required this.product,
    required this.quantity,
    required this.price,
    required this.id,
  });

  factory OrderProduct.fromJson(Map<String, dynamic> json) {
    return OrderProduct(
      product: ProductModel.fromJson(json["product"] ?? {}),
      quantity: json["quantity"] ?? 0,
      price: (json["price"] ?? 0).toDouble(),
      id: json["_id"] ?? "",
    );
  }
}

class ProductModel {
  final String id;
  final String name;
  final List<String> images;
  final dynamic totalStockKg;
  final dynamic reservedKg;
  final dynamic soldKg;
  final dynamic seasonalCapacity;
  final List<String> productSKUs;
  final dynamic pricePerKg;
  final String? barcodeValue;
  final String? barcodeImage;
  final String? description;
  final String status;
  final String category;
  final String userId;
  final String? sourceLocation;
  final dynamic averageRating;
  final dynamic ratingCount;
  final List<dynamic> ratings;
  final bool notify;
  final bool isMostSelling;
  final String? expiryDate;
  final String? coldStorageId;
  final dynamic averageCo2Rating;
  final dynamic co2RatingCount;
  final String? flashSaleEndTime;
  final CarbonFootprint? carbonFootprint;
  final NutritionInfo? nutritionInfo;
  final String createdAt;
  final String updatedAt;
  final dynamic v;
  final dynamic retailMarkupPercent;
  final dynamic barcodeMetadata;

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
    required this.ratings,
    required this.notify,
    required this.isMostSelling,
    this.expiryDate,
    this.coldStorageId,
    required this.averageCo2Rating,
    required this.co2RatingCount,
    this.flashSaleEndTime,
    this.carbonFootprint,
    this.nutritionInfo,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.retailMarkupPercent,
    this.barcodeMetadata,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    String categoryValue = "";
    if (json["category"] != null) {
      if (json["category"] is String) {
        categoryValue = json["category"];
      } else if (json["category"] is Map) {
        // If category is populated as object, extract the _id
        categoryValue = json["category"]["_id"] ?? "";
      }
    }

    String userIdValue = "";
    if (json["userId"] != null) {
      if (json["userId"] is String) {
        userIdValue = json["userId"];
      } else if (json["userId"] is Map) {
        userIdValue = json["userId"]["_id"] ?? "";
      }
    }

    return ProductModel(
      id: json["_id"] ?? "",
      name: json["name"] ?? "",
      images: (json["images"] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .where((url) => url.isNotEmpty && url != "null")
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
      category: categoryValue,
      userId: userIdValue,
      sourceLocation: json["source_location"],
      averageRating: (json["average_rating"] ?? 0).toDouble(),
      ratingCount: json["rating_count"] ?? 0,
      ratings: json["ratings"] as List<dynamic>? ?? [],
      notify: json["notify"] ?? false,
      isMostSelling: json["isMostSelling"] ?? false,
      expiryDate: json["expiryDate"],
      coldStorageId: json["coldStorageId"],
      averageCo2Rating: (json["average_co2_rating"] ?? 0).toDouble(),
      co2RatingCount: json["co2_rating_count"] ?? 0,
      flashSaleEndTime: json["flashSaleEndTime"],
      carbonFootprint: json["carbon_footprint"] != null
          ? CarbonFootprint.fromJson(json["carbon_footprint"])
          : null,
      nutritionInfo: json["nutrition_info"] != null
          ? NutritionInfo.fromJson(json["nutrition_info"])
          : null,
      createdAt: json["createdAt"] ?? "",
      updatedAt: json["updatedAt"] ?? "",
      v: json["__v"] ?? 0,
      retailMarkupPercent: (json["retailMarkupPercent"] ?? 0).toDouble(),
      barcodeMetadata: json["barcode_metadata"],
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
      rating: json["rating"] ?? 0,
      tag: json["tag"] ?? "",
    );
  }
}

class NutritionInfo {
  final dynamic energyKj;
  final dynamic proteinG;
  final dynamic carbohydrateG;
  final dynamic sugarsG;
  final dynamic dietaryFiberG;
  final dynamic sodiumMg;
  final dynamic servingSizeG;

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

class User {
  final String id;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? mobile;

  User({
    required this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.mobile,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["_id"] ?? "",
      firstName: json["firstName"],
      lastName: json["lastName"],
      email: json["email"],
      mobile: json["mobile"],
    );
  }

  String get fullName {
    if (firstName != null && lastName != null) {
      return "$firstName $lastName";
    } else if (firstName != null) {
      return firstName!;
    } else if (lastName != null) {
      return lastName!;
    } else {
      return "Unknown";
    }
  }
}

class LastUpdatedBy {
  final String? userId;
  final String? role;
  final String? timestamp;

  LastUpdatedBy({
    this.userId,
    this.role,
    this.timestamp,
  });

  static String? _extractString(dynamic value) {
    if (value == null) return null;
    if (value is String) return value;
    if (value is Map) return value["_id"]?.toString();
    return value.toString();
  }

  factory LastUpdatedBy.fromJson(Map<String, dynamic> json) {
    return LastUpdatedBy(
      userId: _extractString(json["userId"]),
      role: _extractString(json["role"]),
      timestamp: _extractString(json["timestamp"]),
    );
  }
}
