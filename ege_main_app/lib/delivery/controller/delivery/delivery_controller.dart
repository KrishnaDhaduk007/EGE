import 'dart:convert';
import 'dart:io';
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/config/app_config.dart';
import 'package:ege_main_app/delivery/screen/home/delivery_home_screen.dart';
import 'package:ege_main_app/delivery/screen/delivery/delivery_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/home/customer_mobile_home_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/my_order_screen.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart' hide MultipartFile;
import 'package:dio/dio.dart';

import '../../../customer/models/order/live_tracking_data_model.dart';

class DeliveryController extends GetxController {
  RxBool isReviewLoading = false.obs;
  RxBool isLiveTrackingLoading = false.obs;

  var liveTrackingDelivery = Rx<LiveTrackingDataModel?>(null);


  void submitDeliveryReview({
    required String orderId,
    required String review,
    File? photo,
    String? sourceScreen,
  }) async {
    isReviewLoading(true);
    final fields = {
      ApiParams.review: review,
    };

    MultipartFile? photoMultipart;
    if (photo != null) {
      photoMultipart = await ApiClient().createMultipartFile(photo.path);
    }

    ApiClient().patchMultipartRequest(
      url: ApiConstant.orderReviewUrl(orderId),
      fields: fields,
      photo: photoMultipart,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isReviewLoading(false);
          final response = data as Map<String, dynamic>?;
          final message = response?['message'] ?? 'Operation successful';

          Constant().showCommonSnackBar(message: message);
          
            WidgetsBinding.instance.addPostFrameCallback((_) {

              if (AppConfig.appFlavor == AppFlavor.delivery) {
                  if (sourceScreen == ApiParams.deliveryHomeScreen) {
                    Get.offAll(() => DeliveryHomeScreen());
                  } else if (sourceScreen == ApiParams.deliverScreen) {
                    Get.offAll(() => DeliveryScreen());
                  } else {
                    Get.offAll(() => DeliveryHomeScreen());
                  }
              } else if (AppConfig.appFlavor == AppFlavor.customer) {
                  Get.offAll(() => CustomerMobileHomeScreen());
              }
            });
        },
        onErrorCallback: (message, code) {
          isReviewLoading(false);
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }


  void getLiveTrackingDelivery(String orderId) {
    isLiveTrackingLoading(true);


    ApiClient().getRequest(
      url: ApiConstant.getLiveTrackingUrl(orderId),
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          liveTrackingDelivery.value = LiveTrackingDataModel.fromJson(data as Map<String, dynamic>);
          print("liveTrackingDelivery ${jsonEncode(liveTrackingDelivery)}");
          isLiveTrackingLoading(false);
        },
        onErrorCallback: (message, statusCode) {
          isLiveTrackingLoading(false);
        },
      ),
    );
  }
}
