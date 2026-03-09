import 'package:ege_main_app/customer/models/subscription/subscription_plans_model.dart';

import '../home/carbonfoot_print.dart';
import '../home/nutrition_info_model.dart';

class SingleSubscriptionModel {
  final MySubscriptionModel? subscription;

  SingleSubscriptionModel({
    this.subscription,
  });

  factory SingleSubscriptionModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return SingleSubscriptionModel();

    return SingleSubscriptionModel(
      subscription: MySubscriptionModel.fromJson(json['subscription'] as Map<String, dynamic>?),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subscription': subscription?.toJson(),
    };
  }
}

class MySubscriptionsResponseModel {
  final int? count;
  final List<MySubscriptionModel>? subscriptions;

  MySubscriptionsResponseModel({
    this.count,
    this.subscriptions,
  });

  factory MySubscriptionsResponseModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return MySubscriptionsResponseModel();

    return MySubscriptionsResponseModel(
      count: json['count'] as int?,
      subscriptions: (json['subscriptions'] as List?)
          ?.map((e) => MySubscriptionModel.fromJson(e as Map<String, dynamic>?))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'count': count,
      'subscriptions': subscriptions?.map((e) => e.toJson()).toList(),
    };
  }
}

class MySubscriptionModel {
  final String? id;
  final String? user;
  final MySubscriptionPlanModel? subscriptionPlan;
  final String? status;
  final DateTime? startDate;
  final DateTime? endDate;
  final DateTime? nextDeliveryDate;
  final DateTime? lastDeliveryDate;
  final String? deliveryAddress;
  final String? pincode;
  final String? customerContactNumber;
  final String? alternateContactNumber;
  final String? deliveryInstructions;
  final String? preferredDeliveryTime;
  final String? paymentStatus;
  final String? paymentMethod;
  final double? totalAmount;
  final double? amountPaid;
  final int? deliveryCount;
  final int? totalDeliveries;
  final bool? isPaused;
  final DateTime? pausedAt;
  final DateTime? cancelledAt;
  final String? cancellationReason;
  final bool? autoRenew;
  final int? renewalAttempts;
  final String? notes;
  final String? lastModifiedBy;
  final List<dynamic>? deliveryHistory;
  final List<dynamic>? pauseHistory;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;
  final bool? isActiveAndNotPaused;
  final bool? isExpiringSoon;
  final double? progressPercentage;
  final PlanSnapshotModel? planSnapshot;
  final NotificationPreferencesModel? notificationPreferences;

  MySubscriptionModel({
    this.id,
    this.user,
    this.subscriptionPlan,
    this.status,
    this.startDate,
    this.endDate,
    this.nextDeliveryDate,
    this.lastDeliveryDate,
    this.deliveryAddress,
    this.pincode,
    this.customerContactNumber,
    this.alternateContactNumber,
    this.deliveryInstructions,
    this.preferredDeliveryTime,
    this.paymentStatus,
    this.paymentMethod,
    this.totalAmount,
    this.amountPaid,
    this.deliveryCount,
    this.totalDeliveries,
    this.isPaused,
    this.pausedAt,
    this.cancelledAt,
    this.cancellationReason,
    this.autoRenew,
    this.renewalAttempts,
    this.notes,
    this.lastModifiedBy,
    this.deliveryHistory,
    this.pauseHistory,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.isActiveAndNotPaused,
    this.isExpiringSoon,
    this.progressPercentage,
    this.planSnapshot,
    this.notificationPreferences,
  });

  factory MySubscriptionModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return MySubscriptionModel();

    return MySubscriptionModel(
      id: json['_id'] as String? ?? json['id'] as String?,
      user: json['user'] as String?,
      subscriptionPlan: MySubscriptionPlanModel.fromJson(json['subscriptionPlan'] as Map<String, dynamic>?),
      status: json['status'] as String?,
      startDate: json['startDate'] != null ? DateTime.tryParse(json['startDate']) : null,
      endDate: json['endDate'] != null ? DateTime.tryParse(json['endDate']) : null,
      nextDeliveryDate: json['nextDeliveryDate'] != null ? DateTime.tryParse(json['nextDeliveryDate']) : null,
      lastDeliveryDate: json['lastDeliveryDate'] != null ? DateTime.tryParse(json['lastDeliveryDate']) : null,
      deliveryAddress: json['deliveryAddress'] as String?,
      pincode: json['pincode'] as String?,
      customerContactNumber: json['customerContactNumber'] as String?,
      alternateContactNumber: json['alternateContactNumber'] as String?,
      deliveryInstructions: json['deliveryInstructions'] as String?,
      preferredDeliveryTime: json['preferredDeliveryTime'] as String?,
      paymentStatus: json['paymentStatus'] as String?,
      paymentMethod: json['paymentMethod'] as String?,
      totalAmount: (json['totalAmount'] as num?)?.toDouble(),
      amountPaid: (json['amountPaid'] as num?)?.toDouble(),
      deliveryCount: json['deliveryCount'] as int?,
      totalDeliveries: json['totalDeliveries'] as int?,
      isPaused: json['isPaused'] as bool?,
      pausedAt: json['pausedAt'] != null ? DateTime.tryParse(json['pausedAt']) : null,
      cancelledAt: json['cancelledAt'] != null ? DateTime.tryParse(json['cancelledAt']) : null,
      cancellationReason: json['cancellationReason'] as String?,
      autoRenew: json['autoRenew'] as bool?,
      renewalAttempts: json['renewalAttempts'] as int?,
      notes: json['notes'] as String?,
      lastModifiedBy: json['lastModifiedBy'] as String?,
      deliveryHistory: json['deliveryHistory'] as List<dynamic>?,
      pauseHistory: json['pauseHistory'] as List<dynamic>?,
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt']) : null,
      v: json['__v'] as int?,
      isActiveAndNotPaused: json['isActiveAndNotPaused'] as bool?,
      isExpiringSoon: json['isExpiringSoon'] as bool?,
      progressPercentage: (json['progressPercentage'] as num?)?.toDouble(),
      planSnapshot: PlanSnapshotModel.fromJson(json['planSnapshot'] as Map<String, dynamic>?),
      notificationPreferences: NotificationPreferencesModel.fromJson(json['notificationPreferences'] as Map<String, dynamic>?),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': user,
      'subscriptionPlan': subscriptionPlan?.toJson(),
      'status': status,
      'startDate': startDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'nextDeliveryDate': nextDeliveryDate?.toIso8601String(),
      'lastDeliveryDate': lastDeliveryDate?.toIso8601String(),
      'deliveryAddress': deliveryAddress,
      'pincode': pincode,
      'customerContactNumber': customerContactNumber,
      'alternateContactNumber': alternateContactNumber,
      'deliveryInstructions': deliveryInstructions,
      'preferredDeliveryTime': preferredDeliveryTime,
      'paymentStatus': paymentStatus,
      'paymentMethod': paymentMethod,
      'totalAmount': totalAmount,
      'amountPaid': amountPaid,
      'deliveryCount': deliveryCount,
      'totalDeliveries': totalDeliveries,
      'isPaused': isPaused,
      'pausedAt': pausedAt?.toIso8601String(),
      'cancelledAt': cancelledAt?.toIso8601String(),
      'cancellationReason': cancellationReason,
      'autoRenew': autoRenew,
      'renewalAttempts': renewalAttempts,
      'notes': notes,
      'lastModifiedBy': lastModifiedBy,
      'deliveryHistory': deliveryHistory,
      'pauseHistory': pauseHistory,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      '__v': v,
      'isActiveAndNotPaused': isActiveAndNotPaused,
      'isExpiringSoon': isExpiringSoon,
      'progressPercentage': progressPercentage,
      'planSnapshot': planSnapshot?.toJson(),
      'notificationPreferences': notificationPreferences?.toJson(),
    };
  }
}

class MySubscriptionPlanModel {
  final String? id;
  final String? name;
  final String? description;
  final List<MySubscriptionPlanProductModel>? products;
  final double? totalPrice;
  final double? b2bTotalPrice;
  final String? interval;
  final int? duration;
  final String? durationType;
  final bool? isActive;
  final String? image;
  final String? category;
  final double? discount;
  final List<String>? features;
  final String? createdBy;
  final String? lastModifiedBy;
  final int? subscriberCount;
  final int? maxSubscribers;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;
  final bool? isAvailable;

  MySubscriptionPlanModel({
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
  });

  factory MySubscriptionPlanModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return MySubscriptionPlanModel();

    return MySubscriptionPlanModel(
      id: json['_id'] as String? ?? json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      products: (json['products'] as List?)
          ?.map((e) => MySubscriptionPlanProductModel.fromJson(e as Map<String, dynamic>?))
          .toList(),
      totalPrice: (json['totalPrice'] as num?)?.toDouble(),
      b2bTotalPrice: (json['b2bTotalPrice'] as num?)?.toDouble(),
      interval: json['interval'] as String?,
      duration: json['duration'] as int?,
      durationType: json['durationType'] as String?,
      isActive: json['isActive'] as bool?,
      image: json['image'] as String?,
      category: json['category'] as String?,
      discount: (json['discount'] as num?)?.toDouble(),
      features: (json['features'] as List?)?.map((e) => e.toString()).toList(),
      createdBy: json['createdBy'] as String?,
      lastModifiedBy: json['lastModifiedBy'] as String?,
      subscriberCount: json['subscriberCount'] as int?,
      maxSubscribers: json['maxSubscribers'] as int?,
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt']) : null,
      v: json['__v'] as int?,
      isAvailable: json['isAvailable'] as bool?,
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
    };
  }
}

class MySubscriptionPlanProductModel {
  final String? product;
  final int? quantity;
  final double? price;
  final String? id;

  MySubscriptionPlanProductModel({
    this.product,
    this.quantity,
    this.price,
    this.id,
  });

  factory MySubscriptionPlanProductModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return MySubscriptionPlanProductModel();

    return MySubscriptionPlanProductModel(
      product: json['product'] as String?,
      quantity: json['quantity'] as int?,
      price: (json['price'] as num?)?.toDouble(),
      id: json['_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': product,
      'quantity': quantity,
      'price': price,
      '_id': id,
    };
  }
}

class PlanSnapshotModel {
  final String? name;
  final String? description;
  final List<PlanSnapshotProductModel>? products;
  final double? totalPrice;
  final String? interval;
  final double? discount;

  PlanSnapshotModel({
    this.name,
    this.description,
    this.products,
    this.totalPrice,
    this.interval,
    this.discount,
  });

  factory PlanSnapshotModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return PlanSnapshotModel();

    return PlanSnapshotModel(
      name: json['name'] as String?,
      description: json['description'] as String?,
      products: (json['products'] as List?)
          ?.map((e) => PlanSnapshotProductModel.fromJson(e as Map<String, dynamic>?))
          .toList(),
      totalPrice: (json['totalPrice'] as num?)?.toDouble(),
      interval: json['interval'] as String?,
      discount: (json['discount'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'products': products?.map((e) => e.toJson()).toList(),
      'totalPrice': totalPrice,
      'interval': interval,
      'discount': discount,
    };
  }
}

class PlanSnapshotProductModel {
  final PlanSnapshotProductDetailModel? product;
  final int? quantity;
  final double? price;
  final String? id;

  PlanSnapshotProductModel({
    this.product,
    this.quantity,
    this.price,
    this.id,
  });

  factory PlanSnapshotProductModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return PlanSnapshotProductModel();

    return PlanSnapshotProductModel(
      product: PlanSnapshotProductDetailModel.fromJson(json['product'] as Map<String, dynamic>?),
      quantity: json['quantity'] as int?,
      price: (json['price'] as num?)?.toDouble(),
      id: json['_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': product?.toJson(),
      'quantity': quantity,
      'price': price,
      '_id': id,
    };
  }
}

class PlanSnapshotProductDetailModel {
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
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  PlanSnapshotProductDetailModel({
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
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory PlanSnapshotProductDetailModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return PlanSnapshotProductDetailModel();

    return PlanSnapshotProductDetailModel(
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
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      '__v': v,
    };
  }
}

class NotificationPreferencesModel {
  final bool? upcomingDelivery;
  final bool? deliveryCompleted;
  final bool? subscriptionExpiring;

  NotificationPreferencesModel({
    this.upcomingDelivery,
    this.deliveryCompleted,
    this.subscriptionExpiring,
  });

  factory NotificationPreferencesModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return NotificationPreferencesModel();

    return NotificationPreferencesModel(
      upcomingDelivery: json['upcomingDelivery'] as bool?,
      deliveryCompleted: json['deliveryCompleted'] as bool?,
      subscriptionExpiring: json['subscriptionExpiring'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'upcomingDelivery': upcomingDelivery,
      'deliveryCompleted': deliveryCompleted,
      'subscriptionExpiring': subscriptionExpiring,
    };
  }
}
