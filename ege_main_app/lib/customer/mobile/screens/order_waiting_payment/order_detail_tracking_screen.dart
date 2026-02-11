import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/order_detail_invoice_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OrderDetailTrackingScreen extends StatefulWidget {
  const OrderDetailTrackingScreen({super.key});

  @override
  State<OrderDetailTrackingScreen> createState() => _OrderDetailTrackingScreenState();
}

class _OrderDetailTrackingScreenState extends State<OrderDetailTrackingScreen> {
  List imageList = [ImagePath.receiptTextSvg, ImagePath.boxSvg, ImagePath.truckDeliverySvg, ImagePath.boxTickSvg];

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
        actions: [],
        title: AppTexts.orderStatus,
      ),
      body: Stack(
        children: [
          Padding(
            padding: AppDimensions.paddingAllXMedium,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildTopIcon(Icons.receipt, true),
                    _buildTopIcon(Icons.inventory_2, true),
                    _buildTopIcon(Icons.local_shipping, true),
                    _buildTopIcon(Icons.all_inbox, false),
                  ],
                ),
                Spacing.height(15),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Row(
                    children: [
                      _buildProgressDot(true),
                      Expanded(child: _buildProgressLine(true)),
                      _buildProgressDot(true),
                      Expanded(child: _buildProgressLine(true)),
                      _buildProgressDot(false, isActive: true),
                      Expanded(child: _buildProgressLine(false)),
                      _buildProgressDot(false),
                    ],
                  ),
                ),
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
                              CommonText(text: AppTexts.trackOrder, fontSize: AppDimensions.fontXMedium, fontWeight: FontWeight.w600, color: AppColors.buttonColor),
                              CommonText(
                                text: '${AppTexts.orderId} #2509226632',
                                fontSize: 14,
                                color: AppColors.lightGray,
                              ),
                            ],
                          ),
                          Spacing.height(32),
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  _buildTimelineItem(
                                    AppTexts.packagesPackedAndSorting,
                                    '09:00 PM, 20 July 2025',
                                    true,
                                    false,
                                  ),
                                  _buildTimelineItem(
                                    AppTexts.packageHandedToCourier,
                                    '09:15 PM, 20 July 2025',
                                    false,
                                    false,
                                  ),
                                  _buildTimelineItem(
                                    AppTexts.orderOnWayToDeliver,
                                    '09:18 PM, 20 July 2025',
                                    false,
                                    false,
                                  ),
                                  _buildTimelineItem(
                                    AppTexts.packageArrivingSoon,
                                    '09:25 PM, 20 July 2025',
                                    false,
                                    true,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.height),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              // height: 50,
              padding: AppDimensions.paddingAllLarge,
              color: AppColors.lightXXGray,
              width: double.infinity,
              child: CommonButton(
                width: double.infinity,
                height: 50,
                text: AppTexts.liveTrackOrder,
                fontSize: 13,
                onPressed: () {
                  Get.to(OrderDetailInvoiceScreen());
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopIcon(IconData icon, bool isCompleted) {
    return Container(
      width: 64.w,
      height: 64.h,
      decoration: BoxDecoration(
        color: isCompleted ? Color(0xFFFFF3E6) : AppColors.lightPick,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: isCompleted ? Color(0xFFFF8C42) : Color(0xFFBDBDBD), size: 28.sp),
    );
  }

  Widget _buildProgressDot(bool isCompleted, {bool isActive = false}) {
    return Container(
      width: 16.w,
      height: 16.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isCompleted
            ? Color(0xFFFF8C42)
            : isActive
                ? AppColors.backGroundColor
                : Color(0xFFE0E0E0),
        border: isActive && !isCompleted ? Border.all(color: Color(0xFFFF8C42), width: 3.w) : null,
      ),
      child: !isCompleted ? SizedBox.shrink() : Center(child: Icon(Icons.check, size: 12.sp, color: AppColors.backGroundColor)),
    );
  }

  Widget _buildProgressLine(bool isCompleted) {
    return Container(
      height: 3,
      decoration: BoxDecoration(
        color: isCompleted ? Color(0xFFFF8C42) : Color(0xFFE0E0E0),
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
              width: 12.w,
              height: 12.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive ? Colors.black : Colors.grey[300],
              ),
            ),
            if (!isLast)
              Container(
                width: 1.w,
                height: 80.h,
                color: Colors.grey[200],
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
