import 'dart:convert';

LiveTrackingDataModel liveTrackingDataModelFromJson(String str) => LiveTrackingDataModel.fromJson(json.decode(str));

String liveTrackingDataModelToJson(LiveTrackingDataModel data) => json.encode(data.toJson());

class LiveTrackingDataModel {
  DeliveryPartnerLocation? deliveryPartnerLocation;
  dynamic customerLocation;
  String orderStatus;
  String trackingStatus;

  LiveTrackingDataModel({
    required this.deliveryPartnerLocation,
    required this.customerLocation,
    required this.orderStatus,
    required this.trackingStatus,
  });

  factory LiveTrackingDataModel.fromJson(Map<String, dynamic> json) => LiveTrackingDataModel(
    deliveryPartnerLocation: json["deliveryPartnerLocation"] != null 
        ? DeliveryPartnerLocation.fromJson(json["deliveryPartnerLocation"]) 
        : null,
    customerLocation: json["customerLocation"],
    orderStatus: json["orderStatus"] ?? "",
    trackingStatus: json["trackingStatus"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "deliveryPartnerLocation": deliveryPartnerLocation?.toJson(),
    "customerLocation": customerLocation,
    "orderStatus": orderStatus,
    "trackingStatus": trackingStatus,
  };
}

class DeliveryPartnerLocation {
  dynamic latitude;
  dynamic longitude;
  dynamic address;
  String source;

  DeliveryPartnerLocation({
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.source,
  });

  factory DeliveryPartnerLocation.fromJson(Map<String, dynamic> json) => DeliveryPartnerLocation(
    latitude: json["latitude"],
    longitude: json["longitude"],
    address: json["address"],
    source: json["source"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "latitude": latitude,
    "longitude": longitude,
    "address": address,
    "source": source,
  };
}
