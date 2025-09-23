
class DeliveryOrderModel {
  final String id;
  final String status;
  final String trackingStatus;
  final double totalAmount;
  final String? deliveryAddress;
  final List<OrderProduct> products;

  DeliveryOrderModel({
    required this.id,
    required this.status,
    required this.trackingStatus,
    required this.totalAmount,
    this.deliveryAddress,
    required this.products,
  });

  factory DeliveryOrderModel.fromJson(Map<String, dynamic> json) {
    return DeliveryOrderModel(
      id: json["_id"] ?? "",
      status: json["status"] ?? "",
      trackingStatus: json["trackingStatus"] ?? "",
      totalAmount: (json["totalAmount"] ?? 0).toDouble(),
      deliveryAddress: json["deliveryAddress"],
      products: (json["products"] as List<dynamic>? ?? [])
          .map((e) => OrderProduct.fromJson(e))
          .toList(),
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

  ProductModel({
    required this.id,
    required this.name,
    required this.images,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["_id"] ?? "",
      name: json["name"] ?? "",
      images: (json["images"] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
    );
  }
}
