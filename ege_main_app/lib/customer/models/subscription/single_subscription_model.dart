
import 'package:ege_main_app/customer/models/subscription/my_subscriptions_model.dart';

class SingleSubscriptionModel {
  final MySubscriptionModel? subscription;

  SingleSubscriptionModel({
    this.subscription,
  });

  factory SingleSubscriptionModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return SingleSubscriptionModel();

    return SingleSubscriptionModel(
      subscription: MySubscriptionModel.fromJson(json['subscription'] as Map<String, dynamic>?),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subscription': subscription?.toJson(),
    };
  }
}
