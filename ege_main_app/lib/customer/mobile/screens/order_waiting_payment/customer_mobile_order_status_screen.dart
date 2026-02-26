import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/controller/tracking_order/tracking_order_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/customer_mobile_live_tracking_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/order_invoice_screen.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerMobileOrderStatusScreen extends StatefulWidget {
  final String orderId;

  const CustomerMobileOrderStatusScreen({super.key, required this.orderId});

  @override
  State<CustomerMobileOrderStatusScreen> createState() => _CustomerMobileOrderStatusScreenState();
}

class _CustomerMobileOrderStatusScreenState extends State<CustomerMobileOrderStatusScreen> {
  final TrackingOrderController trackingOrderController = Get.put(TrackingOrderController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      trackingOrderController.getOrderTracking(orderId: widget.orderId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightXXGray,
      appBar: CommonAppBar(
        showGradient: true,
        backgroundColor: AppColors.lightXXGray,
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        actions: [
          PopupMenuButton<String>(
          color: AppColors.backGroundColor,
            icon: getSvgImage(ImagePath.menuIconSvg),
          onSelected: (String value) {
            if (value == ApiParams.invoice) {
              Get.to(OrderInvoiceScreen(orderId: widget.orderId));
            }
          },
          itemBuilder: (BuildContext context) => [
            PopupMenuItem<String>(
              value: ApiParams.invoice,
              child: Row(
                children: [
                  getSvgImage(ImagePath.receiptTextSvg,color: AppColors.buttonColor),
                  Spacing.width(10),
                  CommonText(
                    text: AppTexts.invoice,
                    fontSize: AppDimensions.fontMedium,
                    color: AppColors.buttonColor,
                    fontWeight: AppFontWeights.bold,
                  ),
                ],
              ),
            ),
          ],
        ),
        ],
        title: AppTexts.orderStatus,
      ),
      body: Stack(
        children: [
          Padding(
            padding: AppDimensions.paddingAllXMedium,
            child: Column(
              children: [
                Obx(() {
                  if (trackingOrderController.isTrackingLoading.value) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                          trackingOrderController.orderStatusImages.length,
                          (index) => Container(
                                width: 64.w,
                                height: 64.h,
                                decoration: BoxDecoration(color: AppColors.lightPick, shape: BoxShape.circle),
                                child: Padding(
                                  padding: EdgeInsets.all(14.0.r),
                                  child: getSvgImage(trackingOrderController.orderStatusImages[index], color: AppColors.darkGray),
                                ),
                              )),
                    );
                  }

                  final timeline =
                      trackingOrderController.orderTrackingData.value?.timeline ?? [];

                  final firstIncompleteIndex =
                  timeline.indexWhere((element) => !element.completed);

                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      trackingOrderController.orderStatusImages.length,
                          (index) {
                        final isCompleted =
                        timeline.length > index ? timeline[index].completed : false;

                        final isActive =
                            index == firstIncompleteIndex && !isCompleted;

                        return Container(
                          width: 64.w,
                          height: 64.h,
                          decoration: BoxDecoration(
                            color: isCompleted
                                ? AppColors.lightXPick
                                : isActive
                                ? AppColors.lightXPick
                                : AppColors.lightPick,
                            shape: BoxShape.circle,
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(14.0.r),
                            child: getSvgImage(
                              trackingOrderController.orderStatusImages[index],
                              color: isCompleted || isActive
                                  ? AppColors.darkOrange
                                  : AppColors.darkGray,
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }),
                Spacing.height(15),
                Obx(() {
                  final timeline = trackingOrderController.orderTrackingData.value?.timeline ?? [];

                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Row(
                      children: List.generate(7, (index) {
                        if (index.isEven) {
                          final dotIndex = index ~/ 2;

                          final firstIncompleteIndex =
                          timeline.indexWhere((element) => !element.completed);

                          final isCompleted =
                          timeline.length > dotIndex ? timeline[dotIndex].completed : false;

                          final isActive =
                              dotIndex == firstIncompleteIndex && !isCompleted;

                          return _buildProgressDot(
                            trackingOrderController.isTrackingLoading.value
                                ? false
                                : isCompleted,
                            isActive: trackingOrderController.isTrackingLoading.value
                                ? false
                                : isActive,
                          );
                        } else {
                          final lineIndex = index ~/ 2;
                          final currentDotIndex = lineIndex;
                          final isCompleted = timeline.length > currentDotIndex ? timeline[currentDotIndex].completed : false;
                          return Expanded(child: _buildProgressLine(trackingOrderController.isTrackingLoading.value ? false : isCompleted));
                        }
                      }),
                    ),
                  );
                }),
                Spacing.height(30),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(color: AppColors.backGroundColor, borderRadius: BorderRadius.circular(16.r)),
                    child: Padding(
                      padding: EdgeInsets.all(20.r),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CommonText(text: AppTexts.trackOrder, fontSize: AppDimensions.fontSmall - 2.sp, fontWeight: FontWeight.w600, color: AppColors.buttonColor),
                              CommonText(
                                text: '${AppTexts.orderId} #${widget.orderId}',
                                fontSize: AppDimensions.fontSmall - 2.sp,
                                color: AppColors.grayDarkColor,
                              ),
                            ],
                          ),
                          Spacing.height(32),
                          Expanded(
                            child: Obx(() {
                              if (trackingOrderController.isTrackingLoading.value) {
                                return Center(child: CommonLoader());
                              }

                              final timeline = trackingOrderController.orderTrackingData.value?.timeline ?? [];
                              return SingleChildScrollView(
                                child: Column(
                                  children: List.generate(timeline.length, (index) {
                                    final item = timeline[index];
                                    final isLast = index == timeline.length - 1;

                                    return _buildTimelineItem(item.label, trackingOrderController.formatTimestamp(item.timestampIST), item.completed, isLast);
                                    // return _buildTimelineItem(item.label, trackingOrderController.formatTimestamp(item.timestamp), item.completed, isLast);
                                  }),
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Spacing.height(MediaQuery.of(context).size.height),
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: AppDimensions.paddingAllLarge,
              color: AppColors.lightXXGray,
              width: double.infinity,
              child: CommonButton(
                width: double.infinity,
                height: 65.h,
                text: AppTexts.liveTrackOrder,
                fontSize: AppDimensions.fontMedium,
                onPressed: () {
                  Get.to(CustomerMobileLiveTrackingScreen(orderId:trackingOrderController.orderTrackingData.value!.order.id));
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressDot(bool isCompleted, {bool isActive = false}) {
    return Container(
      width: 16.w,
      height: 16.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isCompleted
            ? AppColors.darkOrange
            : isActive
                ? AppColors.backGroundColor
                : AppColors.darkGray,
        border: isActive && !isCompleted ? Border.all(color: Color(0xFFFF8C42), width: 3.w) : null,
      ),
      child: !isCompleted ? SizedBox.shrink() : Center(child: Icon(Icons.check, size: 12.sp, color: AppColors.backGroundColor)),
    );
  }

  Widget _buildProgressLine(bool isCompleted) {
    return Container(
      height: 3.h,
      decoration: BoxDecoration(
        color: isCompleted ? AppColors.darkOrange : AppColors.darkGray,
        borderRadius: BorderRadius.circular(1.5.r),
      ),
    );
  }

  Widget _buildTimelineItem(String title, String time, bool isActive, bool isLast) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 14.w,
              height: 14.h,
              decoration: BoxDecoration(shape: BoxShape.circle, color: isActive ? AppColors.buttonColor : AppColors.transparent, border: isActive ? null : Border.all(color: AppColors.blueGrey, width: 2.w)),
            ),
            if (!isLast)
              Container(
                width: 1.w,
                height: 60.h,
                color: isActive ? AppColors.buttonColor : AppColors.blueGrey,
                margin: EdgeInsets.symmetric(vertical: 8.h),
              ),
          ],
        ),
        Spacing.width(20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText(
                text: title,
                fontSize: AppDimensions.fontMedium,
                fontWeight: FontWeight.w500,
                color: isActive ? AppColors.buttonColor : AppColors.blueLightGray,
              ),
              Spacing.width(8),
              Row(
                children: [
                  Icon(Icons.access_time, size: 16.sp, color: AppColors.blueLightGray),
                  Spacing.width(6),
                  CommonText(text: time, fontSize: AppDimensions.fontMedium, color: AppColors.blueLightGray),
                ],
              ),
              if (!isLast) Spacing.height(24),
            ],
          ),
        ),
      ],
    );
  }
}
