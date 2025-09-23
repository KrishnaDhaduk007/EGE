class GetOrdersModel {
  final List<Order> orders;

  GetOrdersModel({required this.orders});

  factory GetOrdersModel.fromJson(Map<String, dynamic> json) {
    return GetOrdersModel(
      orders: (json['orders'] as List)
          .map((e) => Order.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orders': orders.map((e) => e.toJson()).toList(),
    };
  }
}

class Order {
  final String id;
  final String user;
  final CurrentLocation currentLocation;
  final List<ProductItem> products;
  final double totalAmount;
  late final String status;
  final String trackingStatus;
  final String paymentStatus;
  final String paymentType;
  final String? stripePaymentIntentId;
  final String? deliveryPartner;
  final String deliveryAddress;
  final String pincode;
  final String? cancellationReason;
  final String? estimatedDeliveryTime;
  final String? deliveryNotes;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  Order({
    required this.id,
    required this.user,
    required this.currentLocation,
    required this.products,
    required this.totalAmount,
    required this.status,
    required this.trackingStatus,
    required this.paymentStatus,
    required this.paymentType,
    this.stripePaymentIntentId,
    this.deliveryPartner,
    required this.deliveryAddress,
    required this.pincode,
    this.cancellationReason,
    this.estimatedDeliveryTime,
    this.deliveryNotes,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['_id'],
      user: json['user'],
      currentLocation: CurrentLocation.fromJson(json['currentLocation']),
      products: (json['products'] as List)
          .map((e) => ProductItem.fromJson(e))
          .toList(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      status: json['status'],
      trackingStatus: json['trackingStatus'],
      paymentStatus: json['paymentStatus'],
      paymentType: json['paymentType'],
      stripePaymentIntentId: json['stripePaymentIntentId'],
      deliveryPartner: json['deliveryPartner'],
      deliveryAddress: json['deliveryAddress'],
      pincode: json['pincode'],
      cancellationReason: json['cancellationReason'],
      estimatedDeliveryTime: json['estimatedDeliveryTime'],
      deliveryNotes: json['deliveryNotes'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': user,
      'currentLocation': currentLocation.toJson(),
      'products': products.map((e) => e.toJson()).toList(),
      'totalAmount': totalAmount,
      'status': status,
      'trackingStatus': trackingStatus,
      'paymentStatus': paymentStatus,
      'paymentType': paymentType,
      'stripePaymentIntentId': stripePaymentIntentId,
      'deliveryPartner': deliveryPartner,
      'deliveryAddress': deliveryAddress,
      'pincode': pincode,
      'cancellationReason': cancellationReason,
      'estimatedDeliveryTime': estimatedDeliveryTime,
      'deliveryNotes': deliveryNotes,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      '__v': v,
    };
  }
}

class CurrentLocation {
  final double latitude;
  final double longitude;

  CurrentLocation({required this.latitude, required this.longitude});

  factory CurrentLocation.fromJson(Map<String, dynamic> json) {
    return CurrentLocation(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}

class ProductItem {
  final String? product;
  final int quantity;
  final double price;
  final String id;

  ProductItem({
    this.product,
    required this.quantity,
    required this.price,
    required this.id,
  });

  factory ProductItem.fromJson(Map<String, dynamic> json) {
    return ProductItem(
      product: json['product'],
      quantity: json['quantity'],
      price: (json['price'] as num).toDouble(),
      id: json['_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': product,
      'quantity': quantity,
      'price': price,
      '_id': id,
    };
  }
}
