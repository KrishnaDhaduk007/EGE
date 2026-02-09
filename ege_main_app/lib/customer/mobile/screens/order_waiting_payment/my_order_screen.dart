import 'package:ege_main_app/customer/controller/my_order/my_order_controller.dart';
import 'package:ege_main_app/delivery/controller/history/delivery_history_controller.dart';
import 'package:ege_main_app/delivery/model/history/delivery_history_model.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/order_detail_order_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/wishlish/favorite_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

final MyOrderController myOrderController = Get.put(MyOrderController());
final HistoryController historyController = Get.put(HistoryController());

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
      appBar: CommonAppBar(
        showGradient: true,
        // leading: getSvgImage("app_bar_logo.svg"),
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        actions: [
          IconButton(
            icon: getSvgImage('notification.svg', color: AppColors.buttonColor),
            onPressed: () {},
          ),
        ],
        title:AppTexts.myOrder,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              child: Row(
                children: myOrderController.filters.asMap().entries.map((entry) {
                  int index = entry.key;
                  var filter = entry.value;
                  return Padding(
                    padding: EdgeInsets.only(right: 8.0.w),
                    child: Obx(() => FilterButton(
                          label: filter['label'],
                          icon: filter['icon'],
                          isHighlighted: myOrderController.selectedFilterIndex.value == index,
                          onTap: () {
                            myOrderController.selectedFilterIndex.value = index;
                          },
                        )),
                  );
                }).toList(),
              ),
            ),
            Obx(() {

              if (historyController.isHistoryLoading.value) {
                return Padding(padding: EdgeInsets.all(20), child: Center(child: CommonLoader()));
              }

              if (historyController.deliveryHistory.isEmpty) {
                return Padding(padding: EdgeInsets.all(20), child: Center(child:NoDataFound(message: AppTexts.noOrdersFound)));
              }

              return  ListView.builder(
                shrinkWrap: true,
                physics: AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(20.r),
                itemCount: myOrderController.orders.length,
                itemBuilder: (context, index) {
                  return OrderCard(order: myOrderController.orders[index], deliveryHistory: historyController.deliveryHistory[index]);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}

class OrderCard extends StatelessWidget {
  final OrderItem order;
  final DeliveryHistoryModel deliveryHistory;

  const OrderCard({super.key, required this.order, required this.deliveryHistory});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.lightGray),
          borderRadius: BorderRadius.circular(16.r)),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                Icons.store,
                size: 20.sp,
                color: Colors.grey,
              ),
              Spacing.width(12),
              CommonText(
                text: order.storeName,
                fontSize: AppDimensions.fontSmall,
                fontWeight: AppFontWeights.bold,
              ),
              const Spacer(),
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
                          ? AppTexts.canceled
                          : myOrderController.selectedFilterIndex.value == 2
                              ? AppTexts.completed
                              : myOrderController.selectedFilterIndex.value == 1
                                  ? AppTexts.inProgress
                                  : AppTexts.waitingPayment,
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
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.bold,
                    ),
                    Spacing.height(4),
                    CommonText(
                      text: '${AppTexts.quantity}: ${order.quantity}',
                      fontSize: AppDimensions.fontSmall,
                      fontWeight: AppFontWeights.medium,
                    ),
                    Spacing.height(5),
                    CommonText(
                      text: '₹${order.price.toStringAsFixed(2)}',
                      fontSize: AppDimensions.fontMedium,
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
                                  Expanded(
                                    child: CommonText(
                                      text: AppTexts.moreItemDynamic(2),
                                      // text: '2 more item',
                                      fontSize: 10,
                                      fontWeight: AppFontWeights.medium,
                                    ),
                                  ),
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
          Obx(
            () {
              return myOrderController.selectedFilterIndex.value == 3
                  ? Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommonText(
                                text: AppTexts.canceledDate,
                                fontSize: AppDimensions.fontSmall,
                                color: AppColors.blueLightGray,
                              ),
                              const SizedBox(height: 4),
                              CommonText(
                                text: 'July 23, 2025',
                                fontSize: AppDimensions.fontMedium,
                                fontWeight: AppFontWeights.bold,
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              CommonText(
                                text: AppTexts.orderTotal,
                                fontSize: AppDimensions.fontSmall,
                                color: AppColors.blueLightGray,
                              ),
                              const SizedBox(height: 4),
                              CommonText(
                                text: '₹${order.price.toStringAsFixed(2)}',
                                fontSize: AppDimensions.fontMedium,
                                fontWeight: AppFontWeights.bold,
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommonText(
                                text: AppTexts.orderTotal,
                                fontSize: AppDimensions.fontSmall,
                                color: AppColors.blueLightGray,
                              ),
                              const SizedBox(height: 4),
                              CommonText(
                                text: '₹${order.price.toStringAsFixed(2)}',
                                fontSize: AppDimensions.fontMedium,
                                fontWeight: AppFontWeights.bold,
                              ),
                            ],
                          ),
                        ),
                        Obx(
                          () {
                            return CommonButton(
                              width: 120,
                              height: 50,
                              text: myOrderController.selectedFilterIndex.value == 2
                                  ? order.status
                                  : myOrderController.selectedFilterIndex.value == 1
                                      ? AppTexts.trackOrder
                                      : AppTexts.payNow,
                              fontSize: 13,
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
