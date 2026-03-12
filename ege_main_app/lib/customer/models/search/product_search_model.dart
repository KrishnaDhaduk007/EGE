class ProductSearchModel {
  bool? success;
  List<SearchProductData>? data;
  Pagination? pagination;
  Filters? filters;

  ProductSearchModel({
    this.success,
    this.data,
    this.pagination,
    this.filters,
  });

  ProductSearchModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <SearchProductData>[];
      json['data'].forEach((v) {
        data!.add(SearchProductData.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
    filters = json['filters'] != null ? Filters.fromJson(json['filters']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    if (filters != null) {
      data['filters'] = filters!.toJson();
    }
    return data;
  }
}

class SearchProductData {
  String? id;
  String? name;
  num? totalStockKg;
  num? soldKg;
  num? seasonalCapacity;
  List<String>? productSkUs;
  num? pricePerKg;
  num? b2bDiscountPercent;
  List<String>? images;
  BarcodeMetadata? barcodeMetadata;
  String? description;
  String? status;
  Category? category;
  UserId? userId;
  String? sourceLocation;
  num? averageRating;
  num? ratingCount;
  List<dynamic>? ratings;
  NutritionInfo? nutritionInfo;
  bool? notify;
  bool? isMostSelling;
  String? barcodeImage;
  String? barcodeValue;
  String? createdAt;
  String? updatedAt;
  num? v;
  num? displayPrice;
  num? basePrice;
  num? b2bPrice;
  num? b2cPrice;
  String? offer;
  String? weight;
  String? mrp;
  bool? isLiked;
  String? expiryDate;
  num? reservedKg;
  num? b2bPricePerKg;
  String? coldStorageId;
  CarbonFootprint? carbonFootprint;
  String? wishlistItemId;
  num? retailMarkupPercent;
  bool? isSubscribed;
  num? averageCo2Rating;
  num? co2RatingCount;

  SearchProductData({
    this.id,
    this.name,
    this.totalStockKg,
    this.soldKg,
    this.seasonalCapacity,
    this.productSkUs,
    this.pricePerKg,
    this.b2bDiscountPercent,
    this.images,
    this.barcodeMetadata,
    this.description,
    this.status,
    this.category,
    this.userId,
    this.sourceLocation,
    this.averageRating,
    this.ratingCount,
    this.ratings,
    this.nutritionInfo,
    this.notify,
    this.isMostSelling,
    this.barcodeImage,
    this.barcodeValue,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.displayPrice,
    this.basePrice,
    this.b2bPrice,
    this.b2cPrice,
    this.offer,
    this.weight,
    this.mrp,
    this.isLiked,
    this.expiryDate,
    this.reservedKg,
    this.b2bPricePerKg,
    this.coldStorageId,
    this.carbonFootprint,
    this.wishlistItemId,
    this.retailMarkupPercent,
    this.isSubscribed,
    this.averageCo2Rating,
    this.co2RatingCount,
  });

  SearchProductData.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    totalStockKg = json['total_stock_kg'];
    soldKg = json['sold_kg'];
    seasonalCapacity = json['seasonalCapacity'];
    productSkUs = json['productSKUs']?.cast<String>();
    pricePerKg = json['price_per_kg'];
    b2bDiscountPercent = json['b2bDiscountPercent'];
    images = json['images']?.cast<String>();
    barcodeMetadata = json['barcode_metadata'] != null ? BarcodeMetadata.fromJson(json['barcode_metadata']) : null;
    description = json['description'];
    status = json['status'];
    category = json['category'] != null ? Category.fromJson(json['category']) : null;
    userId = json['userId'] != null ? UserId.fromJson(json['userId']) : null;
    sourceLocation = json['source_location'];
    averageRating = json['average_rating'];
    ratingCount = json['rating_count'];
    if (json['ratings'] != null) {
      if (json['ratings'] is List) {
        ratings = <dynamic>[];
        json['ratings'].forEach((v) {
          ratings!.add(v);
        });
      } else {
        // Handle case where ratings is a number instead of array
        ratings = [json['ratings']];
      }
    }
    nutritionInfo = json['nutrition_info'] != null ? NutritionInfo.fromJson(json['nutrition_info']) : null;
    notify = json['notify'];
    isMostSelling = json['isMostSelling'];
    barcodeImage = json['barcode_image'];
    barcodeValue = json['barcode_value'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    v = json['__v'];
    displayPrice = json['displayPrice'];
    basePrice = json['basePrice'];
    b2bPrice = json['b2bPrice'];
    b2cPrice = json['b2cPrice'];
    offer = json['offer'];
    weight = json['weight'];
    mrp = json['mrp'];
    isLiked = json['isLiked'];
    expiryDate = json['expiryDate'];
    reservedKg = json['reserved_kg'];
    b2bPricePerKg = json['b2b_price_per_kg'];
    coldStorageId = json['coldStorageId'];
    carbonFootprint = json['carbon_footprint'] != null
        ? CarbonFootprint.fromJson(json['carbon_footprint'])
        : null;
    wishlistItemId = json['wishlistItemId'];
    retailMarkupPercent = json['retailMarkupPercent'];
    isSubscribed = json['isSubscribed'];
    averageCo2Rating = json['average_co2_rating'];
    co2RatingCount = json['co2_rating_count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['total_stock_kg'] = totalStockKg;
    data['sold_kg'] = soldKg;
    data['seasonalCapacity'] = seasonalCapacity;
    data['productSKUs'] = productSkUs;
    data['price_per_kg'] = pricePerKg;
    data['b2bDiscountPercent'] = b2bDiscountPercent;
    data['images'] = images;
    if (barcodeMetadata != null) {
      data['barcode_metadata'] = barcodeMetadata!.toJson();
    }
    data['description'] = description;
    data['status'] = status;
    if (category != null) {
      data['category'] = category!.toJson();
    }
    if (userId != null) {
      data['userId'] = userId!.toJson();
    }
    data['source_location'] = sourceLocation;
    data['average_rating'] = averageRating;
    data['rating_count'] = ratingCount;
    if (ratings != null) {
      data['ratings'] = ratings!.map((v) => v).toList();
    }
    if (nutritionInfo != null) {
      data['nutrition_info'] = nutritionInfo!.toJson();
    }
    data['notify'] = notify;
    data['isMostSelling'] = isMostSelling;
    data['barcode_image'] = barcodeImage;
    data['barcode_value'] = barcodeValue;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = v;
    data['displayPrice'] = displayPrice;
    data['basePrice'] = basePrice;
    data['b2bPrice'] = b2bPrice;
    data['b2cPrice'] = b2cPrice;
    data['offer'] = offer;
    data['weight'] = weight;
    data['mrp'] = mrp;
    data['isLiked'] = isLiked;
    data['expiryDate'] = expiryDate;
    data['reserved_kg'] = reservedKg;
    data['b2b_price_per_kg'] = b2bPricePerKg;
    data['coldStorageId'] = coldStorageId;
    if (carbonFootprint != null) {
      data['carbon_footprint'] = carbonFootprint!.toJson();
    }
    data['wishlistItemId'] = wishlistItemId;
    data['retailMarkupPercent'] = retailMarkupPercent;
    data['isSubscribed'] = isSubscribed;
    data['average_co2_rating'] = averageCo2Rating;
    data['co2_rating_count'] = co2RatingCount;
    return data;
  }
}

class BarcodeMetadata {
  String? productId;
  String? categoryId;
  String? name;
  String? status;
  String? generatedAt;

  BarcodeMetadata({
    this.productId,
    this.categoryId,
    this.name,
    this.status,
    this.generatedAt,
  });

  BarcodeMetadata.fromJson(Map<String, dynamic> json) {
    productId = json['productId'];
    categoryId = json['categoryId'];
    name = json['name'];
    status = json['status'];
    generatedAt = json['generatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['productId'] = productId;
    data['categoryId'] = categoryId;
    data['name'] = name;
    data['status'] = status;
    data['generatedAt'] = generatedAt;
    return data;
  }
}

class Category {
  String? id;
  String? name;

  Category({
    this.id,
    this.name,
  });

  Category.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    return data;
  }
}

class UserId {
  String? id;
  String? firstName;
  String? lastName;
  String? email;

  UserId({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
  });

  UserId.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['email'] = email;
    return data;
  }
}

class NutritionInfo {
  num? servingSizeG;
  num? energyKj;
  num? proteinG;
  num? carbohydrateG;
  num? sugarsG;
  num? dietaryFiberG;
  num? sodiumMg;

  NutritionInfo({
    this.servingSizeG,
    this.energyKj,
    this.proteinG,
    this.carbohydrateG,
    this.sugarsG,
    this.dietaryFiberG,
    this.sodiumMg,
  });

  NutritionInfo.fromJson(Map<String, dynamic> json) {
    servingSizeG = json['serving_size_g'];
    energyKj = json['energy_kj'];
    proteinG = json['protein_g'];
    carbohydrateG = json['carbohydrate_g'];
    sugarsG = json['sugars_g'];
    dietaryFiberG = json['dietary_fiber_g'];
    sodiumMg = json['sodium_mg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['serving_size_g'] = servingSizeG;
    data['energy_kj'] = energyKj;
    data['protein_g'] = proteinG;
    data['carbohydrate_g'] = carbohydrateG;
    data['sugars_g'] = sugarsG;
    data['dietary_fiber_g'] = dietaryFiberG;
    data['sodium_mg'] = sodiumMg;
    return data;
  }
}

class CarbonFootprint {
  num? rating;
  String? tag;

  CarbonFootprint({
    this.rating,
    this.tag,
  });

  CarbonFootprint.fromJson(Map<String, dynamic> json) {
    rating = json['rating'];
    tag = json['tag'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['rating'] = rating;
    data['tag'] = tag;
    return data;
  }
}

class Pagination {
  num? currentPage;
  num? totalPages;
  num? totalCount;
  num? limit;
  bool? hasNextPage;
  bool? hasPrevPage;

  Pagination({
    this.currentPage,
    this.totalPages,
    this.totalCount,
    this.limit,
    this.hasNextPage,
    this.hasPrevPage,
  });

  Pagination.fromJson(Map<String, dynamic> json) {
    currentPage = json['currentPage'];
    totalPages = json['totalPages'];
    totalCount = json['totalCount'];
    limit = json['limit'];
    hasNextPage = json['hasNextPage'];
    hasPrevPage = json['hasPrevPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['currentPage'] = currentPage;
    data['totalPages'] = totalPages;
    data['totalCount'] = totalCount;
    data['limit'] = limit;
    data['hasNextPage'] = hasNextPage;
    data['hasPrevPage'] = hasPrevPage;
    return data;
  }
}

class Filters {
  String? keyword;

  Filters({
    this.keyword,
  });

  Filters.fromJson(Map<String, dynamic> json) {
    keyword = json['keyword'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['keyword'] = keyword;
    return data;
  }
}
