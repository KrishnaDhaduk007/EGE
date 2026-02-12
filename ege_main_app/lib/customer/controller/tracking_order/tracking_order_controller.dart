import 'package:ege_main_app/customer/models/order_tracking_model.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';

class TrackingOrderController extends GetxController {
  Rx<OrderTrackingModel?> orderTrackingData = Rx<OrderTrackingModel?>(null);
  RxBool isTrackingLoading = false.obs;

  List<String> orderStatusImages = [ImagePath.receiptTextSvg, ImagePath.boxSvg, ImagePath.truckDeliverySvg, ImagePath.boxTickSvg];

  Color activeColor = Color(0xFFFF8C42);
  Color inactiveColor = Color(0xFFBDBDBD);
  Color activeBgColor = Color(0xFFFFF3E6);

  String formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = dateTime.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  String formatDate(DateTime dateTime) {
    return '${dateTime.day} ${getMonthName(dateTime.month)} ${dateTime.year}';
  }

  String getMonthName(int month) {
    const months = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
    return months[month - 1];
  }

  Color getDotColor(bool isCompleted, bool isActive) {
    if (isCompleted) return activeColor;
    if (isActive) return AppColors.backGroundColor;
    return AppColors.lightColor;
  }

  String formatTimestamp(String? timestamp) {
    if (timestamp == null || timestamp.isEmpty) {
      return AppTexts.processing;
    }

    try {
      final dateTime = DateTime.parse(timestamp);
      return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')} ${dateTime.hour >= 12 ? 'PM' : 'AM'}, ${dateTime.day} ${getMonthName(dateTime.month)} ${dateTime.year}';
    } catch (e) {
      return timestamp;
    }
  }

  @override
  void onInit() {
    print("data");
    super.onInit();
  }

  Future<void> getOrderTracking({String? orderId}) async {
    try {
      isTrackingLoading(true);

      await ApiClient().getRequest<Map<String, dynamic>>(
        url: ApiConstant.orderTrackingUrl("$orderId"),
        listener: CommonApiResponseListener<Map<String, dynamic>>(
          onSuccessCallback: (data) {
            orderTrackingData.value = OrderTrackingModel.fromJson(data);
            isTrackingLoading(false);
          },
          onErrorCallback: (message, statusCode) {
            isTrackingLoading(false);
          },
        ),
      );
    } catch (e) {
      isTrackingLoading(false);
    }
  }
}
