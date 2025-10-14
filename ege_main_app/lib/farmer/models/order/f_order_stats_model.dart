// import 'dart:convert';
//
// FarmerOrderStatsModel farmerOrderStatsModelFromJson(String str) =>
//     FarmerOrderStatsModel.fromJson(json.decode(str));
//
// String farmerOrderStatsModelToJson(FarmerOrderStatsModel data) =>
//     json.encode(data.toJson());
//
// class FarmerOrderStatsModel {
//   final bool success;
//   final String message;
//   final FarmerOrderStatsData data;
//
//   FarmerOrderStatsModel({
//     required this.success,
//     required this.message,
//     required this.data,
//   });
//
//   factory FarmerOrderStatsModel.fromJson(Map<String, dynamic> json) =>
//       FarmerOrderStatsModel(
//         success: json["success"] ?? false,
//         message: json["message"] ?? "",
//         data: FarmerOrderStatsData.fromJson(json["data"] ?? {}),
//       );
//
//   Map<String, dynamic> toJson() => {
//     "success": success,
//     "message": message,
//     "data": data.toJson(),
//   };
// }
//
// class FarmerOrderStatsData {
//   final int totalOrders;
//   final double totalAmount;
//   final int completedOrders;
//   final int pendingOrders;
//   final int cancelledOrders;
//   final EarningsOverview earningsOverview;
//   final List<FarmerOrder> orders;
//
//   FarmerOrderStatsData({
//     required this.totalOrders,
//     required this.totalAmount,
//     required this.completedOrders,
//     required this.pendingOrders,
//     required this.cancelledOrders,
//     required this.earningsOverview,
//     required this.orders,
//   });
//
//   factory FarmerOrderStatsData.fromJson(Map<String, dynamic> json) =>
//       FarmerOrderStatsData(
//         totalOrders: json["totalOrders"] ?? 0,
//         totalAmount: (json["totalAmount"] ?? 0).toDouble(),
//         completedOrders: json["completedOrders"] ?? 0,
//         pendingOrders: json["pendingOrders"] ?? 0,
//         cancelledOrders: json["cancelledOrders"] ?? 0,
//         earningsOverview:
//         EarningsOverview.fromJson(json["earningsOverview"] ?? {}),
//         orders: (json["orders"] as List? ?? [])
//             .map((x) => FarmerOrder.fromJson(x))
//             .toList(),
//       );
//
//   Map<String, dynamic> toJson() => {
//     "totalOrders": totalOrders,
//     "totalAmount": totalAmount,
//     "completedOrders": completedOrders,
//     "pendingOrders": pendingOrders,
//     "cancelledOrders": cancelledOrders,
//     "earningsOverview": earningsOverview.toJson(),
//     "orders": List<dynamic>.from(orders.map((x) => x.toJson())),
//   };
// }
//
// class EarningsOverview {
//   final double totalEarnings;
//   final double currentMonthEarnings;
//   final double lastMonthEarnings;
//   final double earningsChange;
//   final int completedOrdersCount;
//   final int currentMonthOrdersCount;
//   final int lastMonthOrdersCount;
//
//   EarningsOverview({
//     required this.totalEarnings,
//     required this.currentMonthEarnings,
//     required this.lastMonthEarnings,
//     required this.earningsChange,
//     required this.completedOrdersCount,
//     required this.currentMonthOrdersCount,
//     required this.lastMonthOrdersCount,
//   });
//
//   factory EarningsOverview.fromJson(Map<String, dynamic> json) =>
//       EarningsOverview(
//         totalEarnings: (json["totalEarnings"] ?? 0).toDouble(),
//         currentMonthEarnings: (json["currentMonthEarnings"] ?? 0).toDouble(),
//         lastMonthEarnings: (json["lastMonthEarnings"] ?? 0).toDouble(),
//         earningsChange: (json["earningsChange"] ?? 0).toDouble(),
//         completedOrdersCount: json["completedOrdersCount"] ?? 0,
//         currentMonthOrdersCount: json["currentMonthOrdersCount"] ?? 0,
//         lastMonthOrdersCount: json["lastMonthOrdersCount"] ?? 0,
//       );
//
//   Map<String, dynamic> toJson() => {
//     "totalEarnings": totalEarnings,
//     "currentMonthEarnings": currentMonthEarnings,
//     "lastMonthEarnings": lastMonthEarnings,
//     "earningsChange": earningsChange,
//     "completedOrdersCount": completedOrdersCount,
//     "currentMonthOrdersCount": currentMonthOrdersCount,
//     "lastMonthOrdersCount": lastMonthOrdersCount,
//   };
// }
//
// class FarmerOrder {
//   final CurrentLocation? currentLocation;
//   final String id;
//   final User? user;
//   final List<OrderProduct> products;
//   final double totalAmount;
//   final String status;
//   final String trackingStatus;
//   final String paymentStatus;
//   final String paymentType;
//   final String? stripePaymentIntentId;
//   final DeliveryPartner? deliveryPartner;
//   final String deliveryAddressId;
//   final String deliveryAddress;
//   final String pincode;
//   final String? cancellationReason;
//   final String? estimatedDeliveryTime;
//   final String? deliveryNotes;
//   final String createdAt;
//   final String updatedAt;
//
//   FarmerOrder({
//     this.currentLocation,
//     required this.id,
//     this.user,
//     required this.products,
//     required this.totalAmount,
//     required this.status,
//     required this.trackingStatus,
//     required this.paymentStatus,
//     required this.paymentType,
//     this.stripePaymentIntentId,
//     this.deliveryPartner,
//     required this.deliveryAddressId,
//     required this.deliveryAddress,
//     required this.pincode,
//     this.cancellationReason,
//     this.estimatedDeliveryTime,
//     this.deliveryNotes,
//     required this.createdAt,
//     required this.updatedAt,
//   });
//
//   factory FarmerOrder.fromJson(Map<String, dynamic> json) => FarmerOrder(
//     currentLocation: json["currentLocation"] != null
//         ? CurrentLocation.fromJson(json["currentLocation"])
//         : null,
//     id: json["_id"] ?? "",
//     user: json["user"] != null ? User.fromJson(json["user"]) : null,
//     products: (json["products"] as List? ?? [])
//         .map((x) => OrderProduct.fromJson(x))
//         .toList(),
//     totalAmount: (json["totalAmount"] ?? 0).toDouble(),
//     status: json["status"] ?? "",
//     trackingStatus: json["trackingStatus"] ?? "",
//     paymentStatus: json["paymentStatus"] ?? "",
//     paymentType: json["paymentType"] ?? "",
//     stripePaymentIntentId: json["stripePaymentIntentId"],
//     deliveryPartner: json["deliveryPartner"] != null
//         ? DeliveryPartner.fromJson(json["deliveryPartner"])
//         : null,
//     deliveryAddressId: json["deliveryAddressId"] ?? "",
//     deliveryAddress: json["deliveryAddress"] ?? "",
//     pincode: json["pincode"] ?? "",
//     cancellationReason: json["cancellationReason"],
//     estimatedDeliveryTime: json["estimatedDeliveryTime"],
//     deliveryNotes: json["deliveryNotes"],
//     createdAt: json["createdAt"] ?? "",
//     updatedAt: json["updatedAt"] ?? "",
//   );
//
//   Map<String, dynamic> toJson() => {
//     "currentLocation": currentLocation?.toJson(),
//     "_id": id,
//     "user": user?.toJson(),
//     "products": products.map((x) => x.toJson()).toList(),
//     "totalAmount": totalAmount,
//     "status": status,
//     "trackingStatus": trackingStatus,
//     "paymentStatus": paymentStatus,
//     "paymentType": paymentType,
//     "stripePaymentIntentId": stripePaymentIntentId,
//     "deliveryPartner": deliveryPartner?.toJson(),
//     "deliveryAddressId": deliveryAddressId,
//     "deliveryAddress": deliveryAddress,
//     "pincode": pincode,
//     "cancellationReason": cancellationReason,
//     "estimatedDeliveryTime": estimatedDeliveryTime,
//     "deliveryNotes": deliveryNotes,
//     "createdAt": createdAt,
//     "updatedAt": updatedAt,
//   };
// }
//
// class CurrentLocation {
//   final double latitude;
//   final double longitude;
//
//   CurrentLocation({
//     required this.latitude,
//     required this.longitude,
//   });
//
//   factory CurrentLocation.fromJson(Map<String, dynamic> json) => CurrentLocation(
//     latitude: (json["latitude"] ?? 0).toDouble(),
//     longitude: (json["longitude"] ?? 0).toDouble(),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "latitude": latitude,
//     "longitude": longitude,
//   };
// }
//
// class User {
//   final String id;
//   final String firstName;
//   final String lastName;
//   final String email;
//   final String role;
//
//   User({
//     required this.id,
//     required this.firstName,
//     required this.lastName,
//     required this.email,
//     required this.role,
//   });
//
//   factory User.fromJson(Map<String, dynamic> json) => User(
//     id: json["_id"] ?? "",
//     firstName: json["firstName"] ?? "",
//     lastName: json["lastName"] ?? "",
//     email: json["email"] ?? "",
//     role: json["role"] ?? "",
//   );
//
//   Map<String, dynamic> toJson() => {
//     "_id": id,
//     "firstName": firstName,
//     "lastName": lastName,
//     "email": email,
//     "role": role,
//   };
// }
//
// class DeliveryPartner {
//   final String id;
//   final String firstName;
//   final String lastName;
//   final String mobile;
//
//   DeliveryPartner({
//     required this.id,
//     required this.firstName,
//     required this.lastName,
//     required this.mobile,
//   });
//
//   factory DeliveryPartner.fromJson(Map<String, dynamic> json) =>
//       DeliveryPartner(
//         id: json["_id"] ?? "",
//         firstName: json["firstName"] ?? "",
//         lastName: json["lastName"] ?? "",
//         mobile: json["mobile"] ?? "",
//       );
//
//   Map<String, dynamic> toJson() => {
//     "_id": id,
//     "firstName": firstName,
//     "lastName": lastName,
//     "mobile": mobile,
//   };
// }
//
// class OrderProduct {
//   final Product? product; // ✅ made nullable
//   final int quantity;
//   final double price;
//   final String id;
//
//   OrderProduct({
//     required this.product,
//     required this.quantity,
//     required this.price,
//     required this.id,
//   });
//
//   factory OrderProduct.fromJson(Map<String, dynamic> json) => OrderProduct(
//     product:
//     json["product"] != null ? Product.fromJson(json["product"]) : null,
//     quantity: json["quantity"] ?? 0,
//     price: (json["price"] ?? 0).toDouble(),
//     id: json["_id"] ?? "",
//   );
//
//   Map<String, dynamic> toJson() => {
//     "product": product?.toJson(),
//     "quantity": quantity,
//     "price": price,
//     "_id": id,
//   };
// }
//
// class Product {
//   final String id;
//   final String name;
//   final int totalStockKg;
//   final int reservedKg;
//   final int soldKg;
//   final int seasonalCapacity;
//   final List<String> productSKUs;
//   final double pricePerKg;
//   final List<String> images;
//   final String barcodeValue;
//   final String barcodeImage;
//   final String description;
//   final String status;
//   final String category;
//   final String userId;
//   final String sourceLocation;
//   final double averageRating;
//   final int ratingCount;
//   final bool notify;
//   final bool isMostSelling;
//   final String expiryDate;
//   final int v;
//   final String createdAt;
//   final String updatedAt;
//   final CarbonFootprint? carbonFootprint;
//   final NutritionInfo? nutritionInfo;
//
//   Product({
//     required this.id,
//     required this.name,
//     required this.totalStockKg,
//     required this.reservedKg,
//     required this.soldKg,
//     required this.seasonalCapacity,
//     required this.productSKUs,
//     required this.pricePerKg,
//     required this.images,
//     required this.barcodeValue,
//     required this.barcodeImage,
//     required this.description,
//     required this.status,
//     required this.category,
//     required this.userId,
//     required this.sourceLocation,
//     required this.averageRating,
//     required this.ratingCount,
//     required this.notify,
//     required this.isMostSelling,
//     required this.expiryDate,
//     required this.v,
//     required this.createdAt,
//     required this.updatedAt,
//     this.carbonFootprint,
//     this.nutritionInfo,
//   });
//
//   factory Product.fromJson(Map<String, dynamic> json) => Product(
//     id: json["_id"] ?? "",
//     name: json["name"] ?? "",
//     totalStockKg: json["total_stock_kg"] ?? 0,
//     reservedKg: json["reserved_kg"] ?? 0,
//     soldKg: json["sold_kg"] ?? 0,
//     seasonalCapacity: json["seasonalCapacity"] ?? 0,
//     productSKUs: List<String>.from(json["productSKUs"] ?? []),
//     pricePerKg: (json["price_per_kg"] ?? 0).toDouble(),
//     images: List<String>.from(json["images"] ?? []),
//     barcodeValue: json["barcode_value"] ?? "",
//     barcodeImage: json["barcode_image"] ?? "",
//     description: json["description"] ?? "",
//     status: json["status"] ?? "",
//     category: json["category"] ?? "",
//     userId: json["userId"] ?? "",
//     sourceLocation: json["source_location"] ?? "",
//     averageRating: (json["average_rating"] ?? 0).toDouble(),
//     ratingCount: json["rating_count"] ?? 0,
//     notify: json["notify"] ?? false,
//     isMostSelling: json["isMostSelling"] ?? false,
//     expiryDate: json["expiryDate"] ?? "",
//     v: json["__v"] ?? 0,
//     createdAt: json["createdAt"] ?? "",
//     updatedAt: json["updatedAt"] ?? "",
//     carbonFootprint: json["carbon_footprint"] != null
//         ? CarbonFootprint.fromJson(json["carbon_footprint"])
//         : null,
//     nutritionInfo: json["nutrition_info"] != null
//         ? NutritionInfo.fromJson(json["nutrition_info"])
//         : null,
//   );
//
//   Map<String, dynamic> toJson() => {
//     "_id": id,
//     "name": name,
//     "total_stock_kg": totalStockKg,
//     "reserved_kg": reservedKg,
//     "sold_kg": soldKg,
//     "seasonalCapacity": seasonalCapacity,
//     "productSKUs": productSKUs,
//     "price_per_kg": pricePerKg,
//     "images": images,
//     "barcode_value": barcodeValue,
//     "barcode_image": barcodeImage,
//     "description": description,
//     "status": status,
//     "category": category,
//     "userId": userId,
//     "source_location": sourceLocation,
//     "average_rating": averageRating,
//     "rating_count": ratingCount,
//     "notify": notify,
//     "isMostSelling": isMostSelling,
//     "expiryDate": expiryDate,
//     "__v": v,
//     "createdAt": createdAt,
//     "updatedAt": updatedAt,
//     "carbon_footprint": carbonFootprint?.toJson(),
//     "nutrition_info": nutritionInfo?.toJson(),
//   };
// }
//
// class CarbonFootprint {
//   final int rating;
//   final String tag;
//
//   CarbonFootprint({
//     required this.rating,
//     required this.tag,
//   });
//
//   factory CarbonFootprint.fromJson(Map<String, dynamic> json) =>
//       CarbonFootprint(
//         rating: json["rating"] ?? 0,
//         tag: json["tag"] ?? "",
//       );
//
//   Map<String, dynamic> toJson() => {
//     "rating": rating,
//     "tag": tag,
//   };
// }
//
// class NutritionInfo {
//   final int energyKj;
//   final double proteinG;
//   final double carbohydrateG;
//   final double sugarsG;
//   final double dietaryFiberG;
//   final double sodiumMg;
//   final int servingSizeG;
//
//   NutritionInfo({
//     required this.energyKj,
//     required this.proteinG,
//     required this.carbohydrateG,
//     required this.sugarsG,
//     required this.dietaryFiberG,
//     required this.sodiumMg,
//     required this.servingSizeG,
//   });
//
//   factory NutritionInfo.fromJson(Map<String, dynamic> json) => NutritionInfo(
//     energyKj: json["energy_kj"] ?? 0,
//     proteinG: (json["protein_g"] ?? 0).toDouble(),
//     carbohydrateG: (json["carbohydrate_g"] ?? 0).toDouble(),
//     sugarsG: (json["sugars_g"] ?? 0).toDouble(),
//     dietaryFiberG: (json["dietary_fiber_g"] ?? 0).toDouble(),
//     sodiumMg: (json["sodium_mg"] ?? 0).toDouble(),
//     servingSizeG: json["serving_size_g"] ?? 0,
//   );
//
//   Map<String, dynamic> toJson() => {
//     "energy_kj": energyKj,
//     "protein_g": proteinG,
//     "carbohydrate_g": carbohydrateG,
//     "sugars_g": sugarsG,
//     "dietary_fiber_g": dietaryFiberG,
//     "sodium_mg": sodiumMg,
//     "serving_size_g": servingSizeG,
//   };
// }
import 'dart:convert';

import 'package:ege_main_app/model/pagination/pagination_model.dart';

FarmerOrderStatsModel farmerOrderStatsModelFromJson(String str) => FarmerOrderStatsModel.fromJson(json.decode(str));

String farmerOrderStatsModelToJson(FarmerOrderStatsModel data) => json.encode(data.toJson());

class FarmerOrderStatsModel {
  final bool success;
  final String message;
  final FarmerOrderStatsData data;

  FarmerOrderStatsModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory FarmerOrderStatsModel.fromJson(Map<String, dynamic> json) => FarmerOrderStatsModel(
        success: json["success"] ?? false,
        message: json["message"] ?? "",
        data: FarmerOrderStatsData.fromJson(json["data"] ?? {}),
      );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data.toJson(),
  };
}

class FarmerOrderStatsData {
  final OrdersStats ordersStats;
  final List<ChartData> chartData;
  final Cards cards;
  final EarningsOverview earningsOverview;
  final List<FarmerOrder> orders;
  final PaginationModel pagination;

  FarmerOrderStatsData({
    required this.ordersStats,
    required this.chartData,
    required this.cards,
    required this.earningsOverview,
    required this.orders,
    required this.pagination,
  });

  factory FarmerOrderStatsData.fromJson(Map<String, dynamic> json) =>
      FarmerOrderStatsData(
        ordersStats: OrdersStats.fromJson(json["ordersStats"] ?? {}),
        chartData: (json["chartData"] as List? ?? [])
            .map((x) => ChartData.fromJson(x))
            .toList(),
        cards: Cards.fromJson(json["cards"] ?? {}),
        earningsOverview:
        EarningsOverview.fromJson(json["earningsOverview"] ?? {}),
        orders: (json["orders"] as List? ?? []).map((x) => FarmerOrder.fromJson(x)).toList(),
        pagination: PaginationModel.fromJson(json["pagination"] ?? {}),
      );

  Map<String, dynamic> toJson() => {
    "ordersStats": ordersStats.toJson(),
    "chartData": List<dynamic>.from(chartData.map((x) => x.toJson())),
    "cards": cards.toJson(),
    "earningsOverview": earningsOverview.toJson(),
    "orders": List<dynamic>.from(orders.map((x) => x.toJson())),
    "pagination": pagination.toJson(),
  };
}

class OrdersStats {
  final StatItem totalOrders;
  final StatItem collectedOrders;
  final StatItem completedOrder;
  final StatItem cancelledOrders;

  OrdersStats({
    required this.totalOrders,
    required this.collectedOrders,
    required this.completedOrder,
    required this.cancelledOrders,
  });

  factory OrdersStats.fromJson(Map<String, dynamic> json) => OrdersStats(
    totalOrders: StatItem.fromJson(json["totalOrders"] ?? {}),
    collectedOrders: StatItem.fromJson(json["collectedOrders"] ?? {}),
    completedOrder: StatItem.fromJson(json["completedOrder"] ?? {}),
    cancelledOrders: StatItem.fromJson(json["cancelledOrders"] ?? {}),
  );

  Map<String, dynamic> toJson() => {
    "totalOrders": totalOrders.toJson(),
    "collectedOrders": collectedOrders.toJson(),
    "completedOrder": completedOrder.toJson(),
    "cancelledOrders": cancelledOrders.toJson(),
  };
}

class StatItem {
  final int value;
  final double change;

  StatItem({
    required this.value,
    required this.change,
  });

  factory StatItem.fromJson(Map<String, dynamic> json) => StatItem(
    value: json["value"] ?? 0,
    change: (json["change"] ?? 0).toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "value": value,
    "change": change,
  };
}

class ChartData {
  final String month;
  final double earnings;
  final int orders;

  ChartData({
    required this.month,
    required this.earnings,
    required this.orders,
  });

  factory ChartData.fromJson(Map<String, dynamic> json) => ChartData(
    month: json["month"] ?? "",
    earnings: (json["earnings"] ?? 0).toDouble(),
    orders: json["orders"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "month": month,
    "earnings": earnings,
    "orders": orders,
  };
}

class Cards {
  final CardItem totalOrders;
  final CardItem lifetimeSpent;
  final CardItem averageOrders;

  Cards({
    required this.totalOrders,
    required this.lifetimeSpent,
    required this.averageOrders,
  });

  factory Cards.fromJson(Map<String, dynamic> json) => Cards(
    totalOrders: CardItem.fromJson(json["totalOrders"] ?? {}),
    lifetimeSpent: CardItem.fromJson(json["lifetimeSpent"] ?? {}),
    averageOrders: CardItem.fromJson(json["averageOrders"] ?? {}),
  );

  Map<String, dynamic> toJson() => {
    "totalOrders": totalOrders.toJson(),
    "lifetimeSpent": lifetimeSpent.toJson(),
    "averageOrders": averageOrders.toJson(),
  };
}

class CardItem {
  final String title;
  final double value;
  final double change;
  final String? lastOrderDate;

  CardItem({
    required this.title,
    required this.value,
    required this.change,
    this.lastOrderDate,
  });

  factory CardItem.fromJson(Map<String, dynamic> json) => CardItem(
    title: json["title"] ?? "",
    value: (json["value"] ?? 0).toDouble(),
    change: (json["change"] ?? 0).toDouble(),
    lastOrderDate: json["lastOrderDate"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "value": value,
    "change": change,
    "lastOrderDate": lastOrderDate,
  };
}

class EarningsOverview {
  final double totalEarnings;
  final double currentMonthEarnings;
  final double lastMonthEarnings;
  final double earningsChange;
  final int collectedOrdersCount;
  final int currentMonthOrdersCount;
  final int lastMonthOrdersCount;

  EarningsOverview({
    required this.totalEarnings,
    required this.currentMonthEarnings,
    required this.lastMonthEarnings,
    required this.earningsChange,
    required this.collectedOrdersCount,
    required this.currentMonthOrdersCount,
    required this.lastMonthOrdersCount,
  });

  factory EarningsOverview.fromJson(Map<String, dynamic> json) =>
      EarningsOverview(
        totalEarnings: (json["totalEarnings"] ?? 0).toDouble(),
        currentMonthEarnings: (json["currentMonthEarnings"] ?? 0).toDouble(),
        lastMonthEarnings: (json["lastMonthEarnings"] ?? 0).toDouble(),
        earningsChange: (json["earningsChange"] ?? 0).toDouble(),
        collectedOrdersCount: json["collectedOrdersCount"] ?? 0,
        currentMonthOrdersCount: json["currentMonthOrdersCount"] ?? 0,
        lastMonthOrdersCount: json["lastMonthOrdersCount"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
    "totalEarnings": totalEarnings,
    "currentMonthEarnings": currentMonthEarnings,
    "lastMonthEarnings": lastMonthEarnings,
    "earningsChange": earningsChange,
    "collectedOrdersCount": collectedOrdersCount,
    "currentMonthOrdersCount": currentMonthOrdersCount,
    "lastMonthOrdersCount": lastMonthOrdersCount,
  };
}

class FarmerOrder {
  final CurrentLocation? currentLocation;
  final String id;
  final User? user;
  final List<OrderProduct> products;
  final double totalAmount;
  final String status;
  final String trackingStatus;
  final String paymentStatus;
  final String paymentType;
  final String? stripePaymentIntentId;
  final DeliveryPartner? deliveryPartner;
  final String deliveryAddressId;
  final String deliveryAddress;
  final String pincode;
  final String? cancellationReason;
  final String? estimatedDeliveryTime;
  final String? deliveryNotes;
  final String createdAt;
  final String updatedAt;

  FarmerOrder({
    this.currentLocation,
    required this.id,
    this.user,
    required this.products,
    required this.totalAmount,
    required this.status,
    required this.trackingStatus,
    required this.paymentStatus,
    required this.paymentType,
    this.stripePaymentIntentId,
    this.deliveryPartner,
    required this.deliveryAddressId,
    required this.deliveryAddress,
    required this.pincode,
    this.cancellationReason,
    this.estimatedDeliveryTime,
    this.deliveryNotes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory FarmerOrder.fromJson(Map<String, dynamic> json) => FarmerOrder(
    currentLocation: json["currentLocation"] != null
        ? CurrentLocation.fromJson(json["currentLocation"])
        : null,
    id: json["_id"] ?? "",
    user: json["user"] != null ? User.fromJson(json["user"]) : null,
    products: (json["products"] as List? ?? [])
        .map((x) => OrderProduct.fromJson(x))
        .toList(),
    totalAmount: (json["totalAmount"] ?? 0).toDouble(),
    status: json["status"] ?? "",
    trackingStatus: json["trackingStatus"] ?? "",
    paymentStatus: json["paymentStatus"] ?? "",
    paymentType: json["paymentType"] ?? "",
    stripePaymentIntentId: json["stripePaymentIntentId"],
    deliveryPartner: json["deliveryPartner"] != null
        ? DeliveryPartner.fromJson(json["deliveryPartner"])
        : null,
    deliveryAddressId: json["deliveryAddressId"] ?? "",
    deliveryAddress: json["deliveryAddress"] ?? "",
    pincode: json["pincode"] ?? "",
    cancellationReason: json["cancellationReason"],
    estimatedDeliveryTime: json["estimatedDeliveryTime"],
    deliveryNotes: json["deliveryNotes"],
    createdAt: json["createdAt"] ?? "",
    updatedAt: json["updatedAt"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "currentLocation": currentLocation?.toJson(),
    "_id": id,
    "user": user?.toJson(),
    "products": products.map((x) => x.toJson()).toList(),
    "totalAmount": totalAmount,
    "status": status,
    "trackingStatus": trackingStatus,
    "paymentStatus": paymentStatus,
    "paymentType": paymentType,
    "stripePaymentIntentId": stripePaymentIntentId,
    "deliveryPartner": deliveryPartner?.toJson(),
    "deliveryAddressId": deliveryAddressId,
    "deliveryAddress": deliveryAddress,
    "pincode": pincode,
    "cancellationReason": cancellationReason,
    "estimatedDeliveryTime": estimatedDeliveryTime,
    "deliveryNotes": deliveryNotes,
    "createdAt": createdAt,
    "updatedAt": updatedAt,
  };
}

class CurrentLocation {
  final double latitude;
  final double longitude;

  CurrentLocation({
    required this.latitude,
    required this.longitude,
  });

  factory CurrentLocation.fromJson(Map<String, dynamic> json) => CurrentLocation(
    latitude: (json["latitude"] ?? 0).toDouble(),
    longitude: (json["longitude"] ?? 0).toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "latitude": latitude,
    "longitude": longitude,
  };
}

class User {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String role;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.role,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["_id"] ?? "",
    firstName: json["firstName"] ?? "",
    lastName: json["lastName"] ?? "",
    email: json["email"] ?? "",
    role: json["role"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "firstName": firstName,
    "lastName": lastName,
    "email": email,
    "role": role,
  };
}

class DeliveryPartner {
  final String id;
  final String firstName;
  final String lastName;
  final String mobile;

  DeliveryPartner({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.mobile,
  });

  factory DeliveryPartner.fromJson(Map<String, dynamic> json) =>
      DeliveryPartner(
        id: json["_id"] ?? "",
        firstName: json["firstName"] ?? "",
        lastName: json["lastName"] ?? "",
        mobile: json["mobile"] ?? "",
      );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "firstName": firstName,
    "lastName": lastName,
    "mobile": mobile,
  };
}

class OrderProduct {
  final Product? product;
  final int quantity;
  final double price;
  final String id;

  OrderProduct({
    required this.product,
    required this.quantity,
    required this.price,
    required this.id,
  });

  factory OrderProduct.fromJson(Map<String, dynamic> json) => OrderProduct(
    product:
    json["product"] != null ? Product.fromJson(json["product"]) : null,
    quantity: json["quantity"] ?? 0,
    price: (json["price"] ?? 0).toDouble(),
    id: json["_id"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "product": product?.toJson(),
    "quantity": quantity,
    "price": price,
    "_id": id,
  };
}

class Product {
  final String id;
  final String name;
  final int totalStockKg;
  final int reservedKg;
  final int soldKg;
  final int seasonalCapacity;
  final List<String> productSKUs;
  final double pricePerKg;
  final List<String> images;
  final String barcodeValue;
  final String barcodeImage;
  final String description;
  final String status;
  final String category;
  final String userId;
  final String sourceLocation;
  final double averageRating;
  final int ratingCount;
  final bool notify;
  final bool isMostSelling;
  final String expiryDate;
  final int v;
  final String createdAt;
  final String updatedAt;
  final CarbonFootprint? carbonFootprint;
  final NutritionInfo? nutritionInfo;

  Product({
    required this.id,
    required this.name,
    required this.totalStockKg,
    required this.reservedKg,
    required this.soldKg,
    required this.seasonalCapacity,
    required this.productSKUs,
    required this.pricePerKg,
    required this.images,
    required this.barcodeValue,
    required this.barcodeImage,
    required this.description,
    required this.status,
    required this.category,
    required this.userId,
    required this.sourceLocation,
    required this.averageRating,
    required this.ratingCount,
    required this.notify,
    required this.isMostSelling,
    required this.expiryDate,
    required this.v,
    required this.createdAt,
    required this.updatedAt,
    this.carbonFootprint,
    this.nutritionInfo,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["_id"] ?? "",
    name: json["name"] ?? "",
    totalStockKg: json["total_stock_kg"] ?? 0,
    reservedKg: json["reserved_kg"] ?? 0,
    soldKg: json["sold_kg"] ?? 0,
    seasonalCapacity: json["seasonalCapacity"] ?? 0,
    productSKUs: List<String>.from(json["productSKUs"] ?? []),
    pricePerKg: (json["price_per_kg"] ?? 0).toDouble(),
    images: List<String>.from(json["images"] ?? []),
    barcodeValue: json["barcode_value"] ?? "",
    barcodeImage: json["barcode_image"] ?? "",
    description: json["description"] ?? "",
    status: json["status"] ?? "",
    category: json["category"] ?? "",
    userId: json["userId"] ?? "",
    sourceLocation: json["source_location"] ?? "",
    averageRating: (json["average_rating"] ?? 0).toDouble(),
    ratingCount: json["rating_count"] ?? 0,
    notify: json["notify"] ?? false,
    isMostSelling: json["isMostSelling"] ?? false,
    expiryDate: json["expiryDate"] ?? "",
    v: json["__v"] ?? 0,
    createdAt: json["createdAt"] ?? "",
    updatedAt: json["updatedAt"] ?? "",
    carbonFootprint: json["carbon_footprint"] != null
        ? CarbonFootprint.fromJson(json["carbon_footprint"])
        : null,
    nutritionInfo: json["nutrition_info"] != null
        ? NutritionInfo.fromJson(json["nutrition_info"])
        : null,
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "total_stock_kg": totalStockKg,
    "reserved_kg": reservedKg,
    "sold_kg": soldKg,
    "seasonalCapacity": seasonalCapacity,
    "productSKUs": productSKUs,
    "price_per_kg": pricePerKg,
    "images": images,
    "barcode_value": barcodeValue,
    "barcode_image": barcodeImage,
    "description": description,
    "status": status,
    "category": category,
    "userId": userId,
    "source_location": sourceLocation,
    "average_rating": averageRating,
    "rating_count": ratingCount,
    "notify": notify,
    "isMostSelling": isMostSelling,
    "expiryDate": expiryDate,
    "__v": v,
    "createdAt": createdAt,
    "updatedAt": updatedAt,
    "carbon_footprint": carbonFootprint?.toJson(),
    "nutrition_info": nutritionInfo?.toJson(),
  };
}

class CarbonFootprint {
  final int rating;
  final String tag;

  CarbonFootprint({
    required this.rating,
    required this.tag,
  });

  factory CarbonFootprint.fromJson(Map<String, dynamic> json) =>
      CarbonFootprint(
        rating: json["rating"] ?? 0,
        tag: json["tag"] ?? "",
      );

  Map<String, dynamic> toJson() => {
    "rating": rating,
    "tag": tag,
  };
}

class NutritionInfo {
  final int energyKj;
  final double proteinG;
  final double carbohydrateG;
  final double sugarsG;
  final double dietaryFiberG;
  final double sodiumMg;
  final int servingSizeG;

  NutritionInfo({
    required this.energyKj,
    required this.proteinG,
    required this.carbohydrateG,
    required this.sugarsG,
    required this.dietaryFiberG,
    required this.sodiumMg,
    required this.servingSizeG,
  });

  factory NutritionInfo.fromJson(Map<String, dynamic> json) => NutritionInfo(
    energyKj: json["energy_kj"] ?? 0,
    proteinG: (json["protein_g"] ?? 0).toDouble(),
    carbohydrateG: (json["carbohydrate_g"] ?? 0).toDouble(),
    sugarsG: (json["sugars_g"] ?? 0).toDouble(),
    dietaryFiberG: (json["dietary_fiber_g"] ?? 0).toDouble(),
    sodiumMg: (json["sodium_mg"] ?? 0).toDouble(),
    servingSizeG: json["serving_size_g"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "energy_kj": energyKj,
    "protein_g": proteinG,
    "carbohydrate_g": carbohydrateG,
    "sugars_g": sugarsG,
    "dietary_fiber_g": dietaryFiberG,
    "sodium_mg": sodiumMg,
    "serving_size_g": servingSizeG,
  };
}
