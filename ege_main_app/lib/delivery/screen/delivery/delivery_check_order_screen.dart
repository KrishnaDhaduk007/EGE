import 'package:ege_main_app/customer/states/cancel_order_screen.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/delivery/controller/delivery/delivery_controller.dart';
import 'package:ege_main_app/delivery/controller/home/delivery_home_controller.dart';
import 'package:ege_main_app/delivery/widgets/delivery_review_sheet.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_swipe/common_swipe_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'dart:math';

class OrderCheckScreen extends StatelessWidget {
  final bool isStartDelivery;
  final String? orderId;
  final double? deliveryLatitude;
  final double? deliveryLongitude;
  final LatLng? deliveryLocation;

  OrderCheckScreen({
    super.key,
    this.isStartDelivery = false,
    this.orderId,
    this.deliveryLatitude,
    this.deliveryLongitude,
    this.deliveryLocation,
  });

  final LatLng defaultPickup = const LatLng(21.229640, 72.8904008);
  final LatLng defaultDestination = const LatLng(21.2006491, 72.7979383);

  LatLng get pickupLocation {
    if (deliveryLocation != null) return deliveryLocation!;

    if (deliveryLatitude != null && deliveryLongitude != null) {
      return LatLng(deliveryLatitude!, deliveryLongitude!);
    }

    return defaultPickup;
  }

  final DeliveryController deliveryController = Get.put(DeliveryController());
  final DHomeController dHomeController = Get.find<DHomeController>();
  final TextEditingController _writeReviewController = TextEditingController();

  double _calculateBearing(LatLng start, LatLng end) {
    double lat1 = start.latitude * (pi / 180);
    double lon1 = start.longitude * (pi / 180);
    double lat2 = end.latitude * (pi / 180);
    double lon2 = end.longitude * (pi / 180);

    double dLon = lon2 - lon1;
    double y = sin(dLon) * cos(lat2);
    double x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(dLon);

    double bearing = atan2(y, x);
    bearing = bearing * (180 / pi);
    bearing = (bearing + 360) % 360;

    return bearing * (pi / 180);
  }

  @override
  Widget build(BuildContext context) {
    print("object====${{"deliveryLatitude====$deliveryLatitude" "deliveryLongitude====$deliveryLongitude"
    }}");
    return Scaffold(
      body: Stack(
        children: [
          _mapPreview(context),
          _backArrowButton(),
          if (isStartDelivery) _reachTime(),
          // /// Temp
          // _orderDeliveredButton(),
          isStartDelivery ? _swipeToSStartDeliveryButton() : _collectAcceptDeliveryButton(),
        ],
      ),
    );
  }

  Widget _mapPreview(BuildContext context) {
    final orderDetail = dHomeController.orderDetail.value?.order;
    final currentLocation = orderDetail?.currentLocation;
    final truckLocation = currentLocation?.latitude != null && currentLocation?.longitude != null ? LatLng(currentLocation!.latitude!, currentLocation.longitude!) : defaultDestination;

    return FlutterMap(
      options: MapOptions(
        initialCenter: LatLng((pickupLocation.latitude + defaultDestination.latitude) / 2, (pickupLocation.longitude + defaultDestination.longitude) / 2),
        initialZoom: 12.0,
        minZoom: 2.0,
        maxZoom: 18.0,
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.all,
        ),
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.ege_main_app',
        ),
        PolylineLayer(
          polylines: [
            Polyline(
              points: [pickupLocation, defaultDestination],
              strokeWidth: 4.0,
              color: AppColors.buttonColor,
            ),
          ],
        ),
        MarkerLayer(
          markers: [
            Marker(
              point: pickupLocation,
              width: 40.w,
              height: 40.h,
              child: Container(
                  decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.buttonColor),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(Icons.circle_sharp, color: AppColors.backGroundColor, size: 20.r),
                  )),
            ),
            Marker(
              point: truckLocation,
              width: 40.w,
              height: 40.h,
              child: SizedBox(
                width: 40.w,
                height: 40.h,
                child: Transform.rotate(
                  angle: _calculateBearing(truckLocation, defaultDestination),
                  child:  Image.asset("assets/images/delivery_marker.png"),
                  // child: Icon(Icons.local_shipping, color: Colors.red, size: 25.r),
                ),
              ),
            ),
            Marker(
              point: defaultDestination,
              width: 160.w,
              height: 160.h,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  // color: AppColors.pinkMagenta,
                  // border: Border.all(color: AppColors.backGroundColor, width: 2),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset("assets/images/delivery_marker.png"),
                  // child: Icon(Icons.location_on, color: AppColors.backGroundColor, size: 20.r),
                ),
              ),
            ),
          ],
        ),
        RichAttributionWidget(
          attributions: [
            TextSourceAttribution(
              'OpenStreetMap contributors',
              textStyle: TextStyle(fontSize: 8.sp, color: Colors.grey[600]),
            ),
          ],
        ),
      ],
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
            Container(padding: EdgeInsets.all(14.r), decoration: BoxDecoration(color: AppColors.lightXXGray, shape: BoxShape.circle), child: getSvgImage("delivery-boy.svg")),
            Spacing.width(12),
            CommonText(
              text: 'Reach in 10 minutes',
              fontSize: AppDimensions.fontSmall,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
            ),
            Spacer(),
            Container(padding: EdgeInsets.all(10.r), decoration: BoxDecoration(color: AppColors.buttonColor, shape: BoxShape.circle), child: getSvgImage("call.svg", color: AppColors.backGroundColor, height: 20.h)),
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
          if (orderId != null) {
            dHomeController.collectOrder(orderId: orderId!);
          } else {
            Constant().showCommonSnackBar(message: "Order ID not available", isError: true);
          }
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
            builder: (context) {
              return DeliveryReviewSheet(
                isReviewLoading: false,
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
            },
          );
        },
      ),
    );
  }
}
