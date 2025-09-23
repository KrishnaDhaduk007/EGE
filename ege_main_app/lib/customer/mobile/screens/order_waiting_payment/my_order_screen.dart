import 'package:ege_main_app/customer/controller/my_order/my_order_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/order_detail_order_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/wishlish/favorite_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../web_updated/c_web_widget/c_web_common_header_widget.dart';
import '../../../widgets/common_web_footer.dart';

final MyOrderController myOrderController = Get.put(MyOrderController());

class MyOrderScreen extends StatefulWidget {
  const MyOrderScreen({super.key});

  @override
  State<MyOrderScreen> createState() => _MyOrderScreenState();
}

class _MyOrderScreenState extends State<MyOrderScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            CommonHeaderWidget(isTopBanner: true,),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CommonText(
                        text: "My Order",
                        fontSize: AppDimensions.fontMedium,
                        color: AppColors.buttonColor,
                        fontWeight: AppFontWeights.bold,
                      ),
                      Spacing.height(20),
                      SizedBox(width:  Get.width/2.8),
                      ...myOrderController.filters.asMap().entries.map((entry) {
                        int index = entry.key;
                        var filter = entry.value;
                        return Obx(() => FilterButton(
                          label: filter['label'],
                          icon: filter['icon'],
                          isHighlighted: myOrderController.selectedFilterIndex.value == index,
                          onTap: () {
                            myOrderController.selectedFilterIndex.value = index;
                          },
                        ));
                      }).toList(),
                    ],
                  ),
                  Spacing.height(20),

                  LayoutBuilder(
                    builder: (context, constraints) {
                      final w = constraints.maxWidth;

                      int crossAxisCount;
                      if (w >= 1400) {
                        crossAxisCount = 4;
                      } else if (w >= 1200) {
                        crossAxisCount = 4;
                      } else if (w >= 900) {
                        crossAxisCount = 3;
                      } else if (w >= 600) {
                        crossAxisCount = 2;
                      } else {
                        crossAxisCount = 1;
                      }

                      // card is wider than tall; tweak ratio to your OrderCard height
                      final childAspectRatio = 1.4; // 2.4–3.0 typically looks nice


                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: myOrderController.orders.length,
                        padding: EdgeInsets.zero,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,       // <-- use the computed value
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: childAspectRatio,
                        ),
                        itemBuilder: (_, i) => OrderCard(order: myOrderController.orders[i]),
                      );
                    },
                  ),
                  Spacing.height(40),
                  Padding(
                    padding: EdgeInsets.only( left:  Get.width * 0.05,right: Get.width * 0.05,bottom: Get.width * 0.01),
                    child: CommonWebFooter(padding: EdgeInsets.zero),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OrderCard extends StatelessWidget {
  final OrderItem order;

  const OrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
          // color: Colors.white,
          border: Border.all(color: AppColors.lightGray),
          borderRadius: BorderRadius.circular(16.r)),
      child: Column(
        children: [
          // Store Header
          Row(
            children: [
              Icon(
                Icons.store,
                size: 15.sp,
                color: Colors.grey,
              ),
              Spacing.width(12),
              Expanded(
                child: CommonText(
                  text: order.storeName,
                  fontSize: AppDimensions.fontNenoSmall,
                  fontWeight: AppFontWeights.bold,
                  overflow: TextOverflow.ellipsis,

                ),
              ),
              // const Spacer(),
              Obx(
                () {
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: myOrderController.selectedFilterIndex.value == 3
                          ? Color(0xffFFF0F0)
                          : myOrderController.selectedFilterIndex.value == 2
                              ? Color(0xffF2FDF6)
                              : myOrderController.selectedFilterIndex.value == 1
                                  ? Color(0xffFFF5EA)
                                  : AppColors.lightXXGray,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: CommonText(
                      text: myOrderController.selectedFilterIndex.value == 3
                          ? "Canceled"
                          : myOrderController.selectedFilterIndex.value == 2
                              ? "Completed"
                              : myOrderController.selectedFilterIndex.value == 1
                                  ? "In Progress"
                                  : "Waiting Payment",
                      fontSize: AppDimensions.fontSmall,
                      fontWeight: AppFontWeights.bold,
                      color: myOrderController.selectedFilterIndex.value == 3
                          ? AppColors.alertRed
                          : myOrderController.selectedFilterIndex.value == 2
                              ? AppColors.pinkMagenta
                              : myOrderController.selectedFilterIndex.value == 1
                                  ? AppColors.darkOrange
                                  : AppColors.buttonColor,
                    ),
                  );
                },
              ),
            ],
          ),
          Spacing.height(10),
          Divider(color: AppColors.lightGray),
          Spacing.height(5),
          // Product Details
          Row(
            children: [
              Container(
                width: 69.w,
                height: 72.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey[200],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: getAssetImage("mushrooms.png", boxFit: BoxFit.cover),
                ),
              ),
              Spacing.width(16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: order.productName,
                      fontSize: AppDimensions.fontNenoSmall,
                      fontWeight: AppFontWeights.bold,
                    ),
                    Spacing.height(4),
                    CommonText(
                      text: 'Quantity: ${order.quantity}',
                      fontSize: AppDimensions.fontNenoSmall,
                      fontWeight: AppFontWeights.medium,
                    ),
                    Spacing.height(5),
                    CommonText(
                      text: '\$${order.price.toStringAsFixed(2)}',
                      fontSize: AppDimensions.fontNenoSmall,
                      fontWeight: AppFontWeights.bold,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Obx(
            () {
              return myOrderController.selectedFilterIndex.value == 0
                  ? SizedBox()
                  : Column(
                      children: [
                        Spacing.height(5),
                        Divider(color: AppColors.lightGray),
                        Spacing.height(8),
                        myOrderController.selectedFilterIndex.value == 0
                            ? SizedBox()
                            : Row(
                                children: [
                                  CommonText(
                                    text: '2 more item',
                                    fontSize: 10,
                                    fontWeight: AppFontWeights.medium,
                                  ),
                                  Spacer(),
                                  Icon(
                                    Icons.arrow_forward_ios,
                                    size: 10.sp,
                                    color: AppColors.buttonColor,
                                  ),
                                ],
                              ),
                        Spacing.height(8),
                        Divider(color: AppColors.lightGray),
                      ],
                    );
            },
          ),
          Spacing.height(15),
          // Order Total and Pay Button
          Obx(
            () {
              return myOrderController.selectedFilterIndex.value == 3
                  ? Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonText(
                              text: 'Canceled date',
                              fontSize: AppDimensions.fontNenoSmall,
                              color: AppColors.blueLightGray,
                            ),
                            const SizedBox(height: 4),
                            CommonText(
                              text: 'July 23, 2025',
                              fontSize: AppDimensions.fontNenoSmall,
                              fontWeight: AppFontWeights.bold,
                            ),
                          ],
                        ),
                        // Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            CommonText(
                              text: 'Order Total',
                              fontSize: AppDimensions.fontNenoSmall,
                              color: AppColors.blueLightGray,
                            ),
                            const SizedBox(height: 4),
                            CommonText(
                              text: '\$${order.price.toStringAsFixed(2)}',
                              fontSize: AppDimensions.fontNenoSmall,
                              fontWeight: AppFontWeights.bold,
                            ),
                          ],
                        ),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonText(
                              text: 'Order Total',
                              fontSize: AppDimensions.fontNenoSmall,
                              color: AppColors.blueLightGray,
                            ),
                            const SizedBox(height: 4),
                            CommonText(
                              text: '\$${order.price.toStringAsFixed(2)}',
                              fontSize: AppDimensions.fontNenoSmall,
                              fontWeight: AppFontWeights.bold,
                            ),
                          ],
                        ),
                        Obx(
                          () {
                            return CommonButton(
                              width: 100,
                              height: 40,backgroundColor: AppColors.darkGreen,
                              text: myOrderController.selectedFilterIndex.value == 2
                                  ? order.status
                                  : myOrderController.selectedFilterIndex.value == 1
                                      ? "Track Order"
                                      : "Pay Now",
                              fontSize: 10,
                              onPressed: () {
                                Get.to(OrderDetailOrderScreen());
                              },
                            );
                          },
                        ),
                      ],
                    );
            },
          ),
        ],
      ),
    );
  }
}
