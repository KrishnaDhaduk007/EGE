/// Added 16/09
class GetDeliveryStatisticsModel {
  final dynamic netIncome;
  final dynamic totalDeliveries;
  final dynamic pendingDeliveries;
  final dynamic completedDeliveries;
  final dynamic dailyDeliveryCapacity;

  GetDeliveryStatisticsModel({
    required this.netIncome,
    required this.totalDeliveries,
    required this.pendingDeliveries,
    required this.completedDeliveries,
    required this.dailyDeliveryCapacity,
  });

  factory GetDeliveryStatisticsModel.fromJson(Map<String, dynamic> json) {
    return GetDeliveryStatisticsModel(
      netIncome: json['netIncome'] ?? 0,
      totalDeliveries: json['totalDeliveries'] ?? 0,
      pendingDeliveries: json['pendingDeliveries'] ?? 0,
      completedDeliveries: json['completedDeliveries'] ?? 0,
      dailyDeliveryCapacity: json['dailyDeliveryCapacity'] ?? 0,
    );
  }
}
