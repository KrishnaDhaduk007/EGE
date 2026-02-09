import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/delivery/controller/history/delivery_history_controller.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:get/get.dart';

class DeliveryHistoryScreen extends StatelessWidget {
  DeliveryHistoryScreen({super.key});

  final HistoryController controller = Get.put(HistoryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        showGradient: true,
        title: "Delivery History",
        actions: [
          getSvgImage("filter_image.svg", color: AppColors.buttonColor),
          Spacing.width(20)
        ],
      ),
      body: Obx(() {
        if (controller.isHistoryLoading.value) {
          return CommonLoader();
        }

        if (controller.deliveryHistory.isEmpty) {
          return NoDataFound(message: AppTexts.noDeliveryHistoryFound);

        }

        return Padding(
          padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingMedium.w,
              vertical: AppDimensions.paddingXMedium.h),
          child: ListView.separated(
            itemCount: controller.deliveryHistory.length,
            separatorBuilder: (_, __) => Spacing.height(16),
            itemBuilder: (context, index) {
              final order = controller.deliveryHistory[index];
              final isReceived = order.status.toLowerCase() == ApiParams.received;

              Color statusColor;
              if (order.statusColor.toLowerCase() == ApiParams.green) {
                statusColor = AppColors.primaryGreen;
              } else if (order.statusColor.toLowerCase() == ApiParams.orange) {
                statusColor = AppColors.darkOrange;
              } else {
                statusColor = AppColors.pinkMagenta;
              }

              return Row(
                children: [
                  Container(
                      padding: EdgeInsets.all(14.r),
                      decoration: BoxDecoration(
                          color: AppColors.lightXXGray, shape: BoxShape.circle),
                      child: getSvgImage(
                          isReceived ? ImagePath.bag : ImagePath.bagCrossSvg,
                          color: statusColor,
                          height: 26.h,
                          width: 26.w)),
                  Spacing.width(16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonText(
                          text: "Order ${order.status}",
                          fontSize: AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.bold,
                          color: AppColors.buttonColor,
                        ),
                        Spacing.height(2),
                        CommonText(
                          text: order.time,
                          // text: "${order.date} • ${order.time}",
                          fontSize: AppDimensions.fontSmall,
                          fontWeight: AppFontWeights.medium,
                          color: AppColors.buttonColor,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CommonText(
                        text: "₹${order.totalAmount.toStringAsFixed(2)}",
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.buttonColor,
                      ),
                      Spacing.height(2),
                      CommonText(
                        text: order.status,
                        fontSize: AppDimensions.fontSmall-1,
                        fontWeight: AppFontWeights.heavy,
                        color: statusColor,
                      )
                    ]
                  )
                ]
              );
            }
          )
        );
      })
    );
  }
}
