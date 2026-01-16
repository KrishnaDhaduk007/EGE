import 'dart:convert';

GetCoupons getCouponsFromJson(String str) =>
    GetCoupons.fromJson(json.decode(str));

String getCouponsToJson(GetCoupons data) => json.encode(data.toJson());

class GetCoupons {
  bool? success;
  List<Coupon>? coupons;

  GetCoupons({
    this.success,
    this.coupons,
  });

  factory GetCoupons.fromJson(Map<String, dynamic> json) => GetCoupons(
    success: json["success"],
    coupons: json["coupons"] != null
        ? List<Coupon>.from(
        json["coupons"].map((x) => Coupon.fromJson(x)))
        : [],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "coupons": coupons != null
        ? List<dynamic>.from(coupons!.map((x) => x.toJson()))
        : [],
  };
}

class Coupon {
  String? id;
  String? code;
  String? description;
  String? discountType;
  int? discountValue;
  int? minOrderAmount;
  int? maxDiscountAmount;
  int? usageLimit;
  int? usedCount;
  int? userUsageLimit;
  String? validFrom;
  String? validUntil;
  bool? isActive;
  String? applicableFor;
  List<String>? applicableCategories;
  List<String>? applicableProducts;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? userUsedCount;

  Coupon({
    this.id,
    this.code,
    this.description,
    this.discountType,
    this.discountValue,
    this.minOrderAmount,
    this.maxDiscountAmount,
    this.usageLimit,
    this.usedCount,
    this.userUsageLimit,
    this.validFrom,
    this.validUntil,
    this.isActive,
    this.applicableFor,
    this.applicableCategories,
    this.applicableProducts,
    this.createdAt,
    this.updatedAt,
    this.userUsedCount,
  });

  factory Coupon.fromJson(Map<String, dynamic> json) => Coupon(
    id: json["_id"],
    code: json["code"],
    description: json["description"],
    discountType: json["discountType"],
    discountValue: json["discountValue"],
    minOrderAmount: json["minOrderAmount"],
    maxDiscountAmount: json["maxDiscountAmount"],
    usageLimit: json["usageLimit"],
    usedCount: json["usedCount"],
    userUsageLimit: json["userUsageLimit"],
    validFrom: json["validFrom"],
    validUntil: json["validUntil"],
    isActive: json["isActive"],
    applicableFor: json["applicableFor"],
    applicableCategories:
    json["applicableCategories"] != null
        ? List<String>.from(json["applicableCategories"])
        : [],
    applicableProducts:
    json["applicableProducts"] != null
        ? List<String>.from(json["applicableProducts"])
        : [],
    createdAt: json["createdAt"] != null
        ? DateTime.parse(json["createdAt"])
        : null,
    updatedAt: json["updatedAt"] != null
        ? DateTime.parse(json["updatedAt"])
        : null,
    userUsedCount: json["userUsedCount"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "code": code,
    "description": description,
    "discountType": discountType,
    "discountValue": discountValue,
    "minOrderAmount": minOrderAmount,
    "maxDiscountAmount": maxDiscountAmount,
    "usageLimit": usageLimit,
    "usedCount": usedCount,
    "userUsageLimit": userUsageLimit,
    "validFrom": validFrom,
    "validUntil": validUntil,
    "isActive": isActive,
    "applicableFor": applicableFor,
    "applicableCategories": applicableCategories ?? [],
    "applicableProducts": applicableProducts ?? [],
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "userUsedCount": userUsedCount,
  };
}
