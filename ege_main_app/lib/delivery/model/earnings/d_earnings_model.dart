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

  GetEarningsModel({
    this.totalEarnings,
    this.earningsChange,
    this.bonus,
    this.bonusChange,
    this.deliveryCount,
    this.deliveriesChange,
  });

  factory GetEarningsModel.fromJson(Map<String, dynamic> json) {
    return GetEarningsModel(
      totalEarnings: json['totalEarnings'] as dynamic,
      earningsChange: json['earningsChange'] as dynamic,
      bonus: json['bonus'] as dynamic,
      bonusChange: json['bonusChange'] as dynamic,
      deliveryCount: json['deliveryCount'] as dynamic,
      deliveriesChange: json['deliveriesChange'] as dynamic,
    );
  }
}
