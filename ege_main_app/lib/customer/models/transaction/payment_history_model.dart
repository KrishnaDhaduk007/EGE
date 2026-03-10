class PaymentHistoryModel {
  bool? success;
  List<PaymentData>? data;
  List<String>? availableStatuses;
  int? totalSuccessCount;
  double? totalSuccessAmount;
  Pagination? pagination;

  PaymentHistoryModel({this.success, this.data, this.availableStatuses, this.totalSuccessCount, this.totalSuccessAmount, this.pagination});

  PaymentHistoryModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <PaymentData>[];
      json['data'].forEach((v) {
        data!.add(PaymentData.fromJson(v));
      });
    }
    availableStatuses = json['availableStatuses']?.cast<String>();
    totalSuccessCount = json['totalSuccessCount'];
    totalSuccessAmount = json['totalSuccessAmount']?.toDouble();
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['availableStatuses'] = availableStatuses;
    data['totalSuccessCount'] = totalSuccessCount;
    data['totalSuccessAmount'] = totalSuccessAmount;
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    return data;
  }
}

class PaymentData {
  String? sId;
  OrderId? orderId;
  String? userId;
  dynamic amount;
  String? currency;
  String? paymentMethod;
  String? paymentStatus;
  String? razorpayOrderId;
  String? razorpayPaymentId;
  String? razorpaySignature;
  String? transactionId;
  dynamic paymentGatewayResponse;
  dynamic failureReason;
  dynamic refundId;
  dynamic refundAmount;
  String? refundStatus;
  String? createdAt;
  String? updatedAt;

  PaymentData({
    this.sId,
    this.orderId,
    this.userId,
    this.amount,
    this.currency,
    this.paymentMethod,
    this.paymentStatus,
    this.razorpayOrderId,
    this.razorpayPaymentId,
    this.razorpaySignature,
    this.transactionId,
    this.paymentGatewayResponse,
    this.failureReason,
    this.refundId,
    this.refundAmount,
    this.refundStatus,
    this.createdAt,
    this.updatedAt,
  });

  PaymentData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    orderId = json['orderId'] != null ? OrderId.fromJson(json['orderId']) : null;
    userId = json['userId'];
    amount = json['amount'];
    currency = json['currency'];
    paymentMethod = json['paymentMethod'];
    paymentStatus = json['paymentStatus'];
    razorpayOrderId = json['razorpayOrderId'];
    razorpayPaymentId = json['razorpayPaymentId'];
    razorpaySignature = json['razorpaySignature'];
    transactionId = json['transactionId'];
    paymentGatewayResponse = json['paymentGatewayResponse'];
    failureReason = json['failureReason'];
    refundId = json['refundId'];
    refundAmount = json['refundAmount'];
    refundStatus = json['refundStatus'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    if (orderId != null) {
      data['orderId'] = orderId!.toJson();
    }
    data['userId'] = userId;
    data['amount'] = amount;
    data['currency'] = currency;
    data['paymentMethod'] = paymentMethod;
    data['paymentStatus'] = paymentStatus;
    data['razorpayOrderId'] = razorpayOrderId;
    data['razorpayPaymentId'] = razorpayPaymentId;
    data['razorpaySignature'] = razorpaySignature;
    data['transactionId'] = transactionId;
    data['paymentGatewayResponse'] = paymentGatewayResponse;
    data['failureReason'] = failureReason;
    data['refundId'] = refundId;
    data['refundAmount'] = refundAmount;
    data['refundStatus'] = refundStatus;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class OrderId {
  String? sId;
  String? user;
  dynamic farmer;
  String? farmerStatus;
  List<Products>? products;
  dynamic totalAmount;
  dynamic coupon;
  dynamic couponCode;
  dynamic discountAmount;
  String? status;
  String? trackingStatus;
  String? paymentStatus;
  String? paymentType;
  String? stripePaymentIntentId;
  String? razorpayOrderId;
  dynamic razorpayPaymentId;
  String? deliveryPartner;
  String? deliveryAddressId;
  CurrentLocation? currentLocation;
  String? deliveryAddress;
  String? pincode;
  dynamic cancellationReason;
  dynamic estimatedDeliveryTime;
  dynamic deliveryNotes;
  dynamic customerContactNumber;
  dynamic alternateContactNumber;
  dynamic deliveryInstructions;
  dynamic specialRequirements;
  dynamic preferredDeliveryTime;
  dynamic rescheduledDeliveryTime;
  dynamic customerNotes;
  LastUpdatedBy? lastUpdatedBy;
  dynamic deliveryDistance;
  dynamic co2SavedGrams;
  dynamic co2CalculatedAt;
  String? orderType;
  String? deliverySpeed;
  dynamic subscriptionId;
  List<dynamic>? updateHistory;
  String? createdAt;
  String? updatedAt;

  OrderId({
    this.sId,
    this.user,
    this.farmer,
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
    this.currentLocation,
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
    this.lastUpdatedBy,
    this.deliveryDistance,
    this.co2SavedGrams,
    this.co2CalculatedAt,
    this.orderType,
    this.deliverySpeed,
    this.subscriptionId,
    this.updateHistory,
    this.createdAt,
    this.updatedAt,
  });

  OrderId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    user = json['user'];
    farmer = json['farmer'];
    farmerStatus = json['farmerStatus'];
    if (json['products'] != null) {
      products = <Products>[];
      json['products'].forEach((v) {
        products!.add(Products.fromJson(v));
      });
    }
    totalAmount = json['totalAmount'];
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
    deliveryAddressId = json['deliveryAddressId'];
    currentLocation = json['currentLocation'] != null
        ? CurrentLocation.fromJson(json['currentLocation'])
        : null;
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
    lastUpdatedBy = json['lastUpdatedBy'] != null
        ? LastUpdatedBy.fromJson(json['lastUpdatedBy'])
        : null;
    deliveryDistance = json['deliveryDistance'];
    co2SavedGrams = json['co2SavedGrams'];
    co2CalculatedAt = json['co2CalculatedAt'];
    orderType = json['orderType'];
    deliverySpeed = json['deliverySpeed'];
    subscriptionId = json['subscriptionId'];
    if (json['updateHistory'] != null) {
      updateHistory = <dynamic>[];
      json['updateHistory'].forEach((v) {
        updateHistory!.add(v);
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['user'] = user;
    data['farmer'] = farmer;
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
    if (currentLocation != null) {
      data['currentLocation'] = currentLocation!.toJson();
    }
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
    if (lastUpdatedBy != null) {
      data['lastUpdatedBy'] = lastUpdatedBy!.toJson();
    }
    data['deliveryDistance'] = deliveryDistance;
    data['co2SavedGrams'] = co2SavedGrams;
    data['co2CalculatedAt'] = co2CalculatedAt;
    data['orderType'] = orderType;
    data['deliverySpeed'] = deliverySpeed;
    data['subscriptionId'] = subscriptionId;
    if (updateHistory != null) {
      data['updateHistory'] = updateHistory!.map((v) => v.toJson()).toList();
    }
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class Products {
  Product? product;
  dynamic quantity;
  dynamic price;
  String? sId;

  Products({this.product, this.quantity, this.price, this.sId});

  Products.fromJson(Map<String, dynamic> json) {
    product = json['product'] != null ? Product.fromJson(json['product']) : null;
    quantity = json['quantity'];
    price = json['price'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (product != null) {
      data['product'] = product!.toJson();
    }
    data['quantity'] = quantity;
    data['price'] = price;
    data['_id'] = sId;
    return data;
  }
}

class Product {
  String? sId;
  String? name;
  dynamic pricePerKg;
  List<String>? images;

  Product({this.sId, this.name, this.pricePerKg, this.images});

  Product.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    pricePerKg = json['price_per_kg'];
    images = json['images'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['price_per_kg'] = pricePerKg;
    data['images'] = images;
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

class Pagination {
  dynamic currentPage;
  dynamic totalPages;
  dynamic totalCount;
  dynamic limit;
  bool? hasNextPage;
  bool? hasPrevPage;

  Pagination({
    this.currentPage,
    this.totalPages,
    this.totalCount,
    this.limit,
    this.hasNextPage,
    this.hasPrevPage,
  });

  Pagination.fromJson(Map<String, dynamic> json) {
    currentPage = json['currentPage'];
    totalPages = json['totalPages'];
    totalCount = json['totalCount'];
    limit = json['limit'];
    hasNextPage = json['hasNextPage'];
    hasPrevPage = json['hasPrevPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['currentPage'] = currentPage;
    data['totalPages'] = totalPages;
    data['totalCount'] = totalCount;
    data['limit'] = limit;
    data['hasNextPage'] = hasNextPage;
    data['hasPrevPage'] = hasPrevPage;
    return data;
  }
}
