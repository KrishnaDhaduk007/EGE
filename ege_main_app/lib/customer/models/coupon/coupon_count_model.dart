import 'dart:convert';

CouponCount couponCountFromJson(String str) => CouponCount.fromJson(json.decode(str));

String couponCountToJson(CouponCount data) => json.encode(data.toJson());

class CouponCount {
  bool? success;
  int? count;

  CouponCount({
    this.success,
    this.count,
  });

  factory CouponCount.fromJson(Map<String, dynamic> json) => CouponCount(
    success: json["success"],
    count: json["count"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "count": count,
  };
}
