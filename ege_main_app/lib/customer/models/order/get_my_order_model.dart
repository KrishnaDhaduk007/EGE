class GetMyorderModel {
  List<Orders>? orders;

  GetMyorderModel({this.orders});

  GetMyorderModel.fromJson(Map<String, dynamic> json) {
    if (json['orders'] != null) {
      orders = <Orders>[];
      json['orders'].forEach((v) {
        orders!.add(Orders.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (orders != null) {
      data['orders'] = orders!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Orders {
  String? id;
  User? user;
  String? farmerId;
  String? farmerStatus;
  List<Products>? products;
  double? totalAmount;
  dynamic coupon;
  String? couponCode;
  int? discountAmount;
  String? status;
  String? trackingStatus;
  String? paymentStatus;
  String? paymentType;
  String? stripePaymentIntentId;
  String? razorpayOrderId;
  String? razorpayPaymentId;
  dynamic deliveryPartner;
  String? deliveryAddressId;
  dynamic deliveryAddress;
  String? pincode;
  dynamic cancellationReason;
  dynamic estimatedDeliveryTime;
  dynamic deliveryNotes;
  String? customerContactNumber;
  dynamic alternateContactNumber;
  dynamic deliveryInstructions;
  dynamic specialRequirements;
  dynamic preferredDeliveryTime;
  dynamic rescheduledDeliveryTime;
  dynamic customerNotes;
  dynamic deliveryDistance;
  dynamic co2SavedGrams;
  dynamic co2CalculatedAt;
  String? orderType;
  String? deliverySpeed;
  String? subscriptionId;
  List<dynamic>? updateHistory;
  String? createdAt;
  String? updatedAt;
  CurrentLocation? currentLocation;
  LastUpdatedBy? lastUpdatedBy;

  Orders({
    this.id,
    this.user,
    this.farmerId,
    this.farmerStatus,
    this.products,
    this.totalAmount,
    this.coupon,
    this.couponCode,
    this.discountAmount,
    this.status,
    this.trackingStatus,
    this.paymentStatus,
    this.paymentType,
    this.stripePaymentIntentId,
    this.razorpayOrderId,
    this.razorpayPaymentId,
    this.deliveryPartner,
    this.deliveryAddressId,
    this.deliveryAddress,
    this.pincode,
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
    this.orderType,
    this.deliverySpeed,
    this.subscriptionId,
    this.updateHistory,
    this.createdAt,
    this.updatedAt,
    this.currentLocation,
    this.lastUpdatedBy,
  });

  Orders.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    farmerId = json['farmer']?.toString();
    farmerStatus = json['farmerStatus'];
    if (json['products'] != null) {
      products = <Products>[];
      json['products'].forEach((v) {
        products!.add(Products.fromJson(v));
      });
    }
    totalAmount = json['totalAmount']?.toDouble();
    coupon = json['coupon'];
    couponCode = json['couponCode'];
    discountAmount = json['discountAmount'];
    status = json['status'];
    trackingStatus = json['trackingStatus'];
    paymentStatus = json['paymentStatus'];
    paymentType = json['paymentType'];
    stripePaymentIntentId = json['stripePaymentIntentId'];
    razorpayOrderId = json['razorpayOrderId'];
    razorpayPaymentId = json['razorpayPaymentId'];
    deliveryPartner = json['deliveryPartner'];
    deliveryAddressId = json['deliveryAddressId']?.toString();
    deliveryAddress = json['deliveryAddress'];
    pincode = json['pincode'];
    cancellationReason = json['cancellationReason'];
    estimatedDeliveryTime = json['estimatedDeliveryTime'];
    deliveryNotes = json['deliveryNotes'];
    customerContactNumber = json['customerContactNumber'];
    alternateContactNumber = json['alternateContactNumber'];
    deliveryInstructions = json['deliveryInstructions'];
    specialRequirements = json['specialRequirements'];
    preferredDeliveryTime = json['preferredDeliveryTime'];
    rescheduledDeliveryTime = json['rescheduledDeliveryTime'];
    customerNotes = json['customerNotes'];
    deliveryDistance = json['deliveryDistance'];
    co2SavedGrams = json['co2SavedGrams'];
    co2CalculatedAt = json['co2CalculatedAt'];
    orderType = json['orderType'];
    deliverySpeed = json['deliverySpeed'];
    subscriptionId = json['subscriptionId']?.toString();
    if (json['updateHistory'] != null) {
      updateHistory = [];
      // json['updateHistory'].forEach((v) {
      //   updateHistory!.add(dynamic.fromJson(v));
      // });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    currentLocation = json['currentLocation'] != null
        ? CurrentLocation.fromJson(json['currentLocation'])
        : null;
    lastUpdatedBy = json['lastUpdatedBy'] != null
        ? LastUpdatedBy.fromJson(json['lastUpdatedBy'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    data['farmer'] = farmerId;
    data['farmerStatus'] = farmerStatus;
    if (products != null) {
      data['products'] = products!.map((v) => v.toJson()).toList();
    }
    data['totalAmount'] = totalAmount;
    data['coupon'] = coupon;
    data['couponCode'] = couponCode;
    data['discountAmount'] = discountAmount;
    data['status'] = status;
    data['trackingStatus'] = trackingStatus;
    data['paymentStatus'] = paymentStatus;
    data['paymentType'] = paymentType;
    data['stripePaymentIntentId'] = stripePaymentIntentId;
    data['razorpayOrderId'] = razorpayOrderId;
    data['razorpayPaymentId'] = razorpayPaymentId;
    data['deliveryPartner'] = deliveryPartner;
    data['deliveryAddressId'] = deliveryAddressId;
    data['deliveryAddress'] = deliveryAddress;
    data['pincode'] = pincode;
    data['cancellationReason'] = cancellationReason;
    data['estimatedDeliveryTime'] = estimatedDeliveryTime;
    data['deliveryNotes'] = deliveryNotes;
    data['customerContactNumber'] = customerContactNumber;
    data['alternateContactNumber'] = alternateContactNumber;
    data['deliveryInstructions'] = deliveryInstructions;
    data['specialRequirements'] = specialRequirements;
    data['preferredDeliveryTime'] = preferredDeliveryTime;
    data['rescheduledDeliveryTime'] = rescheduledDeliveryTime;
    data['customerNotes'] = customerNotes;
    data['deliveryDistance'] = deliveryDistance;
    data['co2SavedGrams'] = co2SavedGrams;
    data['co2CalculatedAt'] = co2CalculatedAt;
    data['orderType'] = orderType;
    data['deliverySpeed'] = deliverySpeed;
    data['subscriptionId'] = subscriptionId;
    if (updateHistory != null) {
      data['updateHistory'] = updateHistory;
    }
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    if (currentLocation != null) {
      data['currentLocation'] = currentLocation!.toJson();
    }
    if (lastUpdatedBy != null) {
      data['lastUpdatedBy'] = lastUpdatedBy!.toJson();
    }
    return data;
  }
}

class User {
  String? id;
  String? firstName;
  String? lastName;
  String? mobile;
  String? password;
  dynamic profileImage;
  dynamic governmentIdImage;
  String? platform;
  String? role;
  String? customerType;
  String? availability;
  String? farmerApprovalStatus;
  int? dailyDeliveryCapacity;
  String? language;
  dynamic referredBy;
  int? referralEarnings;
  String? status;
  List<dynamic>? heardFrom;
  int? profileRating;
  List<String>? addresses;
  List<dynamic>? bankAccounts;
  List<dynamic>? vehicles;
  String? createdAt;
  String? updatedAt;
  int? v;
  bool? isVerified;

  User({
    this.id,
    this.firstName,
    this.lastName,
    this.mobile,
    this.password,
    this.profileImage,
    this.governmentIdImage,
    this.platform,
    this.role,
    this.customerType,
    this.availability,
    this.farmerApprovalStatus,
    this.dailyDeliveryCapacity,
    this.language,
    this.referredBy,
    this.referralEarnings,
    this.status,
    this.heardFrom,
    this.profileRating,
    this.addresses,
    this.bankAccounts,
    this.vehicles,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.isVerified,
  });

  User.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    mobile = json['mobile'];
    password = json['password'];
    profileImage = json['profileImage'];
    governmentIdImage = json['governmentIdImage'];
    platform = json['platform'];
    role = json['role'];
    customerType = json['customerType'];
    availability = json['availability'];
    farmerApprovalStatus = json['farmerApprovalStatus'];
    dailyDeliveryCapacity = json['dailyDeliveryCapacity'];
    language = json['language'];
    referredBy = json['referredBy'];
    referralEarnings = json['referralEarnings'];
    status = json['status'];
    if (json['heardFrom'] != null) {
      heardFrom = [];
      // json['heardFrom'].forEach((v) {
      //   heardFrom!.add(dynamic.fromJson(v));
      // });
    }
    profileRating = json['profileRating'];
    addresses = json['addresses'] != null ? List<String>.from(json['addresses']) : null;
    if (json['bankAccounts'] != null) {
      bankAccounts = [];
      // json['bankAccounts'].forEach((v) {
      //   bankAccounts!.add(dynamic.fromJson(v));
      // });
    }
    if (json['vehicles'] != null) {
      vehicles = [];
      // json['vehicles'].forEach((v) {
      //   vehicles!.add(dynamic.fromJson(v));
      // });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    v = json['__v'];
    isVerified = json['isVerified'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['mobile'] = mobile;
    data['password'] = password;
    data['profileImage'] = profileImage;
    data['governmentIdImage'] = governmentIdImage;
    data['platform'] = platform;
    data['role'] = role;
    data['customerType'] = customerType;
    data['availability'] = availability;
    data['farmerApprovalStatus'] = farmerApprovalStatus;
    data['dailyDeliveryCapacity'] = dailyDeliveryCapacity;
    data['language'] = language;
    data['referredBy'] = referredBy;
    data['referralEarnings'] = referralEarnings;
    data['status'] = status;
    if (heardFrom != null) {
      data['heardFrom'] = heardFrom;
    }
    data['profileRating'] = profileRating;
    data['addresses'] = addresses;
    if (bankAccounts != null) {
      data['bankAccounts'] = bankAccounts;
    }
    if (vehicles != null) {
      data['vehicles'] = vehicles;
    }
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = v;
    data['isVerified'] = isVerified;
    return data;
  }
}

class Products {
  String? id;
  Product? product;
  int? quantity;
  double? price;

  Products({this.id, this.product, this.quantity, this.price});

  Products.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    product =
        json['product'] != null ? Product.fromJson(json['product']) : null;
    quantity = json['quantity'];
    price = json['price']?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    if (product != null) {
      data['product'] = product!.toJson();
    }
    data['quantity'] = quantity;
    data['price'] = price;
    return data;
  }
}

class Product {
  String? id;
  CarbonFootprint? carbonFootprint;
  NutritionInfo? nutritionInfo;
  dynamic barcodeMetadata;
  String? name;
  int? totalStockKg;
  int? reservedKg;
  int? soldKg;
  int? seasonalCapacity;
  List<String>? productSkus;
  int? pricePerKg;
  List<String>? images;
  String? barcodeValue;
  String? barcodeImage;
  String? description;
  String? productStatus;
  String? category;
  String? userId;
  String? sourceLocation;
  double? averageRating;
  int? ratingCount;
  List<dynamic>? ratings;
  bool? notify;
  bool? isMostSelling;
  String? expiryDate;
  int? v;
  double? averageCo2Rating;
  int? co2RatingCount;
  String? flashSaleEndTime;
  int? retailMarkupPercent;

  Product({
    this.id,
    this.carbonFootprint,
    this.nutritionInfo,
    this.barcodeMetadata,
    this.name,
    this.totalStockKg,
    this.reservedKg,
    this.soldKg,
    this.seasonalCapacity,
    this.productSkus,
    this.pricePerKg,
    this.images,
    this.barcodeValue,
    this.barcodeImage,
    this.description,
    this.productStatus,
    this.category,
    this.userId,
    this.sourceLocation,
    this.averageRating,
    this.ratingCount,
    this.ratings,
    this.notify,
    this.isMostSelling,
    this.expiryDate,
    this.v,
    this.averageCo2Rating,
    this.co2RatingCount,
    this.flashSaleEndTime,
    this.retailMarkupPercent,
  });

  Product.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    carbonFootprint = json['carbon_footprint'] != null
        ? CarbonFootprint.fromJson(json['carbon_footprint'])
        : null;
    nutritionInfo = json['nutrition_info'] != null
        ? NutritionInfo.fromJson(json['nutrition_info'])
        : null;
    barcodeMetadata = json['barcode_metadata'];
    name = json['name'];
    totalStockKg = json['total_stock_kg'];
    reservedKg = json['reserved_kg'];
    soldKg = json['sold_kg'];
    seasonalCapacity = json['seasonal_capacity'];
    productSkus = json['productSKUs'] != null
        ? List<String>.from(json['productSKUs'])
        : null;
    pricePerKg = json['price_per_kg'];
    images = json['images'] != null ? List<String>.from(json['images']) : null;
    barcodeValue = json['barcode_value'];
    barcodeImage = json['barcode_image'];
    description = json['description'];
    productStatus = json['status'];
    category = json['category'];
    userId = json['userId'];
    sourceLocation = json['source_location'];
    averageRating = json['average_rating']?.toDouble();
    ratingCount = json['rating_count'];
    if (json['ratings'] != null) {
      ratings = [];
      // json['ratings'].forEach((v) {
      //   ratings!.add(dynamic.fromJson(v));
      // });
    }
    notify = json['notify'];
    isMostSelling = json['isMostSelling'];
    expiryDate = json['expiryDate'];
    v = json['__v'];
    averageCo2Rating = json['average_co2_rating']?.toDouble();
    co2RatingCount = json['co2_rating_count'];
    flashSaleEndTime = json['flashSaleEndTime'];
    retailMarkupPercent = json['retailMarkupPercent'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    if (carbonFootprint != null) {
      data['carbon_footprint'] = carbonFootprint!.toJson();
    }
    if (nutritionInfo != null) {
      data['nutrition_info'] = nutritionInfo!.toJson();
    }
    data['barcode_metadata'] = barcodeMetadata;
    data['name'] = name;
    data['total_stock_kg'] = totalStockKg;
    data['reserved_kg'] = reservedKg;
    data['sold_kg'] = soldKg;
    data['seasonal_capacity'] = seasonalCapacity;
    data['productSKUs'] = productSkus;
    data['price_per_kg'] = pricePerKg;
    data['images'] = images;
    data['barcode_value'] = barcodeValue;
    data['barcode_image'] = barcodeImage;
    data['description'] = description;
    data['status'] = productStatus;
    data['category'] = category;
    data['userId'] = userId;
    data['source_location'] = sourceLocation;
    data['average_rating'] = averageRating;
    data['rating_count'] = ratingCount;
    if (ratings != null) {
      data['ratings'] = ratings;
    }
    data['notify'] = notify;
    data['isMostSelling'] = isMostSelling;
    data['expiryDate'] = expiryDate;
    data['__v'] = v;
    data['average_co2_rating'] = averageCo2Rating;
    data['co2_rating_count'] = co2RatingCount;
    data['flashSaleEndTime'] = flashSaleEndTime;
    data['retailMarkupPercent'] = retailMarkupPercent;
    return data;
  }
}

class CarbonFootprint {
  int? rating;
  String? tag;

  CarbonFootprint({this.rating, this.tag});

  CarbonFootprint.fromJson(Map<String, dynamic> json) {
    rating = json['rating'];
    tag = json['tag'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['rating'] = rating;
    data['tag'] = tag;
    return data;
  }
}

class NutritionInfo {
  int? energyKj;
  double? proteinG;
  double? carbohydrateG;
  double? sugarsG;
  double? dietaryFiberG;
  int? sodiumMg;
  int? servingSizeG;

  NutritionInfo({
    this.energyKj,
    this.proteinG,
    this.carbohydrateG,
    this.sugarsG,
    this.dietaryFiberG,
    this.sodiumMg,
    this.servingSizeG,
  });

  NutritionInfo.fromJson(Map<String, dynamic> json) {
    energyKj = json['energy_kj'];
    proteinG = json['protein_g']?.toDouble();
    carbohydrateG = json['carbohydrate_g']?.toDouble();
    sugarsG = json['sugars_g']?.toDouble();
    dietaryFiberG = json['dietary_fiber_g']?.toDouble();
    sodiumMg = json['sodium_mg'];
    servingSizeG = json['serving_size_g'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['energy_kj'] = energyKj;
    data['protein_g'] = proteinG;
    data['carbohydrate_g'] = carbohydrateG;
    data['sugars_g'] = sugarsG;
    data['dietary_fiber_g'] = dietaryFiberG;
    data['sodium_mg'] = sodiumMg;
    data['serving_size_g'] = servingSizeG;
    return data;
  }
}

class CurrentLocation {
  dynamic latitude;
  dynamic longitude;

  CurrentLocation({this.latitude, this.longitude});

  CurrentLocation.fromJson(Map<String, dynamic> json) {
    latitude = json['latitude'];
    longitude = json['longitude'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    return data;
  }
}

class LastUpdatedBy {
  dynamic userId;
  dynamic role;
  dynamic timestamp;

  LastUpdatedBy({this.userId, this.role, this.timestamp});

  LastUpdatedBy.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    role = json['role'];
    timestamp = json['timestamp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['role'] = role;
    data['timestamp'] = timestamp;
    return data;
  }
}
