import 'package:ege_main_app/customer/controller/my_order/my_order_controller.dart';
import 'package:ege_main_app/customer/models/tep/web_my_order_item_model.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

final MyOrderController myOrderController = Get.put(MyOrderController());

class WebMyOrderCard extends StatelessWidget {
  final WebMyOrderItemModel order;
  final VoidCallback? onReview;

  const WebMyOrderCard({
    super.key,
    required this.order,
    this.onReview,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;
    final statusColor = getStatusColors(order.status);


    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : 350.w),
      child: Container(
        // width: double.infinity ,
        // width: isMobile ? double.infinity : 260.w,\
        margin: EdgeInsets.all(10.r),
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.lightGray),
          color: AppColors.backGroundColor,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    getSvgImage(
                      "shop.svg",
                    ),
                    Spacing.width(8),
                    CommonText(
                      text: order.orderName,
                      color: AppColors.buttonColor,
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.bold,
                    ),
                  ],
                ),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: statusColor.bgColor,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: CommonText(
                    text: order.status,
                    color: statusColor.textColor,
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.bold,
                  ),
                ),
              ],
            ),
            Spacing.height(10),
            Divider(color: AppColors.lightGray),
            Spacing.height(5),
            Row(
              children: [
                Container(
                  width: 65.w,
                  height: 75.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.6),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child:
                        getNetworkImage(order.imageUrl, boxFit: BoxFit.cover),
                  ),
                ),
                Spacing.width(16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonText(
                        text: order.productName,
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: AppFontWeights.bold,
                      ),
                      Spacing.height(4),
                      CommonText(
                        text: 'Quantity: ${order.quantity}',
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.buttonColor,
                      ),
                      Spacing.height(5),
                      CommonText(
                        text: '\$${order.price.toStringAsFixed(2)}',
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.buttonColor,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Spacing.height(16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: 'Order Total',
                      fontSize: AppDimensions.fontSmall,
                      color: AppColors.blueLightGray,
                    ),
                    Spacing.height(5),
                    CommonText(
                      text: '\$${order.price.toStringAsFixed(2)}',
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.bold,
                    ),
                  ],
                ),
                CommonButton(
                  // width: 120.w,
                  text: "Pay Now",
                  backgroundColor: AppColors.buttonColor,
                  fontSize: 13,
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  StatusColor getStatusColors(String status) {
    switch (status.toLowerCase()) {
      case 'waiting payment':
        return const StatusColor(
          textColor: AppColors.buttonColor,
          bgColor: AppColors.lightXXGray,
        );
      case 'in progress':
        return const StatusColor(
          textColor: AppColors.darkOrange,
          bgColor: AppColors.lightXPick,
        );
      case 'completed':
        return const StatusColor(
          textColor:AppColors. successGreen,
          bgColor: AppColors.lightXXGreen,
        );
      case 'canceled':
        return const StatusColor(
          textColor: AppColors.alertRed,
          bgColor: AppColors.lightXRed,
        );
      default:
        return StatusColor(
          textColor: AppColors.darkOrange,
          bgColor: AppColors.darkOrange.withOpacity(0.2),
        );
    }
  }

}
class WebMyOrderCardListView extends StatelessWidget {
  final List<WebMyOrderItemModel> orders;
  final bool isHorizontal;
  final int selectedIndex;
  const WebMyOrderCardListView({
    super.key,
    required this.orders,
    required this.selectedIndex,
    this.isHorizontal = false,
  });

  @override
  Widget build(BuildContext context) {
    List<WebMyOrderItemModel> filteredOrders;

    switch (selectedIndex) {
      case 1:
        filteredOrders = orders.where((order) => order.status.toLowerCase() == 'waiting payment').toList();
        break;
      case 2:
        filteredOrders = orders.where((order) => order.status.toLowerCase() == 'in progress').toList();
        break;
      case 3:
        filteredOrders = orders.where((order) => order.status.toLowerCase() == 'completed').toList();
        break;
      case 4:
        filteredOrders = orders.where((order) => order.status.toLowerCase() == 'canceled').toList();
        break;
      default:
        filteredOrders = orders;
    }

    if (isHorizontal) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: filteredOrders.map((order) {
            return WebMyOrderCard(
              order: order,
              onReview: () {},
            );
          }).toList(),
        ),
      );
    } else {
      return ListView.builder(
        itemCount: filteredOrders.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return WebMyOrderCard(
            order: filteredOrders[index],
            onReview: () {},
          );
        },
      );
    }
  }
}

