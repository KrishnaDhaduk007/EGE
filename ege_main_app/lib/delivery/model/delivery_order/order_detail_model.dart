class OrderDetailModel {
  final OrderDetail order;

  OrderDetailModel({
    required this.order,
  });

  factory OrderDetailModel.fromJson(Map<String, dynamic> json) {
    return OrderDetailModel(
      order: OrderDetail.fromJson(json["order"] ?? {}),
    );
  }
}

class OrderDetail {
  final CurrentLocation? currentLocation;
  final LastUpdatedBy? lastUpdatedBy;
  final String id;
  final UserDetail user;
  final String? farmer;
  final String? farmerStatus;
  final List<OrderProductDetail> products;
  final double totalAmount;
  final String? purchaseNumber;
  final String? receiptNumber;
  final double subscriptionBenefit;
  final String? coupon;
  final String? couponCode;
  final double discountAmount;
  final String status;
  final String trackingStatus;
  final String paymentStatus;
  final String paymentType;
  final String? stripePaymentIntentId;
  final String? razorpayOrderId;
  final String? razorpayPaymentId;
  final DeliveryPartner? deliveryPartner;
  final DeliveryAddressId? deliveryAddressId;
  final String deliveryAddress;
  final String? pinCode;
  final String? cancellationReason;
  final String? estimatedDeliveryTime;
  final String? deliveryNotes;
  final String? customerContactNumber;
  final String? alternateContactNumber;
  final String? deliveryInstructions;
  final String? specialRequirements;
  final String? preferredDeliveryTime;
  final String? rescheduledDeliveryTime;
  final String? customerNotes;
  final double? deliveryDistance;
  final double? co2SavedGrams;
  final String? co2CalculatedAt;
  final String orderType;
  final String? deliverySpeed;
  final String? subscriptionId;
  final List<dynamic>? updateHistory;
  final String createdAt;
  final String updatedAt;
  final String? carbonImpact;
  final String? shipmentLabel;
  final double? originalSubtotal;
  final double? subtotal;

  OrderDetail({
    this.currentLocation,
    this.lastUpdatedBy,
    required this.id,
    required this.user,
    this.farmer,
    this.farmerStatus,
    required this.products,
    required this.totalAmount,
    this.purchaseNumber,
    this.receiptNumber,
    required this.subscriptionBenefit,
    this.coupon,
    this.couponCode,
    required this.discountAmount,
    required this.status,
    required this.trackingStatus,
    required this.paymentStatus,
    required this.paymentType,
    this.stripePaymentIntentId,
    this.razorpayOrderId,
    this.razorpayPaymentId,
    this.deliveryPartner,
    this.deliveryAddressId,
    required this.deliveryAddress,
    this.pinCode,
    this.cancellationReason,
    this.estimatedDeliveryTime,
    this.deliveryNotes,
    this.customerContactNumber,
    this.alternateContactNumber,
    this.deliveryInstructions,
    this.specialRequirements,
    this.preferredDeliveryTime,
    this.rescheduledDeliveryTime,
    this.customerNotes,
    this.deliveryDistance,
    this.co2SavedGrams,
    this.co2CalculatedAt,
    required this.orderType,
    this.deliverySpeed,
    this.subscriptionId,
    this.updateHistory,
    required this.createdAt,
    required this.updatedAt,
    this.carbonImpact,
    this.shipmentLabel,
    this.originalSubtotal,
    this.subtotal,
  });

  factory OrderDetail.fromJson(Map<String, dynamic> json) {
    return OrderDetail(
      currentLocation: json["currentLocation"] != null
          ? CurrentLocation.fromJson(json["currentLocation"])
          : null,
      lastUpdatedBy: json["lastUpdatedBy"] != null
          ? LastUpdatedBy.fromJson(json["lastUpdatedBy"])
          : null,
      id: json["_id"] ?? "",
      user: UserDetail.fromJson(json["user"] ?? {}),
      farmer: json["farmer"],
      farmerStatus: json["farmerStatus"],
      products: (json["products"] as List<dynamic>? ?? [])
          .map((e) => OrderProductDetail.fromJson(e))
          .toList(),
      totalAmount: (json["totalAmount"] ?? 0).toDouble(),
      purchaseNumber: json["purchaseNumber"],
      receiptNumber: json["receiptNumber"],
      subscriptionBenefit: (json["subscriptionBenefit"] ?? 0).toDouble(),
      coupon: json["coupon"],
      couponCode: json["couponCode"],
      discountAmount: (json["discountAmount"] ?? 0).toDouble(),
      status: json["status"] ?? "",
      trackingStatus: json["trackingStatus"] ?? "",
      paymentStatus: json["paymentStatus"] ?? "",
      paymentType: json["paymentType"] ?? "",
      stripePaymentIntentId: json["stripePaymentIntentId"],
      razorpayOrderId: json["razorpayOrderId"],
      razorpayPaymentId: json["razorpayPaymentId"],
      deliveryPartner: json["deliveryPartner"] != null
          ? DeliveryPartner.fromJson(json["deliveryPartner"])
          : null,
      deliveryAddressId: json["deliveryAddressId"] != null
          ? DeliveryAddressId.fromJson(json["deliveryAddressId"])
          : null,
      deliveryAddress: json["deliveryAddress"] ?? "",
      pinCode: json["pincode"],
      cancellationReason: json["cancellationReason"],
      estimatedDeliveryTime: json["estimatedDeliveryTime"],
      deliveryNotes: json["deliveryNotes"],
      customerContactNumber: json["customerContactNumber"],
      alternateContactNumber: json["alternateContactNumber"],
      deliveryInstructions: json["deliveryInstructions"],
      specialRequirements: json["specialRequirements"],
      preferredDeliveryTime: json["preferredDeliveryTime"],
      rescheduledDeliveryTime: json["rescheduledDeliveryTime"],
      customerNotes: json["customerNotes"],
      deliveryDistance: json["deliveryDistance"]?.toDouble(),
      co2SavedGrams: json["co2SavedGrams"]?.toDouble(),
      co2CalculatedAt: json["co2CalculatedAt"],
      orderType: json["orderType"] ?? "",
      deliverySpeed: json["deliverySpeed"],
      subscriptionId: json["subscriptionId"],
      updateHistory: json["updateHistory"] as List<dynamic>?,
      createdAt: json["createdAt"] ?? "",
      updatedAt: json["updatedAt"] ?? "",
      carbonImpact: json["carbonImpact"],
      shipmentLabel: json["shipmentLabel"],
      originalSubtotal: json["originalSubtotal"]?.toDouble(),
      subtotal: json["subtotal"]?.toDouble(),
    );
  }
}

class UserDetail {
  final String id;
  final String firstName;
  final String lastName;
  final String mobile;
  final String email;
  final String? password;
  final String? profileImage;
  final String? governmentIdImage;
  final String platform;
  final String role;
  final String customerType;
  final String availability;
  final String farmerApprovalStatus;
  final int dailyDeliveryCapacity;
  final String? language;
  final String? referredBy;
  final double referralEarnings;
  final String status;
  final List<dynamic> heardFrom;
  final double profileRating;
  final List<String> addresses;
  final List<dynamic> bankAccounts;
  final List<dynamic> vehicles;
  final String createdAt;
  final String updatedAt;
  final bool isVerified;
  final String? address;
  final String? city;
  final String? country;
  final String? industry;
  final String? postalCode;

  UserDetail({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.mobile,
    required this.email,
    this.password,
    this.profileImage,
    this.governmentIdImage,
    required this.platform,
    required this.role,
    required this.customerType,
    required this.availability,
    required this.farmerApprovalStatus,
    required this.dailyDeliveryCapacity,
    this.language,
    this.referredBy,
    required this.referralEarnings,
    required this.status,
    required this.heardFrom,
    required this.profileRating,
    required this.addresses,
    required this.bankAccounts,
    required this.vehicles,
    required this.createdAt,
    required this.updatedAt,
    required this.isVerified,
    this.address,
    this.city,
    this.country,
    this.industry,
    this.postalCode,
  });

  factory UserDetail.fromJson(Map<String, dynamic> json) {
    return UserDetail(
      id: json["_id"] ?? "",
      firstName: json["firstName"] ?? "",
      lastName: json["lastName"] ?? "",
      mobile: json["mobile"] ?? "",
      email: json["email"] ?? "",
      password: json["password"],
      profileImage: json["profileImage"],
      governmentIdImage: json["governmentIdImage"],
      platform: json["platform"] ?? "",
      role: json["role"] ?? "",
      customerType: json["customerType"] ?? "",
      availability: json["availability"] ?? "",
      farmerApprovalStatus: json["farmerApprovalStatus"] ?? "",
      dailyDeliveryCapacity: json["dailyDeliveryCapacity"] ?? 0,
      language: json["language"],
      referredBy: json["referredBy"],
      referralEarnings: (json["referralEarnings"] ?? 0).toDouble(),
      status: json["status"] ?? "",
      heardFrom: json["heardFrom"] as List<dynamic>? ?? [],
      profileRating: (json["profileRating"] ?? 0).toDouble(),
      addresses: (json["addresses"] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      bankAccounts: json["bankAccounts"] as List<dynamic>? ?? [],
      vehicles: json["vehicles"] as List<dynamic>? ?? [],
      createdAt: json["createdAt"] ?? "",
      updatedAt: json["updatedAt"] ?? "",
      isVerified: json["isVerified"] ?? false,
      address: json["address"],
      city: json["city"],
      country: json["country"],
      industry: json["industry"],
      postalCode: json["postalCode"],
    );
  }

  String get fullName {
    if (firstName.isNotEmpty && lastName.isNotEmpty) {
      return "$firstName $lastName";
    } else if (firstName.isNotEmpty) {
      return firstName;
    } else if (lastName.isNotEmpty) {
      return lastName;
    } else {
      return "Unknown";
    }
  }
}

class OrderProductDetail {
  final ProductDetail product;
  final int quantity;
  final double price;
  final String id;

  OrderProductDetail({
    required this.product,
    required this.quantity,
    required this.price,
    required this.id,
  });

  factory OrderProductDetail.fromJson(Map<String, dynamic> json) {
    return OrderProductDetail(
      product: ProductDetail.fromJson(json["product"] ?? {}),
      quantity: json["quantity"] ?? 0,
      price: (json["price"] ?? 0).toDouble(),
      id: json["_id"] ?? "",
    );
  }
}

class ProductDetail {
  final CarbonFootprint? carbonFootprint;
  final NutritionInfo? nutritionInfo;
  final double retailMarkupPercent;
  final String id;
  final String name;
  final double totalStockKg;
  final double reservedKg;
  final double soldKg;
  final bool? isLiked;
  final double seasonalCapacity;
  final List<String> productSKUs;
  final double pricePerKg;
  final List<String> images;
  final Map<String, dynamic>? barcodeMetadata;
  final String? barcodeValue;
  final String? barcodeImage;
  final String? description;
  final String status;
  final String category;
  final String userId;
  final String? sourceLocation;
  final double averageRating;
  final int ratingCount;
  final List<dynamic> ratings;
  final bool notify;
  final bool isMostSelling;
  final String? expiryDate;
  final String? coldStorageId;
  final double averageCo2Rating;
  final int co2RatingCount;
  final String? flashSaleEndTime;
  final String createdAt;
  final String updatedAt;

  ProductDetail({
    this.carbonFootprint,
    this.nutritionInfo,
    required this.retailMarkupPercent,
    required this.id,
    required this.name,
    required this.totalStockKg,
    required this.reservedKg,
    required this.soldKg,
     this.isLiked,
    required this.seasonalCapacity,
    required this.productSKUs,
    required this.pricePerKg,
    required this.images,
    this.barcodeMetadata,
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
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductDetail.fromJson(Map<String, dynamic> json) {
    return ProductDetail(
      carbonFootprint: json["carbon_footprint"] != null
          ? CarbonFootprint.fromJson(json["carbon_footprint"])
          : null,
      nutritionInfo: json["nutrition_info"] != null
          ? NutritionInfo.fromJson(json["nutrition_info"])
          : null,
      retailMarkupPercent: (json["retailMarkupPercent"] ?? 0).toDouble(),
      id: json["_id"] ?? "",
      name: json["name"] ?? "",
      totalStockKg: (json["total_stock_kg"] ?? 0).toDouble(),
      reservedKg: (json["reserved_kg"] ?? 0).toDouble(),
      soldKg: (json["sold_kg"] ?? 0).toDouble(),
      seasonalCapacity: (json["seasonalCapacity"] ?? 0).toDouble(),
      productSKUs: (json["productSKUs"] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      pricePerKg: (json["price_per_kg"] ?? 0).toDouble(),
      images: (json["images"] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      barcodeMetadata: json["barcode_metadata"],
      barcodeValue: json["barcode_value"],
      barcodeImage: json["barcode_image"],
      description: json["description"],
      status: json["status"] ?? "",
      category: json["category"] ?? "",
      userId: json["userId"] ?? "",
      sourceLocation: json["source_location"],
      averageRating: (json["average_rating"] ?? 0).toDouble(),
      ratingCount: (json["rating_count"] ?? 0).toInt(),
      ratings: json["ratings"] as List<dynamic>? ?? [],
      notify: json["notify"] ?? false,
      isMostSelling: json["isMostSelling"] ?? false,
      expiryDate: json["expiryDate"],
      coldStorageId: json["coldStorageId"],
      averageCo2Rating: (json["average_co2_rating"] ?? 0).toDouble(),
      co2RatingCount: (json["co2_rating_count"] ?? 0).toInt(),
      flashSaleEndTime: json["flashSaleEndTime"],
      createdAt: json["createdAt"] ?? "",
      updatedAt: json["updatedAt"] ?? "",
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

class Coupon {
  // Add coupon fields if needed based on API response

  Coupon();

  factory Coupon.fromJson(Map<String, dynamic> json) {
    return Coupon();
  }
}

class DeliveryPartner {
  final String id;
  final String firstName;
  final String lastName;
  final String mobile;
  final String email;
  final bool isVerified;
  final String? profileImage;
  final String? governmentIdImage;
  final String platform;
  final String role;
  final String customerType;
  final String availability;
  final String farmerApprovalStatus;
  final int dailyDeliveryCapacity;
  final String? language;
  final String? referredBy;
  final double referralEarnings;
  final String status;
  final List<dynamic> heardFrom;
  final double profileRating;
  final List<dynamic> addresses;
  final List<String> bankAccounts;
  final List<dynamic> vehicles;
  final String createdAt;
  final String updatedAt;

  DeliveryPartner({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.mobile,
    required this.email,
    required this.isVerified,
    this.profileImage,
    this.governmentIdImage,
    required this.platform,
    required this.role,
    required this.customerType,
    required this.availability,
    required this.farmerApprovalStatus,
    required this.dailyDeliveryCapacity,
    this.language,
    this.referredBy,
    required this.referralEarnings,
    required this.status,
    required this.heardFrom,
    required this.profileRating,
    required this.addresses,
    required this.bankAccounts,
    required this.vehicles,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DeliveryPartner.fromJson(Map<String, dynamic> json) {
    return DeliveryPartner(
      id: json["_id"] ?? "",
      firstName: json["firstName"] ?? "",
      lastName: json["lastName"] ?? "",
      mobile: json["mobile"] ?? "",
      email: json["email"] ?? "",
      isVerified: json["isVerified"] ?? false,
      profileImage: json["profileImage"],
      governmentIdImage: json["governmentIdImage"],
      platform: json["platform"] ?? "",
      role: json["role"] ?? "",
      customerType: json["customerType"] ?? "",
      availability: json["availability"] ?? "",
      farmerApprovalStatus: json["farmerApprovalStatus"] ?? "",
      dailyDeliveryCapacity: json["dailyDeliveryCapacity"] ?? 0,
      language: json["language"],
      referredBy: json["referredBy"],
      referralEarnings: (json["referralEarnings"] ?? 0).toDouble(),
      status: json["status"] ?? "",
      heardFrom: json["heardFrom"] as List<dynamic>? ?? [],
      profileRating: (json["profileRating"] ?? 0).toDouble(),
      addresses: json["addresses"] as List<dynamic>? ?? [],
      bankAccounts: (json["bankAccounts"] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      vehicles: json["vehicles"] as List<dynamic>? ?? [],
      createdAt: json["createdAt"] ?? "",
      updatedAt: json["updatedAt"] ?? "",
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
  final double latitude;
  final double longitude;
  final String createdAt;
  final String updatedAt;
  final int v;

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

class LastUpdatedBy {
  final String? userId;
  final String? role;
  final String? timestamp;

  LastUpdatedBy({
    this.userId,
    this.role,
    this.timestamp,
  });

  factory LastUpdatedBy.fromJson(Map<String, dynamic> json) {
    return LastUpdatedBy(
      userId: json["userId"],
      role: json["role"],
      timestamp: json["timestamp"],
    );
  }
}
