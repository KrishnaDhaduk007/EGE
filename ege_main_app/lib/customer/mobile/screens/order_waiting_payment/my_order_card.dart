import 'package:ege_main_app/customer/controller/my_order/my_order_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/customer_mobile_detail_order_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/customer_mobile_order_status_screen.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/delivery/controller/delivery/delivery_controller.dart';
import 'package:ege_main_app/delivery/model/history/delivery_history_model.dart';
import 'package:ege_main_app/delivery/widgets/delivery_review_sheet.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerMobileMyOrderCard extends StatelessWidget {
  final String? orderId;
  CustomerMobileMyOrderCard({super.key, required this.deliveryHistory, this.orderId});

  final MyOrderController myOrderController = Get.put(MyOrderController());
  final DeliveryController deliveryController = Get.put(DeliveryController());
  final TextEditingController _writeReviewController = TextEditingController();

  final DeliveryHistoryModel deliveryHistory;

  int get filter => myOrderController.selectedFilterIndex.value;

  String getButtonText() {
    if (filter == 2) return deliveryHistory.status;
    if (filter == 1) return AppTexts.addReview;
    if (filter == 0) return AppTexts.trackOrder;
    return AppTexts.viewDetails;
  }

  void onButtonTap() {

    if (filter == 0) {
           Get.to(CustomerMobileOrderStatusScreen(orderId: deliveryHistory.id));
    } else if (filter == 1) {
      showModalBottomSheet(
        context: Get.context!,
        isScrollControlled: true,
        backgroundColor: AppColors.backGroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        ),
        builder: (context) {
          return Obx(() {
            return DeliveryReviewSheet(
              isReviewLoading: deliveryController.isReviewLoading.value,
              writeReviewController: _writeReviewController,
              reviewOnPressed: (photo, reviewText) {
                if (reviewText.isEmpty) {
                  Constant().showCommonSnackBar(message: AppTexts.pleaseWriteAReviewBeforeSubmitting, isError: true);
                  return;
                }

                deliveryController.submitDeliveryReview(orderId: orderId ?? "", review: reviewText, photo: photo);
                // deliveryController.submitDeliveryReview(orderId: orderId ?? "", review: reviewText, photo: photo, sourceScreen: widget.sourceScreen);
              },
            );
          },);
        },
      );
    } else {
      Get.to(CustomerMobileDetailOrderScreen(orderId: deliveryHistory.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = deliveryHistory.products.isNotEmpty ? deliveryHistory.products.first : null;

    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        Get.to(CustomerMobileDetailOrderScreen(orderId: deliveryHistory.id));
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.lightGray),
          borderRadius: BorderRadius.circular(16.r),
        ),
      child: Column(
        children: [
          Row(
            children: [
              getSvgImage(ImagePath.shopSvg),
              Spacing.width(12),
              CommonText(
                text: product?.name ?? '-',
                fontSize: AppDimensions.fontSmall,
                fontWeight: AppFontWeights.bold,
              ),
              const Spacer(),
              Obx(
                () => Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: myOrderController.getStatusBgColor(),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: CommonText(
                    text: myOrderController.getStatusText(),
                    fontSize: AppDimensions.fontSmall,
                    fontWeight: AppFontWeights.bold,
                    color: myOrderController.getStatusTextColor(),
                  ),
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
                width: 69.w,
                height: 72.h,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.r), color: AppColors.lightGrayBorder),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: product != null && product.image.isNotEmpty
                      ? Image.network(
                          product.image,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const Icon(Icons.error),
                        )
                      : getAssetImage(
                          "mushrooms.png",
                          boxFit: BoxFit.cover,
                        ),
                ),
              ),
              Spacing.width(16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: product?.name ?? '-',
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.bold,
                    ),
                    Spacing.height(4),
                    CommonText(
                      text: '${AppTexts.quantity}: ${product?.qty ?? 0}',
                      fontSize: AppDimensions.fontSmall,
                    ),
                    Spacing.height(5),
                    CommonText(
                      text: '₹${product?.price.toStringAsFixed(2) ?? '0.00'}',
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.bold,
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (deliveryHistory.products.length > 1) ...[
            Spacing.height(5),
            Divider(color: AppColors.lightGray),
            Spacing.height(8),
            Row(
              children: [
                Expanded(
                  child: CommonText(
                    text: AppTexts.moreItemDynamic(
                      deliveryHistory.products.length - 1,
                    ),
                    fontSize: 10,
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
          Spacing.height(15),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: filter == 5 ? AppTexts.canceledDate : AppTexts.orderTotal,
                      fontSize: AppDimensions.fontSmall,
                      color: AppColors.blueLightGray,
                    ),
                    const SizedBox(height: 4),
                    CommonText(
                      text: filter == 5 ? (deliveryHistory.date.isNotEmpty ? deliveryHistory.date : 'July 23, 2025') : '₹${deliveryHistory.orderTotalAmount.toStringAsFixed(2)}',
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.bold,
                    ),
                  ],
                ),
                if (filter != 2)
                // if (filter != 5)
                  CommonButton(
                    width: 120,
                    height: 50,
                    text: getButtonText(),
                    fontSize: 13,
                    onPressed: onButtonTap,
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
