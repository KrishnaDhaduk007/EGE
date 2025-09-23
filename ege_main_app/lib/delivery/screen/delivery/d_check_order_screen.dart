import 'package:ege_main_app/customer/states/cancel_order_screen.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_map_preview_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/delivery/controller/delivery/delivery_controller.dart';
import 'package:ege_main_app/delivery/screen/delivery/d_delivery_screen.dart';
import 'package:ege_main_app/delivery/widgets/d_delivery_review_sheet.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/widgets/common_swipe/common_swipe_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

class OrderCheckScreen extends StatelessWidget {
  final bool isStartDelivery;

  OrderCheckScreen({super.key,this.isStartDelivery = false});
   final pickup = LatLng(48.8584, 2.2945);

  final DeliveryController deliveryController = Get.put(DeliveryController());
  final TextEditingController _writeReviewController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _mapPreview(context),
          _backArrowButton(),
          if(isStartDelivery)
          _reachTime(),
          /// Temp
          _orderDeliveredButton(),
          isStartDelivery ? _swipeToSStartDeliveryButton() : _collectAcceptDeliveryButton(),
        ],
      ),
    );
  }

  Widget _mapPreview(BuildContext context) {
    return MapPreviewCard(
      latitude: pickup.latitude,
      longitude: pickup.longitude,
      markerLabel: "Pickup",
      height: MediaQuery.of(context).size.height,
      borderRadius: 0,
    );
  }

  Widget _backArrowButton() {
    return Positioned(
      top: 50.h,
      left: 16.w,
      child: CircleAvatar(
        backgroundColor: AppColors.pinkMagenta,
        child: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.backGroundColor),
          onPressed: () {
            Get.back();
          },
        ),
      ),
    );
  }

  Widget _reachTime() {
    return Positioned(
      top: 110.h,
      left: 20.w,
      right: 20.w,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingMedium - 4, horizontal: AppDimensions.paddingMedium),
        decoration: BoxDecoration(
          color: AppColors.backGroundColor,
          borderRadius: BorderRadius.circular(14.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4.r,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
                padding: EdgeInsets.all(14.r),
                decoration: BoxDecoration(color: AppColors.lightXXGray, shape: BoxShape.circle),
                child: getSvgImage("delivery-boy.svg")),
            Spacing.width(12),
            CommonText(
              text: 'Reach in 10 minutes',
              fontSize: AppDimensions.fontSmall,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
            ),
            Spacer(),
            Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(color: AppColors.buttonColor, shape: BoxShape.circle),
                child: getSvgImage("call.svg",color: AppColors.backGroundColor,height: 20.h)),
          ],
        ),
      ),
    );
  }

  Widget _collectAcceptDeliveryButton() {
    return Positioned(
      bottom: 25.h,
      left: 20.w,
      right: 20.w,
      child: CommonButton(
        width: double.infinity,
        text: 'Collect & Accept Delivery',
        backgroundColor: AppColors.pinkMagenta,
        textColor: AppColors.backGroundColor,
        onPressed: () {
          Get.offAll(() => DeliveryScreen(isStartDelivery: true));
          },
      ),
    );
  }

  Widget _swipeToSStartDeliveryButton() {
    return Positioned(
      bottom: 25.h,
      left: 20.w,
      right: 20.w,
      child: SwipeToStartButton(
        onSwipe: () {
          Get.to(() => CancelOrderScreen(isCancelOrderDialog: false));
          },
      ),
    );
  }

  Widget _orderDeliveredButton() {
    return Positioned(
      bottom: 100.h,
      left: 20.w,
      right: 20.w,
      child: CommonButton(
        width: double.infinity,
        text: 'Order Delivered',
        backgroundColor: AppColors.pinkMagenta,
        textColor: AppColors.backGroundColor,
        onPressed: () {
          _writeReviewController.clear();
          showModalBottomSheet(
            context: Get.context!,
            isScrollControlled: true,
            backgroundColor: AppColors.backGroundColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
            ),
            builder: (context) => Obx(() {
              return DeliveryReviewSheet(
                isReviewLoading: deliveryController.isReviewLoading.value,
                writeReviewController: _writeReviewController,
                reviewOnPressed: (photo, reviewText) {
                  if (reviewText.isEmpty) {
                    Constant().showCommonSnackBar(message: "Please write a review before submitting", isError: true);
                    return;
                  }

                  final orderId = "68c8361f8f92c4aa8bd08f6a";

                  deliveryController.submitDeliveryReview(orderId: orderId, review: reviewText, photo: photo);
                },
              );
            },),
          );
        },
      ),
    );
  }
}


