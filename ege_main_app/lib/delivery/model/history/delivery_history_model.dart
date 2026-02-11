class GetDeliveryHistoryModel {
  final List<DeliveryHistoryModel> deliveryHistory;

  GetDeliveryHistoryModel({
    required this.deliveryHistory,
  });

  factory GetDeliveryHistoryModel.fromJson(Map<String, dynamic> json) {
    return GetDeliveryHistoryModel(
      deliveryHistory: (json["deliveryHistory"] as List<dynamic>? ?? []).map((e) => DeliveryHistoryModel.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "deliveryHistory": deliveryHistory.map((e) => e.toJson()).toList(),
    };
  }
}

class DeliveryHistoryModel {
  final String id;
  final String status;
  final String statusColor;
  final double totalAmount;
  final String date;
  final String time;
  final List<DeliveryHistoryProductModel> products;
  final double orderTotalAmount;

  DeliveryHistoryModel({
    required this.id,
    required this.status,
    required this.statusColor,
    required this.totalAmount,
    required this.date,
    required this.time,
    required this.products,
    required this.orderTotalAmount,
  });

  factory DeliveryHistoryModel.fromJson(Map<String, dynamic> json) {
    return DeliveryHistoryModel(
      id: json["id"] ?? "",
      status: json["status"] ?? "",
      statusColor: json["statusColor"] ?? "",
      totalAmount: (json["totalAmount"] ?? 0).toDouble(),
      date: json["date"] ?? "",
      time: json["time"] ?? "",
      products: (json["products"] as List<dynamic>? ?? [])
          .map((e) => DeliveryHistoryProductModel.fromJson(e))
          .toList(),
      orderTotalAmount: (json["orderTotalAmount"] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "status": status,
      "statusColor": statusColor,
      "totalAmount": totalAmount,
      "date": date,
      "time": time,
      "products": products.map((e) => e.toJson()).toList(),
      "orderTotalAmount": orderTotalAmount,
    };
  }
}

class DeliveryHistoryProductModel {
  final String name;
  final String image;
  final int qty;
  final double price;
  final String status;
  final double totalAmount;

  DeliveryHistoryProductModel({
    required this.name,
    required this.image,
    required this.qty,
    required this.price,
    required this.status,
    required this.totalAmount,
  });

  factory DeliveryHistoryProductModel.fromJson(Map<String, dynamic> json) {
    return DeliveryHistoryProductModel(
      name: json["name"] ?? "",
      image: json["image"] ?? "",
      qty: json["qty"] ?? 0,
      price: (json["price"] ?? 0).toDouble(),
      status: json["status"] ?? "",
      totalAmount: (json["totalAmount"] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "image": image,
      "qty": qty,
      "price": price,
      "status": status,
      "totalAmount": totalAmount,
    };
  }
}