/// Added 05/09
class GetEarningsModelOld {
  final dynamic totalEarnings;
  final dynamic bonus;
  final dynamic deliveryCount;
  final dynamic breakoutDelivery;
  final dynamic percentageChange;

  GetEarningsModelOld({
    this.totalEarnings,
    this.bonus,
    this.deliveryCount,
    this.breakoutDelivery,
    this.percentageChange,
  });

  factory GetEarningsModelOld.fromJson(Map<String, dynamic> json) {
    return GetEarningsModelOld(
      totalEarnings: json['totalEarnings'] as int?,
      bonus: json['bonus'] as int?,
      deliveryCount: json['deliveryCount'] as int?,
      breakoutDelivery: json['breakoutDelivery'] as int?,
      percentageChange: json['percentageChange'] as int?,
    );
  }
}

/// Added 16/09
class GetEarningsModel {
  final dynamic totalEarnings;
  final dynamic earningsChange;
  final dynamic bonus;
  final dynamic bonusChange;
  final dynamic deliveryCount;
  final dynamic deliveriesChange;
  final List<ChartDataPoint>? earningsChart;
  final List<ChartDataPoint>? bonusChart;
  final List<ChartDataPoint>? deliveryChart;

  GetEarningsModel({
    this.totalEarnings,
    this.earningsChange,
    this.bonus,
    this.bonusChange,
    this.deliveryCount,
    this.deliveriesChange,
    this.earningsChart,
    this.bonusChart,
    this.deliveryChart,
  });

  factory GetEarningsModel.fromJson(Map<String, dynamic> json) {
    return GetEarningsModel(
      totalEarnings: json['totalEarnings'] as dynamic,
      earningsChange: json['earningsChange'] as dynamic,
      bonus: json['bonus'] as dynamic,
      bonusChange: json['bonusChange'] as dynamic,
      deliveryCount: json['deliveryCount'] as dynamic,
      deliveriesChange: json['deliveriesChange'] as dynamic,
      earningsChart: json['earningsChart'] != null 
          ? (json['earningsChart'] as List).map((e) => ChartDataPoint.fromJson(e)).toList()
          : null,
      bonusChart: json['bonusChart'] != null 
          ? (json['bonusChart'] as List).map((e) => ChartDataPoint.fromJson(e)).toList()
          : null,
      deliveryChart: json['deliveryChart'] != null 
          ? (json['deliveryChart'] as List).map((e) => ChartDataPoint.fromJson(e)).toList()
          : null,
    );
  }
}

class ChartDataPoint {
  final double x;
  final double y;

  ChartDataPoint({
    required this.x,
    required this.y,
  });

  factory ChartDataPoint.fromJson(Map<String, dynamic> json) {
    return ChartDataPoint(
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
    );
  }
}
