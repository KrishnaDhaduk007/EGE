import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:get/get.dart';

class DeliveryHistoryScreen extends StatelessWidget {
  DeliveryHistoryScreen({super.key});

  final List<Map<String, String>> orders = [
    {
      "status": "canceled",
      "time": "3:25PM",
      "amount": "\$0.00",
    },
    {
      "status": "completed",
      "time": "2:48PM",
      "amount": "\$24.00",
    },
    {
      "status": "completed",
      "time": "4:46PM",
      "amount": "\$24.00",
    },
    {
      "status": "canceled",
      "time": "11:18AM",
      "amount": "\$0.00",
    },
    {
      "status": "completed",
      "time": "10:03AM",
      "amount": "\$24.00",
    },
  ];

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
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingMedium.w,
            vertical: AppDimensions.paddingXMedium.h),
        child: ListView.separated(
          itemCount: orders.length,
          separatorBuilder: (_, __) => Spacing.height(16),
          itemBuilder: (context, index) {
            final order = orders[index];
            final isCompleted = order["status"] == "completed";
            return Row(
              children: [
                Container(
                    padding: EdgeInsets.all(14.r),
                    decoration: BoxDecoration(
                        color: AppColors.lightXXGray, shape: BoxShape.circle),
                    child: getSvgImage(
                        isCompleted ? "bag.svg" : "bag-cross.svg",
                        color: isCompleted
                            ? AppColors.primaryGreen
                            : AppColors.pinkMagenta,
                        height: 26.h,
                        width: 26.w)),
                Spacing.width(16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonText(
                        text: isCompleted ? "Order delivered" : "Order canceled",
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.buttonColor,
                      ),
                      Spacing.height(4),
                      CommonText(
                        text: order["time"]!,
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
                      text: order["amount"]!,
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.bold,
                      color: AppColors.buttonColor,
                    ),
                    Spacing.height(4),
                    CommonText(
                      text: isCompleted ? "Completed" : "Canceled",
                      fontSize: AppDimensions.fontSmall-2,
                      fontWeight: AppFontWeights.medium,
                      color: isCompleted ? AppColors.primaryGreen : AppColors.pinkMagenta,
                    )
                  ]
                )
              ]
            );
          }
        )
      )
    );
  }
}
