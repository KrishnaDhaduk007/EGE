import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/order_detail_invoice_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OrderDetailTrackingScreen extends StatefulWidget {
  const OrderDetailTrackingScreen({super.key});

  @override
  State<OrderDetailTrackingScreen> createState() => _OrderDetailTrackingScreenState();
}

class _OrderDetailTrackingScreenState extends State<OrderDetailTrackingScreen> {
  List imageList = ["receipt_text.svg", "box.svg", "truck-delivery.svg", "box-tick.svg"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightXXGray,
      appBar: CommonAppBar(
        showGradient: true,
        // leading: getSvgImage("app_bar_logo.svg"),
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

                // Progress Line with Dots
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

                // Track Order Section
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.backGroundColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CommonText(
                                text: AppTexts.trackOrder,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                              CommonText(
                                text: '${AppTexts.orderId} #2509226632',
                                fontSize: 14,
                                color: AppColors.lightGray,
                              ),
                            ],
                          ),

                          SizedBox(height: 32.h),

                          // Timeline
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  _buildTimelineItem(
                                    AppTexts.packagesPackedAndSorting ,
                                    '09:00 PM, 20 July 2025',
                                    true,
                                    false,
                                  ),
                                  _buildTimelineItem(
                                    AppTexts.packageHandedToCourier ,
                                    '09:15 PM, 20 July 2025',
                                    false,
                                    false,
                                  ),
                                  _buildTimelineItem(
                                    AppTexts.orderOnWayToDeliver ,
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
        color: isCompleted ? Color(0xFFFFF3E6) : Color(0xFFF5F5F5),
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: isCompleted ? Color(0xFFFF8C42) : Color(0xFFBDBDBD),
        size: 28.sp,
      ),
    );
  }

  Widget _buildProgressDot(bool isCompleted, {bool isActive = false}) {
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isCompleted
            ? Color(0xFFFF8C42)
            : isActive
                ?AppColors.backGroundColor
                : Color(0xFFE0E0E0),
        border: isActive && !isCompleted ? Border.all(color: Color(0xFFFF8C42), width: 3) : null,
      ),
      child: !isCompleted
          ? SizedBox()
          : Center(
              child: Icon(
              Icons.check,
              size: 12.sp,
              color: AppColors.backGroundColor,
            )),
    );
  }

  Widget _buildProgressLine(bool isCompleted) {
    return Container(
      height: 3,
      decoration: BoxDecoration(
        color: isCompleted ? Color(0xFFFF8C42) : Color(0xFFE0E0E0),
        borderRadius: BorderRadius.circular(1.5),
      ),
    );
  }

  Widget _buildTimelineItem(String title, String time, bool isActive, bool isLast) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline dot and line
        Column(
          children: [
            Container(
              width: 12,
              height: 12,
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

        SizedBox(width: 20.w),

        // Content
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
              SizedBox(height: 8.h),
              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    size: 16.sp,
                    color: AppColors.blueLightGray,
                  ),
                  SizedBox(width: 6),
                  CommonText(
                    text: time,
                    fontSize: 14,
                    color: AppColors.blueLightGray,
                  ),
                ],
              ),
              if (!isLast) SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }
}
