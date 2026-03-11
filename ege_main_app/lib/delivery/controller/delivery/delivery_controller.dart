import 'dart:convert';
import 'dart:io';
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/utils/constant.dart';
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
          if(Get.isOverlaysOpen )
            {
              Get.back(closeOverlays: true);
            }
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
