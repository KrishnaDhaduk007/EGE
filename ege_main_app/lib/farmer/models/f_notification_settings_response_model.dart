// class NotificationSettingsResponse {
//   final NotificationSettings? notificationSettings;
//
//   NotificationSettingsResponse({this.notificationSettings});
//
//   factory NotificationSettingsResponse.fromJson(Map<String, dynamic> json) {
//     return NotificationSettingsResponse(
//       notificationSettings: json['notificationSettings'] != null
//           ? NotificationSettings.fromJson(json['notificationSettings'])
//           : null,
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'notificationSettings': notificationSettings?.toJson(),
//     };
//   }
// }
//
// class NotificationSettings {
//   String? id;
//   String? userId;
//   bool? orderConfirmation;
//   bool? orderEdited;
//   bool? orderInvoice;
//   bool? orderCancelled;
//   bool? orderRefund;
//   bool? paymentError;
//   bool? fulfillmentRequest;
//   bool? shippingConfirmation;
//   bool? shippingUpdate;
//   bool? localOrderOutForDelivery;
//   bool? localOrderDelivered;
//   bool? localOrderMissedDelivery;
//   String? createdAt;
//   String? updatedAt;
//   int? v;
//
//   NotificationSettings({
//     this.id,
//     this.userId,
//     this.orderConfirmation,
//     this.orderEdited,
//     this.orderInvoice,
//     this.orderCancelled,
//     this.orderRefund,
//     this.paymentError,
//     this.fulfillmentRequest,
//     this.shippingConfirmation,
//     this.shippingUpdate,
//     this.localOrderOutForDelivery,
//     this.localOrderDelivered,
//     this.localOrderMissedDelivery,
//     this.createdAt,
//     this.updatedAt,
//     this.v,
//   });
//
//   factory NotificationSettings.fromJson(Map<String, dynamic> json) {
//     return NotificationSettings(
//       id: json['_id'],
//       userId: json['userId'],
//       orderConfirmation: json['orderConfirmation'],
//       orderEdited: json['orderEdited'],
//       orderInvoice: json['orderInvoice'],
//       orderCancelled: json['orderCancelled'],
//       orderRefund: json['orderRefund'],
//       paymentError: json['paymentError'],
//       fulfillmentRequest: json['fulfillmentRequest'],
//       shippingConfirmation: json['shippingConfirmation'],
//       shippingUpdate: json['shippingUpdate'],
//       localOrderOutForDelivery: json['localOrderOutForDelivery'],
//       localOrderDelivered: json['localOrderDelivered'],
//       localOrderMissedDelivery: json['localOrderMissedDelivery'],
//       createdAt: json['createdAt'],
//       updatedAt: json['updatedAt'],
//       v: json['__v'],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       '_id': id,
//       'userId': userId,
//       'orderConfirmation': orderConfirmation,
//       'orderEdited': orderEdited,
//       'orderInvoice': orderInvoice,
//       'orderCancelled': orderCancelled,
//       'orderRefund': orderRefund,
//       'paymentError': paymentError,
//       'fulfillmentRequest': fulfillmentRequest,
//       'shippingConfirmation': shippingConfirmation,
//       'shippingUpdate': shippingUpdate,
//       'localOrderOutForDelivery': localOrderOutForDelivery,
//       'localOrderDelivered': localOrderDelivered,
//       'localOrderMissedDelivery': localOrderMissedDelivery,
//       'createdAt': createdAt,
//       'updatedAt': updatedAt,
//       '__v': v,
//     };
//   }
// }
class NotificationSettingsResponse {
  final NotificationSettings? notificationSettings;

  NotificationSettingsResponse({this.notificationSettings});

  factory NotificationSettingsResponse.fromJson(Map<String, dynamic> json) {
    return NotificationSettingsResponse(
      notificationSettings: json['notificationSettings'] != null
          ? NotificationSettings.fromJson(json['notificationSettings'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'notificationSettings': notificationSettings?.toJson(),
    };
  }
}

class NotificationSettings {
  NotificationItem? orderConfirmation;
  NotificationItem? orderEdited;
  NotificationItem? orderInvoice;
  NotificationItem? orderCancelled;
  NotificationItem? orderRefund;
  NotificationItem? paymentError;
  NotificationItem? fulfillmentRequest;
  NotificationItem? shippingConfirmation;
  NotificationItem? shippingUpdate;
  NotificationItem? localOrderOutForDelivery;
  NotificationItem? localOrderDelivered;
  NotificationItem? localOrderMissedDelivery;

  NotificationSettings({
    this.orderConfirmation,
    this.orderEdited,
    this.orderInvoice,
    this.orderCancelled,
    this.orderRefund,
    this.paymentError,
    this.fulfillmentRequest,
    this.shippingConfirmation,
    this.shippingUpdate,
    this.localOrderOutForDelivery,
    this.localOrderDelivered,
    this.localOrderMissedDelivery,
  });

  factory NotificationSettings.fromJson(Map<String, dynamic> json) {
    return NotificationSettings(
      orderConfirmation: json['orderConfirmation'] != null
          ? NotificationItem.fromJson(json['orderConfirmation'])
          : null,
      orderEdited: json['orderEdited'] != null
          ? NotificationItem.fromJson(json['orderEdited'])
          : null,
      orderInvoice: json['orderInvoice'] != null
          ? NotificationItem.fromJson(json['orderInvoice'])
          : null,
      orderCancelled: json['orderCancelled'] != null
          ? NotificationItem.fromJson(json['orderCancelled'])
          : null,
      orderRefund: json['orderRefund'] != null
          ? NotificationItem.fromJson(json['orderRefund'])
          : null,
      paymentError: json['paymentError'] != null
          ? NotificationItem.fromJson(json['paymentError'])
          : null,
      fulfillmentRequest: json['fulfillmentRequest'] != null
          ? NotificationItem.fromJson(json['fulfillmentRequest'])
          : null,
      shippingConfirmation: json['shippingConfirmation'] != null
          ? NotificationItem.fromJson(json['shippingConfirmation'])
          : null,
      shippingUpdate: json['shippingUpdate'] != null
          ? NotificationItem.fromJson(json['shippingUpdate'])
          : null,
      localOrderOutForDelivery: json['localOrderOutForDelivery'] != null
          ? NotificationItem.fromJson(json['localOrderOutForDelivery'])
          : null,
      localOrderDelivered: json['localOrderDelivered'] != null
          ? NotificationItem.fromJson(json['localOrderDelivered'])
          : null,
      localOrderMissedDelivery: json['localOrderMissedDelivery'] != null
          ? NotificationItem.fromJson(json['localOrderMissedDelivery'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderConfirmation': orderConfirmation?.toJson(),
      'orderEdited': orderEdited?.toJson(),
      'orderInvoice': orderInvoice?.toJson(),
      'orderCancelled': orderCancelled?.toJson(),
      'orderRefund': orderRefund?.toJson(),
      'paymentError': paymentError?.toJson(),
      'fulfillmentRequest': fulfillmentRequest?.toJson(),
      'shippingConfirmation': shippingConfirmation?.toJson(),
      'shippingUpdate': shippingUpdate?.toJson(),
      'localOrderOutForDelivery': localOrderOutForDelivery?.toJson(),
      'localOrderDelivered': localOrderDelivered?.toJson(),
      'localOrderMissedDelivery': localOrderMissedDelivery?.toJson(),
    };
  }
}

class NotificationItem {
  bool? enabled;
  String? message;

  NotificationItem({this.enabled, this.message});

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      enabled: json['enabled'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'enabled': enabled,
      'message': message,
    };
  }
}
