class DeliveryHistoryModel {
  final String id;
  final String status;
  final String statusColor;
  final double totalAmount;
  final String date;
  final String time;

  DeliveryHistoryModel({
    required this.id,
    required this.status,
    required this.statusColor,
    required this.totalAmount,
    required this.date,
    required this.time,
  });

  factory DeliveryHistoryModel.fromJson(Map<String, dynamic> json) {
    return DeliveryHistoryModel(
      id: json["id"] ?? "",
      status: json["status"] ?? "",
      statusColor: json["statusColor"] ?? "",
      totalAmount: (json["totalAmount"] ?? 0).toDouble(),
      date: json["date"] ?? "",
      time: json["time"] ?? "",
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
    };
  }
}

class GetDeliveryHistoryModel {
  final List<DeliveryHistoryModel> deliveryHistory;

  GetDeliveryHistoryModel({
    required this.deliveryHistory,
  });

  factory GetDeliveryHistoryModel.fromJson(Map<String, dynamic> json) {
    return GetDeliveryHistoryModel(
      deliveryHistory: (json["deliveryHistory"] as List<dynamic>? ?? [])
          .map((e) => DeliveryHistoryModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "deliveryHistory": deliveryHistory.map((e) => e.toJson()).toList(),
    };
  }
}
