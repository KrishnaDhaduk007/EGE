/// N. 30/06
class DashboardModel {
  final int totalOrders;
  final double ordersChange;
  final double totalGoodSales;
  final double goodSalesChange;
  final double newNetIncome;
  final double netIncomeChange;
  final double avgSales;
  final double avgSalesChange;
  final double overallSalesTotal;
  final double overallSalesChange;
  final List<TopSellingProduct> topSellingProducts;
  final List<MonthlySalesData> monthlySalesData;

  DashboardModel({
    required this.totalOrders,
    required this.ordersChange,
    required this.totalGoodSales,
    required this.goodSalesChange,
    required this.newNetIncome,
    required this.netIncomeChange,
    required this.avgSales,
    required this.avgSalesChange,
    required this.overallSalesTotal,
    required this.overallSalesChange,
    required this.topSellingProducts,
    required this.monthlySalesData,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      totalOrders: json['totalOrders'] ?? 0,
      ordersChange: (json['ordersChange'] as num?)?.toDouble() ?? 0.0,
      totalGoodSales: (json['totalGoodSales'] as num?)?.toDouble() ?? 0.0,
      goodSalesChange: (json['goodSalesChange'] as num?)?.toDouble() ?? 0.0,
      newNetIncome: (json['newNetIncome'] as num?)?.toDouble() ?? 0.0,
      netIncomeChange: (json['netIncomeChange'] as num?)?.toDouble() ?? 0.0,
      avgSales: (json['avgSales'] as num?)?.toDouble() ?? 0.0,
      avgSalesChange: (json['avgSalesChange'] as num?)?.toDouble() ?? 0.0,
      overallSalesTotal: (json['overallSalesTotal'] as num?)?.toDouble() ?? 0.0,
      overallSalesChange: (json['overallSalesChange'] as num?)?.toDouble() ?? 0.0,
      topSellingProducts: (json['topSellingProducts'] as List<dynamic>?)?.map((e) => TopSellingProduct.fromJson(e)).toList() ?? [],
      monthlySalesData: (json['monthlySalesData'] as List<dynamic>?)?.map((e) => MonthlySalesData.fromJson(e)).toList() ?? [],
    );
  }
}

class TopSellingProduct {
  final int totalQuantity;
  final String lastSoldDate;
  final String productId;
  final String name;
  final List<String> images;

  TopSellingProduct({
    required this.totalQuantity,
    required this.lastSoldDate,
    required this.productId,
    required this.name,
    required this.images,
  });

  factory TopSellingProduct.fromJson(Map<String, dynamic> json) {
    return TopSellingProduct(
      totalQuantity: json['totalQuantity'] ?? 0,
      lastSoldDate: json['lastSoldDate'] ?? "",
      productId: json['productId'] ?? "",
      name: json['name'] ?? "",
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
    );
  }
}

class MonthlySalesData {
  final String month;
  final int year;
  final double sales;

  MonthlySalesData({
    required this.month,
    required this.year,
    required this.sales,
  });

  factory MonthlySalesData.fromJson(Map<String, dynamic> json) {
    return MonthlySalesData(
      month: json['month'] ?? "",
      year: json['year'] ?? 0,
      sales: (json['sales'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

