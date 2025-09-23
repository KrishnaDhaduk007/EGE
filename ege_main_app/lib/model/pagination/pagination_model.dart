/// Added 19/09
class PaginationModel {
  final int currentPage;
  final int totalPages;
  final int totalOrders;
  final bool hasNextPage;
  final bool hasPrevPage;

  PaginationModel({
    required this.currentPage,
    required this.totalPages,
    required this.totalOrders,
    required this.hasNextPage,
    required this.hasPrevPage,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      currentPage: json["currentPage"] ?? 1,
      totalPages: json["totalPages"] ?? 1,
      totalOrders: json["totalOrders"] ?? 0,
      hasNextPage: json["hasNextPage"] ?? false,
      hasPrevPage: json["hasPrevPage"] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    "currentPage": currentPage,
    "totalPages": totalPages,
    "totalOrders": totalOrders,
    "hasNextPage": hasNextPage,
    "hasPrevPage": hasPrevPage,
  };
}
