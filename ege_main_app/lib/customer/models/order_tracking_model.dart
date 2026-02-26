class OrderTrackingModel {
  bool success;
  OrderData order;
  List<ProductData> products;
  CustomerData customer;
  DeliveryPartnerData? deliveryPartner;
  dynamic farmer;
  DeliveryAddressData deliveryAddress;
  List<TimelineData> timeline;

  OrderTrackingModel({
    required this.success,
    required this.order,
    required this.products,
    required this.customer,
    this.deliveryPartner,
    this.farmer,
    required this.deliveryAddress,
    required this.timeline,
  });

  factory OrderTrackingModel.fromJson(Map<String, dynamic> json) {
    return OrderTrackingModel(
      success: json['success'] ?? false,
      order: OrderData.fromJson(json['order'] ?? {}),
      products: (json['products'] as List?)
          ?.map((product) => ProductData.fromJson(product))
          .toList() ?? [],
      customer: CustomerData.fromJson(json['customer'] ?? {}),
      deliveryPartner: json['deliveryPartner'] != null 
          ? DeliveryPartnerData.fromJson(json['deliveryPartner']) 
          : null,
      farmer: json['farmer'],
      deliveryAddress: DeliveryAddressData.fromJson(json['deliveryAddress'] ?? {}),
      timeline: (json['timeline'] as List?)
          ?.map((timeline) => TimelineData.fromJson(timeline))
          .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'order': order.toJson(),
      'products': products.map((product) => product.toJson()).toList(),
      'customer': customer.toJson(),
      'deliveryPartner': deliveryPartner?.toJson(),
      'farmer': farmer,
      'deliveryAddress': deliveryAddress.toJson(),
      'timeline': timeline.map((timeline) => timeline.toJson()).toList(),
    };
  }
}

class OrderData {
  String id;
  String orderNumber;
  String status;
  String trackingStatus;
  String paymentStatus;
  String paymentType;
  double totalAmount;
  dynamic estimatedDeliveryTime;
  dynamic deliveryNotes;
  String deliveryAddress;
  CurrentLocationData currentLocation;
  String createdAt;
  String updatedAt;

  OrderData({
    required this.id,
    required this.orderNumber,
    required this.status,
    required this.trackingStatus,
    required this.paymentStatus,
    required this.paymentType,
    required this.totalAmount,
    this.estimatedDeliveryTime,
    this.deliveryNotes,
    required this.deliveryAddress,
    required this.currentLocation,
    required this.createdAt,
    required this.updatedAt,
  });

  factory OrderData.fromJson(Map<String, dynamic> json) {
    return OrderData(
      id: json['id'] ?? '',
      orderNumber: json['orderNumber'] ?? '',
      status: json['status'] ?? '',
      trackingStatus: json['trackingStatus'] ?? '',
      paymentStatus: json['paymentStatus'] ?? '',
      paymentType: json['paymentType'] ?? '',
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      estimatedDeliveryTime: json['estimatedDeliveryTime'],
      deliveryNotes: json['deliveryNotes'],
      deliveryAddress: json['deliveryAddress'] ?? '',
      currentLocation: CurrentLocationData.fromJson(json['currentLocation'] ?? {}),
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderNumber': orderNumber,
      'status': status,
      'trackingStatus': trackingStatus,
      'paymentStatus': paymentStatus,
      'paymentType': paymentType,
      'totalAmount': totalAmount,
      'estimatedDeliveryTime': estimatedDeliveryTime,
      'deliveryNotes': deliveryNotes,
      'deliveryAddress': deliveryAddress,
      'currentLocation': currentLocation.toJson(),
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class CurrentLocationData {
  double? latitude;
  double? longitude;

  CurrentLocationData({
    this.latitude,
    this.longitude,
  });

  factory CurrentLocationData.fromJson(Map<String, dynamic> json) {
    return CurrentLocationData(
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}

class ProductData {
  ProductInfo product;
  int quantity;
  double price;
  String id;

  ProductData({
    required this.product,
    required this.quantity,
    required this.price,
    required this.id,
  });

  factory ProductData.fromJson(Map<String, dynamic> json) {
    return ProductData(
      product: ProductInfo.fromJson(json['product'] ?? {}),
      quantity: json['quantity'] ?? 0,
      price: (json['price'] ?? 0).toDouble(),
      id: json['_id'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'quantity': quantity,
      'price': price,
      '_id': id,
    };
  }
}

class ProductInfo {
  String id;
  String name;
  List<String> images;

  ProductInfo({
    required this.id,
    required this.name,
    required this.images,
  });

  factory ProductInfo.fromJson(Map<String, dynamic> json) {
    return ProductInfo(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      images: (json['images'] as List?)?.map((image) => image.toString()).toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'images': images,
    };
  }
}

class CustomerData {
  String id;
  String firstName;
  String lastName;
  String mobile;

  CustomerData({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.mobile,
  });

  factory CustomerData.fromJson(Map<String, dynamic> json) {
    return CustomerData(
      id: json['_id'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      mobile: json['mobile'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'firstName': firstName,
      'lastName': lastName,
      'mobile': mobile,
    };
  }
}

class DeliveryPartnerData {
  String id;
  String firstName;
  String lastName;
  String mobile;

  DeliveryPartnerData({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.mobile,
  });

  factory DeliveryPartnerData.fromJson(Map<String, dynamic> json) {
    return DeliveryPartnerData(
      id: json['_id'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      mobile: json['mobile'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'firstName': firstName,
      'lastName': lastName,
      'mobile': mobile,
    };
  }
}

class DeliveryAddressData {
  String id;
  String userId;
  String type;
  String label;
  String address;
  String city;
  String province;
  String postalCode;
  String country;
  String phone;
  double latitude;
  double longitude;
  String createdAt;
  String updatedAt;
  int v;

  DeliveryAddressData({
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

  factory DeliveryAddressData.fromJson(Map<String, dynamic> json) {
    return DeliveryAddressData(
      id: json['_id'] ?? '',
      userId: json['userId'] ?? '',
      type: json['type'] ?? '',
      label: json['label'] ?? '',
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      province: json['province'] ?? '',
      postalCode: json['postalCode'] ?? '',
      country: json['country'] ?? '',
      phone: json['phone'] ?? '',
      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
      v: json['__v'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'userId': userId,
      'type': type,
      'label': label,
      'address': address,
      'city': city,
      'province': province,
      'postalCode': postalCode,
      'country': country,
      'phone': phone,
      'latitude': latitude,
      'longitude': longitude,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }
}

class TimelineData {
  String status;
  String label;
  String? timestamp;
  String? timestampIST;
  bool completed;

  TimelineData({
    required this.status,
    required this.label,
    this.timestamp,
    this.timestampIST,
    required this.completed,
  });

  factory TimelineData.fromJson(Map<String, dynamic> json) {
    return TimelineData(
      status: json['status'] ?? '',
      label: json['label'] ?? '',
      timestamp: json['timestamp'],
      timestampIST: json['timestampIST'],
      completed: json['completed'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'label': label,
      'timestamp': timestamp,
      'timestampIST': timestampIST,
      'completed': completed,
    };
  }
}
