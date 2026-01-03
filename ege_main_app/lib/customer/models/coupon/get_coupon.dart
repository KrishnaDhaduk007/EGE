
import 'dart:convert';

GetCoupons getCouponsFromJson(String str) => GetCoupons.fromJson(json.decode(str));

String getCouponsToJson(GetCoupons data) => json.encode(data.toJson());

class GetCoupons {
  bool success;
  List<Coupon> coupons;

  GetCoupons({
    required this.success,
    required this.coupons,
  });

  factory GetCoupons.fromJson(Map<String, dynamic> json) => GetCoupons(
    success: json["success"],
    coupons: List<Coupon>.from(json["coupons"].map((x) => Coupon.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "coupons": List<dynamic>.from(coupons.map((x) => x.toJson())),
  };
}

class Coupon {
  String code;
  String description;
  String discountType;
  int discountValue;
  int minOrderAmount;
  int maxDiscountAmount;
  int userUsedCount;

  Coupon({
    required this.code,
    required this.description,
    required this.discountType,
    required this.discountValue,
    required this.minOrderAmount,
    required this.maxDiscountAmount,
    required this.userUsedCount,
  });

  factory Coupon.fromJson(Map<String, dynamic> json) => Coupon(
    code: json["code"],
    description: json["description"],
    discountType: json["discountType"],
    discountValue: json["discountValue"],
    minOrderAmount: json["minOrderAmount"],
    maxDiscountAmount: json["maxDiscountAmount"],
    userUsedCount: json["userUsedCount"],
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "description": description,
    "discountType": discountType,
    "discountValue": discountValue,
    "minOrderAmount": minOrderAmount,
    "maxDiscountAmount": maxDiscountAmount,
    "userUsedCount": userUsedCount,
  };
}
