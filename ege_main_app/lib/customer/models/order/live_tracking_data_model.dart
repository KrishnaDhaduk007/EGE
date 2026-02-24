import 'dart:convert';

LiveTrackingDataModel liveTrackingDataModelFromJson(String str) => LiveTrackingDataModel.fromJson(json.decode(str));

String liveTrackingDataModelToJson(LiveTrackingDataModel data) => json.encode(data.toJson());

class LiveTrackingDataModel {
  DeliveryPartnerLocation deliveryPartnerLocation;
  dynamic customerLocation;

  LiveTrackingDataModel({
    required this.deliveryPartnerLocation,
    required this.customerLocation,
  });

  factory LiveTrackingDataModel.fromJson(Map<String, dynamic> json) => LiveTrackingDataModel(
    deliveryPartnerLocation: DeliveryPartnerLocation.fromJson(json["deliveryPartnerLocation"]),
    customerLocation: json["customerLocation"],
  );

  Map<String, dynamic> toJson() => {
    "deliveryPartnerLocation": deliveryPartnerLocation.toJson(),
    "customerLocation": customerLocation,
  };
}

class DeliveryPartnerLocation {
  dynamic latitude;
  dynamic longitude;
  dynamic address;

  DeliveryPartnerLocation({
    required this.latitude,
    required this.longitude,
    required this.address,
  });

  factory DeliveryPartnerLocation.fromJson(Map<String, dynamic> json) => DeliveryPartnerLocation(
    latitude: json["latitude"],
    longitude: json["longitude"],
    address: json["address"],
  );

  Map<String, dynamic> toJson() => {
    "latitude": latitude,
    "longitude": longitude,
    "address": address,
  };
}
