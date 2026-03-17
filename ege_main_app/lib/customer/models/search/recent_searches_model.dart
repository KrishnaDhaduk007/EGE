class RecentSearchesModel {
  List<RecentProduct>? recentProducts;
  List<RecentTerm>? recentTerms;

  RecentSearchesModel({
    this.recentProducts,
    this.recentTerms,
  });

  RecentSearchesModel.fromJson(Map<String, dynamic> json) {
    if (json['recentProducts'] != null) {
      recentProducts = <RecentProduct>[];
      json['recentProducts'].forEach((v) {
        recentProducts!.add(RecentProduct.fromJson(v));
      });
    }
    if (json['recentTerms'] != null) {
      recentTerms = <RecentTerm>[];
      json['recentTerms'].forEach((v) {
        recentTerms!.add(RecentTerm.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (recentProducts != null) {
      data['recentProducts'] = recentProducts!.map((v) => v.toJson()).toList();
    }
    if (recentTerms != null) {
      data['recentTerms'] = recentTerms!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class RecentProduct {
  CarbonFootprint? carbonFootprint;
  NutritionInfo nutritionInfo;
  BarcodeMetadata? barcodeMetadata;
  String id;
  String name;
  int totalStockKg;
  int reservedKg;
  int soldKg;
  int seasonalCapacity;
  List<String> productSkUs;
  double pricePerKg;
  List<String> images;
  String barcodeValue;
  String barcodeImage;
  String description;
  Category category;
  String userId;
  String? sourceLocation;
  double averageRating;
  int ratingCount;
  List<dynamic> ratings;
  bool notify;
  bool isMostSelling;
  DateTime? expiryDate;
  int v;
  DateTime createdAt;
  DateTime updatedAt;
  int averageCo2Rating;
  int co2RatingCount;
  DateTime? flashSaleEndTime;
  int retailMarkupPercent;
  double displayPrice;
  double basePrice;
  double b2BPrice;
  double b2CPrice;
  bool isLiked;
  String? coldStorageId;

  RecentProduct({
    this.carbonFootprint,
    required this.nutritionInfo,
    required this.barcodeMetadata,
    required this.id,
    required this.name,
    required this.totalStockKg,
    required this.reservedKg,
    required this.soldKg,
    required this.seasonalCapacity,
    required this.productSkUs,
    required this.pricePerKg,
    required this.images,
    required this.barcodeValue,
    required this.barcodeImage,
    required this.description,
    required this.category,
    required this.userId,
    this.sourceLocation,
    required this.averageRating,
    required this.ratingCount,
    required this.ratings,
    required this.notify,
    required this.isMostSelling,
    this.expiryDate,
    required this.v,
    required this.createdAt,
    required this.updatedAt,
    required this.averageCo2Rating,
    required this.co2RatingCount,
    this.flashSaleEndTime,
    required this.retailMarkupPercent,
    required this.displayPrice,
    required this.basePrice,
    required this.b2BPrice,
    required this.b2CPrice,
    required this.isLiked,
    this.coldStorageId,
  });

  factory RecentProduct.fromJson(Map<String, dynamic> json) => RecentProduct(
    carbonFootprint: json["carbon_footprint"] == null ? null : CarbonFootprint.fromJson(json["carbon_footprint"]),
    nutritionInfo: NutritionInfo.fromJson(json["nutrition_info"]),
    barcodeMetadata: json["barcode_metadata"] == null ? null : BarcodeMetadata.fromJson(json["barcode_metadata"]),
    id: json["_id"],
    name: json["name"],
    totalStockKg: json["total_stock_kg"],
    reservedKg: json["reserved_kg"],
    soldKg: json["sold_kg"],
    seasonalCapacity: json["seasonalCapacity"],
    productSkUs: List<String>.from(json["productSKUs"].map((x) => x)),
    pricePerKg: json["price_per_kg"]?.toDouble(),
    images: List<String>.from(json["images"].map((x) => x)),
    barcodeValue: json["barcode_value"],
    barcodeImage: json["barcode_image"],
    description: json["description"],
    category: Category.fromJson(json["category"]),
    userId: json["userId"],
    sourceLocation: json["source_location"],
    averageRating: json["average_rating"]?.toDouble(),
    ratingCount: json["rating_count"],
    ratings: List<dynamic>.from(json["ratings"].map((x) => x)),
    notify: json["notify"],
    isMostSelling: json["isMostSelling"],
    expiryDate: json["expiryDate"] == null ? null : DateTime.parse(json["expiryDate"]),
    v: json["__v"],
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
    averageCo2Rating: json["average_co2_rating"],
    co2RatingCount: json["co2_rating_count"],
    flashSaleEndTime: json["flashSaleEndTime"] == null ? null : DateTime.parse(json["flashSaleEndTime"]),
    retailMarkupPercent: json["retailMarkupPercent"],
    displayPrice: json["displayPrice"]?.toDouble(),
    basePrice: json["basePrice"]?.toDouble(),
    b2BPrice: json["b2bPrice"]?.toDouble(),
    b2CPrice: json["b2cPrice"]?.toDouble(),
    isLiked: json["isLiked"],
    coldStorageId: json["coldStorageId"],
  );

  Map<String, dynamic> toJson() => {
    "carbon_footprint": carbonFootprint?.toJson(),
    "nutrition_info": nutritionInfo.toJson(),
    "barcode_metadata": barcodeMetadata?.toJson(),
    "_id": id,
    "name": name,
    "total_stock_kg": totalStockKg,
    "reserved_kg": reservedKg,
    "sold_kg": soldKg,
    "seasonalCapacity": seasonalCapacity,
    "productSKUs": List<dynamic>.from(productSkUs.map((x) => x)),
    "price_per_kg": pricePerKg,
    "images": List<dynamic>.from(images.map((x) => x)),
    "barcode_value": barcodeValue,
    "barcode_image": barcodeImage,
    "description": description,
    "category": category.toJson(),
    "userId": userId,
    "source_location": sourceLocation,
    "average_rating": averageRating,
    "rating_count": ratingCount,
    "ratings": List<dynamic>.from(ratings.map((x) => x)),
    "notify": notify,
    "isMostSelling": isMostSelling,
    "expiryDate": expiryDate?.toIso8601String(),
    "__v": v,
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
    "average_co2_rating": averageCo2Rating,
    "co2_rating_count": co2RatingCount,
    "flashSaleEndTime": flashSaleEndTime?.toIso8601String(),
    "retailMarkupPercent": retailMarkupPercent,
    "displayPrice": displayPrice,
    "basePrice": basePrice,
    "b2bPrice": b2BPrice,
    "b2cPrice": b2CPrice,
    "isLiked": isLiked,
    "coldStorageId": coldStorageId,
  };
}

class BarcodeMetadata {
  String productId;
  String categoryId;
  String name;
  DateTime generatedAt;

  BarcodeMetadata({
    required this.productId,
    required this.categoryId,
    required this.name,
    required this.generatedAt,
  });

  factory BarcodeMetadata.fromJson(Map<String, dynamic> json) => BarcodeMetadata(
    productId: json["productId"],
    categoryId: json["categoryId"],
    name: json["name"],
    // status: statusValues.map[json["status"]]!,
    generatedAt: DateTime.parse(json["generatedAt"]),
  );

  Map<String, dynamic> toJson() => {
    "productId": productId,
    "categoryId": categoryId,
    "name": name,
    // "status": statusValues.reverse[status],
    "generatedAt": generatedAt.toIso8601String(),
  };
}

enum Status {
  AVAILABLE
}



class CarbonFootprint {
  double rating;
  String tag;

  CarbonFootprint({
    required this.rating,
    required this.tag,
  });

  factory CarbonFootprint.fromJson(Map<String, dynamic> json) => CarbonFootprint(
    rating: json["rating"]?.toDouble(),
    tag: json["tag"],
  );

  Map<String, dynamic> toJson() => {
    "rating": rating,
    "tag": tag,
  };
}

class Category {
  String id;
  String name;

  Category({
    required this.id,
    required this.name,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json["_id"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
  };
}

class NutritionInfo {
  int? energyKj;
  double? proteinG;
  double? carbohydrateG;
  double? sugarsG;
  double? dietaryFiberG;
  int? sodiumMg;
  int servingSizeG;

  NutritionInfo({
    this.energyKj,
    this.proteinG,
    this.carbohydrateG,
    this.sugarsG,
    this.dietaryFiberG,
    this.sodiumMg,
    required this.servingSizeG,
  });

  factory NutritionInfo.fromJson(Map<String, dynamic> json) => NutritionInfo(
    energyKj: json["energy_kj"],
    proteinG: json["protein_g"]?.toDouble(),
    carbohydrateG: json["carbohydrate_g"]?.toDouble(),
    sugarsG: json["sugars_g"]?.toDouble(),
    dietaryFiberG: json["dietary_fiber_g"]?.toDouble(),
    sodiumMg: json["sodium_mg"],
    servingSizeG: json["serving_size_g"],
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

class RecentTerm {
  String? id;
  String? term;
  String? searchedAt;

  RecentTerm({
    this.id,
    this.term,
    this.searchedAt,
  });

  RecentTerm.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    term = json['term'];
    searchedAt = json['searchedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['term'] = term;
    data['searchedAt'] = searchedAt;
    return data;
  }
}
