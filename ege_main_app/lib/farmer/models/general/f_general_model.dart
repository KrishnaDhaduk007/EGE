class GeneralSettingModel {
  final String id;
  final String userId;
  final String storeName;
  final String industry;
  final String storeCurrency;
  final String timezone;
  final String weightUnit;
  final String legalCompanyName;
  final StoreAddress storeAddress;

  GeneralSettingModel({
    required this.id,
    required this.userId,
    required this.storeName,
    required this.industry,
    required this.storeCurrency,
    required this.timezone,
    required this.weightUnit,
    required this.legalCompanyName,
    required this.storeAddress,
  });

  factory GeneralSettingModel.fromJson(Map<String, dynamic> json) {
    return GeneralSettingModel(
      id: json['_id'] ?? '',
      userId: json['userId'] ?? '',
      storeName: json['storeName'] ?? '',
      industry: json['industry'] ?? '',
      storeCurrency: json['storeCurrency'] ?? '',
      timezone: json['timezone'] ?? '',
      weightUnit: json['weightUnit'] ?? '',
      legalCompanyName: json['legalCompanyName'] ?? '',
      storeAddress: StoreAddress.fromJson(json['storeAddress'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'userId': userId,
      'storeName': storeName,
      'industry': industry,
      'storeCurrency': storeCurrency,
      'timezone': timezone,
      'weightUnit': weightUnit,
      'legalCompanyName': legalCompanyName,
      'storeAddress': storeAddress.toJson(),
    };
  }
}

class StoreAddress {
  final String city;
  final String address;
  final String country;
  final String postalCode;

  StoreAddress({
    required this.city,
    required this.address,
    required this.country,
    required this.postalCode,
  });

  factory StoreAddress.fromJson(Map<String, dynamic> json) {
    return StoreAddress(
      city: json['city'] ?? '',
      address: json['address'] ?? '',
      country: json['country'] ?? '',
      postalCode: json['postalCode'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'city': city,
      'address': address,
      'country': country,
      'postalCode': postalCode,
    };
  }
}
