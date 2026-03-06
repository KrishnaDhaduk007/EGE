class SubscribePlanRequestModel {
  final String? startDate;
  final String? endDate;
  final String? deliveryAddress;
  final String? pincode;
  final String? customerContactNumber;
  final String? alternateContactNumber;
  final String? deliveryInstructions;
  final String? preferredDeliveryTime;
  final String? paymentMethod;

  SubscribePlanRequestModel({
    this.startDate,
    this.endDate,
    this.deliveryAddress,
    this.pincode,
    this.customerContactNumber,
    this.alternateContactNumber,
    this.deliveryInstructions,
    this.preferredDeliveryTime,
    this.paymentMethod,
  });

  Map<String, dynamic> toJson() {
    return {
      'startDate': startDate,
      'endDate': endDate,
      'deliveryAddress': deliveryAddress,
      'pincode': pincode,
      'customerContactNumber': customerContactNumber,
      'alternateContactNumber': alternateContactNumber,
      'deliveryInstructions': deliveryInstructions,
      'preferredDeliveryTime': preferredDeliveryTime,
      'paymentMethod': paymentMethod,
    };
  }

  factory SubscribePlanRequestModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return SubscribePlanRequestModel();

    return SubscribePlanRequestModel(
      startDate: json['startDate'] as String?,
      endDate: json['endDate'] as String?,
      deliveryAddress: json['deliveryAddress'] as String?,
      pincode: json['pincode'] as String?,
      customerContactNumber: json['customerContactNumber'] as String?,
      alternateContactNumber: json['alternateContactNumber'] as String?,
      deliveryInstructions: json['deliveryInstructions'] as String?,
      preferredDeliveryTime: json['preferredDeliveryTime'] as String?,
      paymentMethod: json['paymentMethod'] as String?,
    );
  }
}