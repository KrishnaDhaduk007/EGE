class CO2SummaryModel {
  final String message;
  final Summary summary;
  final EnvironmentalImpact environmentalImpact;
  final List<MonthlyBreakdown> monthlyBreakdown;
  final List<dynamic> recentOrders;

  CO2SummaryModel({
    required this.message,
    required this.summary,
    required this.environmentalImpact,
    required this.monthlyBreakdown,
    required this.recentOrders,
  });

  factory CO2SummaryModel.fromJson(Map<String, dynamic> json) {
    return CO2SummaryModel(
      message: json['message'] ?? '',
      summary: Summary.fromJson(json['summary'] ?? {}),
      environmentalImpact: EnvironmentalImpact.fromJson(json['environmentalImpact'] ?? {}),
      monthlyBreakdown: (json['monthlyBreakdown'] as List<dynamic>?)
              ?.map((item) => MonthlyBreakdown.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      recentOrders: json['recentOrders'] ?? [],
    );
  }
}

class Summary {
  final int totalCO2SavedGrams;
  final int totalDistanceKm;
  final int totalRewardPoints;
  final int orderCount;
  final String formatted;
  final String sustainabilityRating;
  final int grams;
  final int kilograms;
  final String message;

  Summary({
    required this.totalCO2SavedGrams,
    required this.totalDistanceKm,
    required this.totalRewardPoints,
    required this.orderCount,
    required this.formatted,
    required this.sustainabilityRating,
    required this.grams,
    required this.kilograms,
    required this.message,
  });

  factory Summary.fromJson(Map<String, dynamic> json) {
    return Summary(
      totalCO2SavedGrams: json['totalCO2SavedGrams'] ?? 0,
      totalDistanceKm: json['totalDistanceKm'] ?? 0,
      totalRewardPoints: json['totalRewardPoints'] ?? 0,
      orderCount: json['orderCount'] ?? 0,
      formatted: json['formatted'] ?? '',
      sustainabilityRating: json['sustainabilityRating'] ?? '',
      grams: json['grams'] ?? 0,
      kilograms: json['kilograms'] ?? 0,
      message: json['message'] ?? '',
    );
  }
}

class EnvironmentalImpact {
  final int treesEquivalent;
  final int carKmAvoided;
  final int phoneChargesEquivalent;
  final String message;

  EnvironmentalImpact({
    required this.treesEquivalent,
    required this.carKmAvoided,
    required this.phoneChargesEquivalent,
    required this.message,
  });

  factory EnvironmentalImpact.fromJson(Map<String, dynamic> json) {
    return EnvironmentalImpact(
      treesEquivalent: json['treesEquivalent'] ?? 0,
      carKmAvoided: json['carKmAvoided'] ?? 0,
      phoneChargesEquivalent: json['phoneChargesEquivalent'] ?? 0,
      message: json['message'] ?? '',
    );
  }
}

class MonthlyBreakdown {
  final String month;
  final int co2SavedGrams;
  final int rewardPoints;
  final int orderCount;
  final String formatted;

  MonthlyBreakdown({
    required this.month,
    required this.co2SavedGrams,
    required this.rewardPoints,
    required this.orderCount,
    required this.formatted,
  });

  factory MonthlyBreakdown.fromJson(Map<String, dynamic> json) {
    return MonthlyBreakdown(
      month: json['month'] ?? '',
      co2SavedGrams: json['co2SavedGrams'] ?? 0,
      rewardPoints: json['rewardPoints'] ?? 0,
      orderCount: json['orderCount'] ?? 0,
      formatted: json['formatted'] ?? '',
    );
  }
}
