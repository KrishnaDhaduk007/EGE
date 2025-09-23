class CartResponseModel {
  final String message;
  final CartItemData data;

  CartResponseModel({
    required this.message,
    required this.data,
  });

  factory CartResponseModel.fromJson(Map<String, dynamic> json) {
    return CartResponseModel(
      message: json['message'] ?? '',
      data: CartItemData.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'data': data.toJson(),
    };
  }
}

class CartItemData {
  final String id;
  final String user;
  final String product;
  final int quantity;
  final String createdAt;
  final String updatedAt;
  final int v;

  CartItemData({
    required this.id,
    required this.user,
    required this.product,
    required this.quantity,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory CartItemData.fromJson(Map<String, dynamic> json) {
    return CartItemData(
      id: json['_id'] ?? '',
      user: json['user'] ?? '',
      product: json['product'] ?? '',
      quantity: json['quantity'] ?? 0,
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
      v: json['__v'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': user,
      'product': product,
      'quantity': quantity,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }
}
