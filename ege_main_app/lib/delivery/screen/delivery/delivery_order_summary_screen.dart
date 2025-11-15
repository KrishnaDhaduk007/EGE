import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_map_preview_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/delivery/screen/delivery/delivery_check_order_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DOrderSummaryScreen extends StatelessWidget {
  DOrderSummaryScreen({super.key});

  final List<String> productImages = [
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRILWelhEoa4LPmTBqtAJPE3ORWAo8rzHi96Q&s",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTTQz6aCMdkfjpMfdq-Ot4gUDNFoeDzIbqiIg&s"
  ];

  final List<Map<String, dynamic>> details = [
    {"label": "Customer Name", "value": "Jackson Carter", "hasIcon": false},
    {"label": "Contact Number", "value": "+1(256) 254 8596", "hasIcon": true},
    {"label": "Total Distance", "value": "4.26km", "hasIcon": false},
    {"label": "Payment Collection", "value": "\$0.00", "hasIcon": false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: Get.back,
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        showGradient: true,
        title: "Order Summary",
        actions: [],
      ),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacing.height(30),
              _productImages(),
              Divider(color: AppColors.lightXGray),
              Spacing.height(4),
              CommonText(
                text: 'Customer & Order details',
                fontSize: AppDimensions.fontMedium,
                fontWeight: AppFontWeights.bold,
                color: AppColors.buttonColor,
              ),
              Spacing.height(16),
              _customerDetails(),
              Spacing.height(18),
              CommonText(
                text: 'Delivery Address',
                fontSize: AppDimensions.fontMedium,
                fontWeight: AppFontWeights.bold,
                color: AppColors.buttonColor,
              ),
              Spacing.height(20),
              _deliveryAddress(),
              Spacing.height(35),
              _collectAcceptDeliveryButton(),
              Spacing.height(16),
              _declineDeliveryButton(),
              Spacing.height(20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _productImages() {
    return Column(
      children: productImages.map((path) {
        return Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Row(
            children: [
              Container(
                height: 70.h,
                width: 63.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: Colors.grey[300],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: path.isEmpty
                      ? Container(
                          color: Colors.grey[300],
                          child: Icon(
                            Icons.image_outlined,
                            color: AppColors.blueLightGray,
                          ),
                        )
                      : Image.network(
                          path,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: Colors.grey[300],
                            child: Icon(
                              Icons.broken_image_outlined,
                              color: AppColors.blueLightGray,
                            ),
                          ),
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              color: Colors.grey[300],
                              child: Center(
                                child: CircularProgressIndicator(
                                  value: loadingProgress.expectedTotalBytes != null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                      : null,
                                  strokeWidth: 2,
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ),
              Spacing.width(12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CommonText(
                    text: 'Celery',
                    fontSize: AppDimensions.fontSmall+2,
                      color: AppColors.buttonColor,
                    fontWeight: AppFontWeights.bold
                  ),
                  CommonText(
                      text: 'Quantity: 4 kg',
                      fontSize: AppDimensions.fontSmall,
                      color: AppColors.buttonColor,
                      fontWeight: AppFontWeights.medium
                  ),
                  CommonText(
                      text: 'Earning on order: \$2.6',
                      fontSize: AppDimensions.fontSmall+1,
                      color: AppColors.buttonColor,
                      fontWeight: AppFontWeights.bold
                  ),
                ],
              )
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _customerDetails() {
    return Column(
      children: details.map((item) {
        return Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(
                text: item['label'],
                fontSize: AppDimensions.fontSmall,
                fontWeight: AppFontWeights.medium,
                color: AppColors.buttonColor,
              ),
              Row(
                children: [
                  if (item['hasIcon'] ?? false)Padding(padding: EdgeInsets.only(right: 4.w), child: getSvgImage("call.svg")),
                  CommonText(
                    text: item['value'],
                    fontSize: AppDimensions.fontSmall,
                    fontWeight: AppFontWeights.semiBold,
                    color: AppColors.buttonColor,
                  )
                ]
              )
            ]
          )
        );
      }).toList(),
    );
  }

  Widget _deliveryAddress() {
    return Row(
      children: [
        SizedBox(
          height: 64.h,
          width: 74.w,
          child: MapPreviewCard(
            latitude: 28.6139,
            longitude: 77.2090,
            markerLabel: 'Delhi',
          ),
        ),
        Spacing.width(12),
        Expanded(
          child: CommonText(
            text: '1234 Oakwood Drive, Springfield,\nIL 62701 - United States',
            fontSize: AppDimensions.fontSmall,
            fontWeight: AppFontWeights.semiBold,
            color: AppColors.buttonColor,
          ),
        ),
        Icon(Icons.chevron_right, color: AppColors.buttonColor),
      ],
    );
  }

  Widget _collectAcceptDeliveryButton() {
    return CommonButton(
      width: double.infinity,
      text: 'Collect & Accept Delivery',
      backgroundColor: AppColors.pinkMagenta,
      textColor: AppColors.backGroundColor,
      onPressed: () {
        // dHomeController.collectOrder(orderId: order.id);

        Get.to(() => OrderCheckScreen());
        },
    );
  }

  Widget _declineDeliveryButton() {
    return CommonButton(
      width: double.infinity,
      text: 'Decline Delivery',
      backgroundColor: AppColors.backGroundColor,
      textColor: AppColors.pinkMagenta,
      borderColor: AppColors.pinkMagenta,
      onPressed: () {
        Get.back();
      },
    );
  }
}
