import 'package:ege_main_app/customer/widgets/common_map_preview_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/delivery/controller/delivery/delivery_controller.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

class CustomerMobileLiveTrackingScreen extends StatefulWidget {
  const CustomerMobileLiveTrackingScreen({super.key, required this.orderId});
  final String orderId;

  @override
  State<CustomerMobileLiveTrackingScreen> createState() => _CustomerMobileLiveTrackingScreenState();
}

class _CustomerMobileLiveTrackingScreenState extends State<CustomerMobileLiveTrackingScreen> {
  final pickup = LatLng(48.8584, 2.2945);

  final DeliveryController deliveryController = Get.put(DeliveryController());
@override
  void initState() {
       deliveryController.getLiveTrackingDelivery(widget.orderId);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _mapPreview(context),
          _backArrowButton(),
          _reachTime(),
        ],
      ),
    );
  }

  Widget _mapPreview(BuildContext context) {
    return MapPreviewCard(
      latitude: pickup.latitude,
      longitude: pickup.longitude,
      markerLabel: AppTexts.pickup,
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
            Container(padding: EdgeInsets.all(14.r), decoration: BoxDecoration(color: AppColors.lightXXGray, shape: BoxShape.circle), child: getSvgImage("delivery-boy.svg")),
            Spacing.width(12),
            CommonText(
              text: AppTexts.arrivedInMinutes(10),
              // text: 'Arrived in 10 minutes',
              fontSize: AppDimensions.fontSmall - 2,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
            ),
            // Spacer(),
            // Container(
            //     padding: EdgeInsets.all(10.r),
            //     decoration: BoxDecoration(color: AppColors.buttonColor, borderRadius: BorderRadius.circular(10.r)),
            //     child: CommonText(
            //       text: AppTexts.orderStatus,
            //       color: AppColors.backGroundColor,
            //       fontSize: AppDimensions.fontSmall - 4,
            //       fontWeight: AppFontWeights.extraBold,
            //     )),
          ],
        ),
      ),
    );
  }
}
