import '../home/carbonfoot_print.dart';
import '../home/nutrition_info_model.dart';

class SubscriptionPlansModel {
  final int? count;
  final List<SubscriptionPlanModel>? subscriptionPlans;

  SubscriptionPlansModel({
    this.count,
    this.subscriptionPlans,
  });

  factory SubscriptionPlansModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return SubscriptionPlansModel();

    return SubscriptionPlansModel(
      count: json['count'] as int?,
      subscriptionPlans: (json['subscriptionPlans'] as List?)
          ?.map((e) => SubscriptionPlanModel.fromJson(e as Map<String, dynamic>?))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'count': count,
      'subscriptionPlans': subscriptionPlans?.map((e) => e.toJson()).toList(),
    };
  }
}

class SubscriptionPlanModel {
  final String? id;
  final String? name;
  final String? description;
  final List<SubscriptionProductModel>? products;
  final double? totalPrice;
  final double? b2bTotalPrice;
  final String? interval;
  final int? duration;
  final String? durationType;
  final bool? isActive;
  final String? image;
  final dynamic category;
  final double? discount;
  final List<String>? features;
  final Map<String, dynamic>? createdBy;
  final String? lastModifiedBy;
  final int? subscriberCount;
  final int? maxSubscribers;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;
  final bool? isAvailable;
  final String? deliveryAddress;
  final String? pincode;
  final String? customerContactNumber;
  final String? paymentMethod;
  final double? b2bDiscountPercent;
  final bool? purchased;
  final bool? isLiked;
  final String? offer;

  SubscriptionPlanModel({
    this.id,
    this.name,
    this.description,
    this.products,
    this.totalPrice,
    this.b2bTotalPrice,
    this.interval,
    this.duration,
    this.durationType,
    this.isActive,
    this.image,
    this.category,
    this.discount,
    this.features,
    this.createdBy,
    this.lastModifiedBy,
    this.subscriberCount,
    this.maxSubscribers,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.isAvailable,
    this.deliveryAddress,
    this.pincode,
    this.customerContactNumber,
    this.paymentMethod,
    this.b2bDiscountPercent,
    this.purchased,
    this.isLiked,
    this.offer,
  });

  factory SubscriptionPlanModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return SubscriptionPlanModel();

    return SubscriptionPlanModel(
      id: json['_id'] as String? ?? json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      products: (json['products'] as List?)
          ?.map((e) => SubscriptionProductModel.fromJson(e as Map<String, dynamic>?))
          .toList(),
      totalPrice: (json['totalPrice'] as num?)?.toDouble(),
      b2bTotalPrice: (json['b2bTotalPrice'] as num?)?.toDouble(),
      interval: json['interval'] as String?,
      duration: json['duration'] as int?,
      durationType: json['durationType'] as String?,
      isActive: json['isActive'] as bool?,
      image: json['image'] as String?,
      category: json['category'],
      discount: (json['discount'] as num?)?.toDouble(),
      features: (json['features'] as List?)?.map((e) => e.toString()).toList(),
      createdBy: json['createdBy'] as Map<String, dynamic>?,
      lastModifiedBy: json['lastModifiedBy'] as String?,
      subscriberCount: json['subscriberCount'] as int?,
      maxSubscribers: json['maxSubscribers'] as int?,
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt']) : null,
      v: json['__v'] as int?,
      isAvailable: json['isAvailable'] as bool?,
      deliveryAddress: json['deliveryAddress'] as String?,
      pincode: json['pincode'] as String?,
      customerContactNumber: json['customerContactNumber'] as String?,
      paymentMethod: json['paymentMethod'] as String?,
      b2bDiscountPercent: (json['b2bDiscountPercent'] as num?)?.toDouble(),
      purchased: json['Purchased'] as bool? ?? json['purchased'] as bool?,
      isLiked: json['isLiked'] as bool?,
      offer: json['offer'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'description': description,
      'products': products?.map((e) => e.toJson()).toList(),
      'totalPrice': totalPrice,
      'b2bTotalPrice': b2bTotalPrice,
      'interval': interval,
      'duration': duration,
      'durationType': durationType,
      'isActive': isActive,
      'image': image,
      'category': category,
      'discount': discount,
      'features': features,
      'createdBy': createdBy,
      'lastModifiedBy': lastModifiedBy,
      'subscriberCount': subscriberCount,
      'maxSubscribers': maxSubscribers,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      '__v': v,
      'isAvailable': isAvailable,
      'deliveryAddress': deliveryAddress,
      'pincode': pincode,
      'customerContactNumber': customerContactNumber,
      'paymentMethod': paymentMethod,
      'b2bDiscountPercent': b2bDiscountPercent,
      'Purchased': purchased,
      'isLiked': isLiked,
      'offer': offer,
    };
  }
}

class SubscriptionProductModel {
  final SubscriptionProductDetailModel? product;
  final int? quantity;
  final double? price;
  final String? id;
  final String? offer;

  SubscriptionProductModel({
    this.product,
    this.quantity,
    this.price,
    this.id,
    this.offer,
  });

  factory SubscriptionProductModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return SubscriptionProductModel();

    return SubscriptionProductModel(
      product: SubscriptionProductDetailModel.fromJson(json['product'] as Map<String, dynamic>?),
      quantity: json['quantity'] as int?,
      price: (json['price'] as num?)?.toDouble(),
      id: json['_id'] as String?,
      offer: json['offer'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': product?.toJson(),
      'quantity': quantity,
      'price': price,
      '_id': id,
      'offer': offer,
    };
  }
}

class SubscriptionProductDetailModel {
  final String? id;
  final String? name;
  final double? totalStockKg;
  final double? reservedKg;
  final double? soldKg;
  final double? seasonalCapacity;
  final List<String>? productSKUs;
  final double? pricePerKg;
  final List<String>? images;
  final String? barcodeValue;
  final String? barcodeImage;
  final String? description;
  final String? status;
  final String? category;
  final String? userId;
  final String? sourceLocation;
  final double? averageRating;
  final int? ratingCount;
  final List<dynamic>? ratings;
  final bool? notify;
  final bool? isMostSelling;
  final CarbonFootprint? carbonFootprint;
  final NutritionInfo? nutritionInfo;
  final double? b2bPricePerKg;
  final dynamic barcodeMetadata;
  final double? retailMarkupPercent;
  final double? averageCo2Rating;
  final int? co2RatingCount;
  final DateTime? expiryDate;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  SubscriptionProductDetailModel({
    this.id,
    this.name,
    this.totalStockKg,
    this.reservedKg,
    this.soldKg,
    this.seasonalCapacity,
    this.productSKUs,
    this.pricePerKg,
    this.images,
    this.barcodeValue,
    this.barcodeImage,
    this.description,
    this.status,
    this.category,
    this.userId,
    this.sourceLocation,
    this.averageRating,
    this.ratingCount,
    this.ratings,
    this.notify,
    this.isMostSelling,
    this.carbonFootprint,
    this.nutritionInfo,
    this.b2bPricePerKg,
    this.barcodeMetadata,
    this.retailMarkupPercent,
    this.averageCo2Rating,
    this.co2RatingCount,
    this.expiryDate,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory SubscriptionProductDetailModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return SubscriptionProductDetailModel();

    return SubscriptionProductDetailModel(
      id: json['_id'] as String?,
      name: json['name'] as String?,
      totalStockKg: (json['total_stock_kg'] as num?)?.toDouble(),
      reservedKg: (json['reserved_kg'] as num?)?.toDouble(),
      soldKg: (json['sold_kg'] as num?)?.toDouble(),
      seasonalCapacity: (json['seasonalCapacity'] as num?)?.toDouble(),
      productSKUs: (json['productSKUs'] as List?)?.map((e) => e.toString()).toList(),
      pricePerKg: (json['price_per_kg'] as num?)?.toDouble(),
      images: (json['images'] as List?)?.map((e) => e.toString()).toList(),
      barcodeValue: json['barcode_value'] as String?,
      barcodeImage: json['barcode_image'] as String?,
      description: json['description'] as String?,
      status: json['status'] as String?,
      category: json['category'] as String?,
      userId: json['userId'] as String?,
      sourceLocation: json['source_location'] as String?,
      averageRating: (json['average_rating'] as num?)?.toDouble(),
      ratingCount: json['rating_count'] as int?,
      ratings: json['ratings'] as List<dynamic>?,
      notify: json['notify'] as bool?,
      isMostSelling: json['isMostSelling'] as bool?,
      carbonFootprint: CarbonFootprint.fromJson(json['carbon_footprint'] as Map<String, dynamic>?),
      nutritionInfo: NutritionInfo.fromJson(json['nutrition_info'] as Map<String, dynamic>?),
      b2bPricePerKg: (json['b2b_price_per_kg'] as num?)?.toDouble(),
      barcodeMetadata: json['barcode_metadata'],
      retailMarkupPercent: (json['retailMarkupPercent'] as num?)?.toDouble(),
      averageCo2Rating: (json['average_co2_rating'] as num?)?.toDouble(),
      co2RatingCount: json['co2_rating_count'] as int?,
      expiryDate: json['expiryDate'] != null ? DateTime.tryParse(json['expiryDate']) : null,
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt']) : null,
      v: json['__v'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'total_stock_kg': totalStockKg,
      'reserved_kg': reservedKg,
      'sold_kg': soldKg,
      'seasonalCapacity': seasonalCapacity,
      'productSKUs': productSKUs,
      'price_per_kg': pricePerKg,
      'images': images,
      'barcode_value': barcodeValue,
      'barcode_image': barcodeImage,
      'description': description,
      'status': status,
      'category': category,
      'userId': userId,
      'source_location': sourceLocation,
      'average_rating': averageRating,
      'rating_count': ratingCount,
      'ratings': ratings,
      'notify': notify,
      'isMostSelling': isMostSelling,
      'carbon_footprint': carbonFootprint?.toJson(),
      'nutrition_info': nutritionInfo?.toJson(),
      'b2b_price_per_kg': b2bPricePerKg,
      'barcode_metadata': barcodeMetadata,
      'retailMarkupPercent': retailMarkupPercent,
      'average_co2_rating': averageCo2Rating,
      'co2_rating_count': co2RatingCount,
      'expiryDate': expiryDate?.toIso8601String(),
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      '__v': v,
    };
  }
}
