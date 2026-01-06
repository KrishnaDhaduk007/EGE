// // // class GetProfileModel {
// // //   final String id;
// // //   final String userId;
// // //   final String firstName;
// // //   final String lastName;
// // //   final String sellingStatus;
// // //   final List<String> heardFrom;
// // //   final String incomeRange;
// // //   final String industry;
// // //   final List<GetAddressModel> addresses;
// // //
// // //   GetProfileModel({
// // //     required this.id,
// // //     required this.userId,
// // //     required this.firstName,
// // //     required this.lastName,
// // //     required this.sellingStatus,
// // //     required this.heardFrom,
// // //     required this.incomeRange,
// // //     required this.industry,
// // //     required this.addresses,
// // //   });
// // //
// // //   factory GetProfileModel.fromJson(Map<String, dynamic> json) {
// // //     return GetProfileModel(
// // //       id: json["_id"],
// // //       userId: json["userId"],
// // //       firstName: json["firstName"],
// // //       lastName: json["lastName"],
// // //       sellingStatus: json["sellingStatus"],
// // //       heardFrom: List<String>.from(json["heardFrom"] ?? []),
// // //       incomeRange: json["incomeRange"],
// // //       industry: json["industry"],
// // //       addresses: (json["addresses"] as List<dynamic>).map((e) => GetAddressModel.fromJson(e)).toList(),
// // //     );
// // //   }
// // // }
// // //
// // // class GetAddressModel {
// // //   final String address;
// // //   final String city;
// // //   final String province;
// // //   final String postalCode;
// // //   final String country;
// // //
// // //   GetAddressModel({
// // //     required this.address,
// // //     required this.city,
// // //     required this.province,
// // //     required this.postalCode,
// // //     required this.country,
// // //   });
// // //
// // //   factory GetAddressModel.fromJson(Map<String, dynamic> json) {
// // //     return GetAddressModel(
// // //       address: json["address"],
// // //       city: json["city"],
// // //       province: json["province"],
// // //       postalCode: json["postalCode"],
// // //       country: json["country"],
// // //     );
// // //   }
// // // }
// // class GetProfileModel {
// //   final String id;
// //   final String userId;
// //   final String firstName;
// //   final String lastName;
// //   final String sellingStatus;
// //   final List<String> heardFrom;
// //   final String incomeRange;
// //   final String industry;
// //   final List<GetAddressModel> addresses;
// //
// //   GetProfileModel({
// //     required this.id,
// //     required this.userId,
// //     required this.firstName,
// //     required this.lastName,
// //     required this.sellingStatus,
// //     required this.heardFrom,
// //     required this.incomeRange,
// //     required this.industry,
// //     required this.addresses,
// //   });
// //
// //   factory GetProfileModel.fromJson(Map<String, dynamic> json) {
// //     return GetProfileModel(
// //       id: json["_id"] ?? '',
// //       userId: json["userId"] ?? '',
// //       firstName: json["firstName"] ?? '',
// //       lastName: json["lastName"] ?? '',
// //       sellingStatus: json["sellingStatus"] ?? '',
// //       heardFrom: List<String>.from(json["heardFrom"] ?? []),
// //       incomeRange: json["incomeRange"] ?? '',
// //       industry: json["industry"] ?? '',
// //       addresses: (json["addresses"] as List<dynamic>? ?? [])
// //           .map((e) => GetAddressModel.fromJson(e))
// //           .toList(),
// //     );
// //   }
// // }
// //
// // class GetAddressModel {
// //   final String address;
// //   final String city;
// //   final String province;
// //   final String postalCode;
// //   final String country;
// //
// //   GetAddressModel({
// //     required this.address,
// //     required this.city,
// //     required this.province,
// //     required this.postalCode,
// //     required this.country,
// //   });
// //
// //   factory GetAddressModel.fromJson(Map<String, dynamic> json) {
// //     return GetAddressModel(
// //       address: json["address"] ?? '',
// //       city: json["city"] ?? '',
// //       province: json["province"] ?? '',
// //       postalCode: json["postalCode"] ?? '',
// //       country: json["country"] ?? '',
// //     );
// //   }
// // }
// // class GetProfileModel {
// //   final String id;
// //   final String userId;
// //   final String firstName;
// //   final String lastName;
// //   final String sellingStatus;
// //   final List<String> heardFrom;
// //   final String incomeRange;
// //   final String industry;
// //
// //   // New top-level address fields
// //   final List<GetAddressModel> addresses;
// //   final String city;
// //   final String province;
// //   final String postalCode;
// //   final String country;
// //
// //   GetProfileModel({
// //     required this.id,
// //     required this.userId,
// //     required this.firstName,
// //     required this.lastName,
// //     required this.sellingStatus,
// //     required this.heardFrom,
// //     required this.incomeRange,
// //     required this.industry,
// //     required this.addresses,
// //     required this.city,
// //     required this.province,
// //     required this.postalCode,
// //     required this.country,
// //   });
// //
// //   factory GetProfileModel.fromJson(Map<String, dynamic> json) {
// //     return GetProfileModel(
// //       id: json["_id"] ?? '',
// //       userId: json["userId"] ?? '',
// //       firstName: json["firstName"] ?? '',
// //       lastName: json["lastName"] ?? '',
// //       sellingStatus: json["sellingStatus"] ?? '',
// //       heardFrom: List<String>.from(json["heardFrom"] ?? []),
// //       incomeRange: json["incomeRange"] ?? '',
// //       industry: json["industry"] ?? '',
// //       addresses: (json["addresses"] as List<dynamic>? ?? []).map((e) => GetAddressModel.fromJson(e)).toList(),
// //       city: json["city"] ?? '',
// //       province: json["province"] ?? '',
// //       postalCode: json["postalCode"] ?? '',
// //       country: json["country"] ?? '',
// //     );
// //   }
// // }
// //
// // class GetAddressModel {
// //   final String address;
// //   final String city;
// //   final String province;
// //   final String postalCode;
// //   final String country;
// //
// //   GetAddressModel({
// //     required this.address,
// //     required this.city,
// //     required this.province,
// //     required this.postalCode,
// //     required this.country,
// //   });
// //
// //   factory GetAddressModel.fromJson(Map<String, dynamic> json) {
// //     return GetAddressModel(
// //       address: json["address"] ?? '',
// //       city: json["city"] ?? '',
// //       province: json["province"] ?? '',
// //       postalCode: json["postalCode"] ?? '',
// //       country: json["country"] ?? '',
// //     );
// //   }
// // }
// // class GetProfileModel {
// //   final String id;
// //   final String userId;
// //   final String firstName;
// //   final String lastName;
// //   final String sellingStatus;
// //   final List<String> heardFrom;
// //   final String incomeRange;
// //   final String industry;
// //   final List<GetAddressModel> addresses;
// //
// //   GetProfileModel({
// //     required this.id,
// //     required this.userId,
// //     required this.firstName,
// //     required this.lastName,
// //     required this.sellingStatus,
// //     required this.heardFrom,
// //     required this.incomeRange,
// //     required this.industry,
// //     required this.addresses,
// //   });
// //
// //   factory GetProfileModel.fromJson(Map<String, dynamic> json) {
// //     return GetProfileModel(
// //       id: json["_id"],
// //       userId: json["userId"],
// //       firstName: json["firstName"],
// //       lastName: json["lastName"],
// //       sellingStatus: json["sellingStatus"],
// //       heardFrom: List<String>.from(json["heardFrom"] ?? []),
// //       incomeRange: json["incomeRange"],
// //       industry: json["industry"],
// //       addresses: (json["addresses"] as List<dynamic>).map((e) => GetAddressModel.fromJson(e)).toList(),
// //     );
// //   }
// // }
// //
// // class GetAddressModel {
// //   final String address;
// //   final String city;
// //   final String province;
// //   final String postalCode;
// //   final String country;
// //
// //   GetAddressModel({
// //     required this.address,
// //     required this.city,
// //     required this.province,
// //     required this.postalCode,
// //     required this.country,
// //   });
// //
// //   factory GetAddressModel.fromJson(Map<String, dynamic> json) {
// //     return GetAddressModel(
// //       address: json["address"],
// //       city: json["city"],
// //       province: json["province"],
// //       postalCode: json["postalCode"],
// //       country: json["country"],
// //     );
// //   }
// // }
// class GetProfileModel {
//   final String id;
//   final UserModel user;
//   final String firstName;
//   final String lastName;
//   final String mobile;
//   final String sellingStatus;
//   final List<String> heardFrom;
//   final String incomeRange;
//   final String industry;
//   final String city;
//   final String province;
//   final String postalCode;
//   final String country;
//   final String address;
//   final List<GetAddressModel> addresses;
//
//   GetProfileModel({
//     required this.id,
//     required this.user,
//     required this.firstName,
//     required this.lastName,
//     required this.mobile,
//     required this.sellingStatus,
//     required this.heardFrom,
//     required this.incomeRange,
//     required this.industry,
//     required this.city,
//     required this.province,
//     required this.postalCode,
//     required this.country,
//     required this.address,
//     required this.addresses,
//   });
//
//   factory GetProfileModel.fromJson(Map<String, dynamic> json) {
//     return GetProfileModel(
//       id: json["_id"] ?? '',
//       user: UserModel.fromJson(json["userId"] ?? {}),
//       firstName: json["firstName"] ?? '',
//       lastName: json["lastName"] ?? '',
//       mobile: json["mobile"] ?? '',
//       sellingStatus: json["sellingStatus"] ?? '',
//       heardFrom: List<String>.from(json["heardFrom"] ?? []),
//       incomeRange: json["incomeRange"] ?? '',
//       industry: json["industry"] ?? '',
//       city: json["city"] ?? '',
//       province: json["province"] ?? '',
//       postalCode: json["postalCode"] ?? '',
//       country: json["country"] ?? '',
//       address: json["address"] ?? '',
//       addresses: (json["addresses"] as List<dynamic>? ?? []).map((e) => GetAddressModel.fromJson(e)).toList(),
//     );
//   }
// }
//
// class UserModel {
//   final String id;
//   final String firstName;
//   final String lastName;
//   final String mobile;
//   final String password;
//   final String role;
//   final String availability;
//   final String farmerApprovalStatus;
//   final int dailyDeliveryCapacity;
//   final String? language;
//   final String referralCode;
//   final String? referredBy;
//   final int referralEarnings;
//   final String status;
//   final DateTime createdAt;
//   final DateTime updatedAt;
//
//   UserModel({
//     required this.id,
//     required this.firstName,
//     required this.lastName,
//     required this.mobile,
//     required this.password,
//     required this.role,
//     required this.availability,
//     required this.farmerApprovalStatus,
//     required this.dailyDeliveryCapacity,
//     this.language,
//     required this.referralCode,
//     this.referredBy,
//     required this.referralEarnings,
//     required this.status,
//     required this.createdAt,
//     required this.updatedAt,
//   });
//
//   factory UserModel.fromJson(Map<String, dynamic> json) {
//     return UserModel(
//       id: json["_id"] ?? '',
//       firstName: json["firstName"] ?? '',
//       lastName: json["lastName"] ?? '',
//       mobile: json["mobile"] ?? '',
//       password: json["password"] ?? '',
//       role: json["role"] ?? '',
//       availability: json["availability"] ?? '',
//       farmerApprovalStatus: json["farmerApprovalStatus"] ?? '',
//       dailyDeliveryCapacity: json["dailyDeliveryCapacity"] ?? 0,
//       language: json["language"],
//       referralCode: json["referralCode"] ?? '',
//       referredBy: json["referredBy"],
//       referralEarnings: json["referralEarnings"] ?? 0,
//       status: json["status"] ?? '',
//       createdAt: DateTime.parse(json["createdAt"] ?? DateTime.now().toIso8601String()),
//       updatedAt: DateTime.parse(json["updatedAt"] ?? DateTime.now().toIso8601String()),
//     );
//   }
// }
//
// class GetAddressModel {
//   final String address;
//   final String city;
//   final String province;
//   final String postalCode;
//   final String country;
//
//   GetAddressModel({
//     required this.address,
//     required this.city,
//     required this.province,
//     required this.postalCode,
//     required this.country,
//   });
//
//   factory GetAddressModel.fromJson(Map<String, dynamic> json) {
//     return GetAddressModel(
//       address: json["address"] ?? '',
//       city: json["city"] ?? '',
//       province: json["province"] ?? '',
//       postalCode: json["postalCode"] ?? '',
//       country: json["country"] ?? '',
//     );
//   }
// }
class GetProfileModel {
  final String id;
  final String firstName;
  final String lastName;
  final String mobile;
  final String? email;
  final String password;
  final String? profileImage;
  final String? governmentIdImage;
  final String platform;
  final String role;
  final String availability;
  final String farmerApprovalStatus;
  final int dailyDeliveryCapacity;
  final String? language;
  final String referralCode;
  final String? referredBy;
  final int referralEarnings;
  final String status;
  final List<String> heardFrom;
  final dynamic profileRating;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isVerified;
  final String incomeRange;
  final String industry;
  final String sellingStatus;
  final String city;
  final String province;
  final String postalCode;
  final String country;
  final int v;
  final List<dynamic> addresses;
  final String? address;
  final List<dynamic> bankAccounts;
  final List<String> vehicles;
  final String? customerType;

  GetProfileModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.mobile,
    this.email,
    required this.password,
    this.profileImage,
    this.governmentIdImage,
    required this.platform,
    required this.role,
    required this.availability,
    required this.farmerApprovalStatus,
    required this.dailyDeliveryCapacity,
    this.language,
    required this.referralCode,
    this.referredBy,
    required this.referralEarnings,
    required this.status,
    required this.heardFrom,
    required this.profileRating,
    required this.createdAt,
    required this.updatedAt,
    required this.isVerified,
    required this.incomeRange,
    required this.industry,
    required this.sellingStatus,
    required this.city,
    required this.province,
    required this.postalCode,
    required this.country,
    required this.v,
    this.addresses = const [],
    this.address,
    this.bankAccounts = const [],
    this.vehicles = const [],
    this.customerType,
  });

  factory GetProfileModel.fromJson(Map<String, dynamic> json) {
    return GetProfileModel(
      id: json["_id"] ?? '',
      firstName: json["firstName"] ?? '',
      lastName: json["lastName"] ?? '',
      mobile: json["mobile"] ?? '',
      email: json["email"],
      password: json["password"] ?? '',
      profileImage: json["profileImage"],
      governmentIdImage: json["governmentIdImage"],
      platform: json["platform"] ?? '',
      role: json["role"] ?? '',
      availability: json["availability"] ?? '',
      farmerApprovalStatus: json["farmerApprovalStatus"] ?? '',
      dailyDeliveryCapacity: json["dailyDeliveryCapacity"] ?? 0,
      language: json["language"],
      referralCode: json["referralCode"] ?? '',
      referredBy: json["referredBy"],
      referralEarnings: json["referralEarnings"] ?? 0,
      status: json["status"] ?? '',
      heardFrom: List<String>.from(json["heardFrom"] ?? []),
      // profileRating: json["profileRating"] ?? 0,
      profileRating: (json['profileRating'] != null) ? double.tryParse(json['profileRating'].toString()) ?? 0.0 : 0.0,
      createdAt: DateTime.parse(json["createdAt"] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json["updatedAt"] ?? DateTime.now().toIso8601String()),
      isVerified: json["isVerified"] ?? false,
      incomeRange: json["incomeRange"] ?? '',
      industry: json["industry"] ?? '',
      sellingStatus: json["sellingStatus"] ?? '',
      city: json["city"] ?? '',
      province: json["province"] ?? '',
      postalCode: json["postalCode"] ?? '',
      country: json["country"] ?? '',
      v: json["__v"] ?? 0,
      addresses: json["addresses"] ?? [],
      address: json["address"],
      bankAccounts: json["bankAccounts"] ?? [],
      vehicles: List<String>.from(json["vehicles"] ?? []),
      customerType: json["customerType"],
    );
  }
}
