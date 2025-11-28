class GetAddressModel {
  final String id;
  final String userId;
  final String type;
  final String label;
  final String address;
  final String city;
  final String province;
  final String postalCode;
  final String country;
  final String phone;
  final double? latitude;
  final double? longitude;
  final DateTime createdAt;
  final DateTime updatedAt;

  GetAddressModel({
    required this.id,
    required this.userId,
    required this.type,
    required this.label,
    required this.address,
    required this.city,
    required this.province,
    required this.postalCode,
    required this.country,
    required this.phone,
    this.latitude,
    this.longitude,
    required this.createdAt,
    required this.updatedAt,
  });

  factory GetAddressModel.fromJson(Map<String, dynamic> json) {
    return GetAddressModel(
      id: json['_id'] ?? '',
      userId: json['userId'] ?? '',
      type: json['type'] ?? '',
      label: json['label'] ?? '',
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      province: json['province'] ?? '',
      postalCode: json['postalCode'] ?? '',
      country: json['country'] ?? '',
      phone: json['phone'] ?? '',
      latitude: json['latitude'] != null ? (json['latitude'] as num).toDouble() : null,
      longitude: json['longitude'] != null ? (json['longitude'] as num).toDouble() : null,
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime.now(),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : DateTime.now(),
    );
  }
}

class AddressListResponse {
  final List<GetAddressModel> addresses;

  AddressListResponse({required this.addresses});

  factory AddressListResponse.fromJson(Map<String, dynamic> json) {
    return AddressListResponse(addresses: (json['addresses'] as List).map((address) => GetAddressModel.fromJson(address)).toList(),);
  }
}
