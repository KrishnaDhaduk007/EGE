import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/controller/cart_checklist/cart_check_list_controller.dart';
import 'package:ege_main_app/customer/controller/my_order/my_order_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/customer_mobile_order_status_screen.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_payment_info_card.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerMobileDetailOrderScreen extends StatefulWidget {
  final String orderId;
  const CustomerMobileDetailOrderScreen({super.key, required this.orderId});

  @override
  State<CustomerMobileDetailOrderScreen> createState() => _CustomerMobileDetailOrderScreenState();
}

class _CustomerMobileDetailOrderScreenState extends State<CustomerMobileDetailOrderScreen> {
  final MyOrderController myOrderController = Get.put(MyOrderController());

  @override
  void initState() {
    myOrderController.getOrderByIdDetails(orderId: widget.orderId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        showGradient: true,
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        actions: [
          // IconButton(
          //   icon: Icon(
          //     Icons.more_vert,
          //     color: AppColors.buttonColor,
          //   ),
          //   onPressed: () {},
          // ),
        ],
        title: AppTexts.detailOrder,
      ),
      body: Obx(
        () {
          return myOrderController.isOrderDetailLoading.value
              ? CommonLoader()
              : Stack(
                  children: [
                    SingleChildScrollView(
                      child: Padding(
                        padding: AppDimensions.paddingAllXMedium,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (myOrderController.orderDetailList.value?.order.status != ApiParams.completed)
                              InkWell(
                                onTap: () {
                                  Get.to(CustomerMobileOrderStatusScreen(orderId: widget.orderId));
                                },
                                child: Container(
                                  padding: EdgeInsets.all(16.r),
                                  decoration: BoxDecoration(color: AppColors.lightXPick, borderRadius: BorderRadius.circular(12)),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(10.r),
                                        decoration: BoxDecoration(color: AppColors.darkOrange, shape: BoxShape.circle),
                                        child: getSvgImage(ImagePath.deliveredSvg),
                                      ),
                                      Spacing.width(12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            CommonText(
                                              text: AppTexts.inProgress,
                                              fontSize: AppDimensions.fontSmall,
                                              fontWeight: AppFontWeights.black,
                                              color: AppColors.darkOrange,
                                            ),
                                            CommonText(
                                              text: AppTexts.ordersWillBeReceivedIn2Days,
                                              fontSize: AppDimensions.fontSmall - 2.sp,
                                              fontWeight: AppFontWeights.medium,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Icon(Icons.chevron_right, color: AppColors.buttonColor),
                                    ],
                                  ),
                                ),
                              ),
                            Spacing.height(20),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                CommonText(
                                  text: AppTexts.purchaseNumber,
                                  fontSize: AppDimensions.fontSmall,
                                  fontWeight: AppFontWeights.medium,
                                ),
                                Spacer(),
                                CommonText(
                                  text: myOrderController.orderDetailList.value?.order.purchaseNumber == null ? "-" : "${myOrderController.orderDetailList.value?.order.purchaseNumber}",
                                  fontSize: AppDimensions.fontSmall,
                                  fontWeight: AppFontWeights.bold,
                                  color: AppColors.blueLightGray,
                                )
                              ],
                            ),
                            Spacing.height(5),
                            Divider(color: AppColors.lightXGray),
                            Spacing.height(5),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                CommonText(
                                  text: AppTexts.orderDate,
                                  fontSize: AppDimensions.fontSmall,
                                  fontWeight: AppFontWeights.medium,
                                ),
                                Spacer(),
                                CommonText(
                                  text: Constant().formatDateTime(myOrderController.orderDetailList.value?.order.createdAt ?? ''),
                                  fontSize: AppDimensions.fontSmall,
                                  fontWeight: AppFontWeights.bold,
                                  color: AppColors.blueLightGray,
                                ),
                              ],
                            ),
                            Spacing.height(30),
                            CommonText(
                              text: AppTexts.purchasedItem,
                              fontSize: AppDimensions.fontXMedium,
                              fontWeight: AppFontWeights.bold,
                            ),
                            Spacing.height(20),
                            ListView.separated(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: myOrderController.orderDetailList.value?.order.products.length ?? 0,
                              separatorBuilder: (context, index) => SizedBox(),
                              itemBuilder: (context, index) {
                                final productList = myOrderController.orderDetailList.value?.order.products[index];

                                return InkWell(
                                  onTap: () {},
                                  child: Container(
                                    color: AppColors.backGroundColor,
                                    child: Padding(
                                      padding: EdgeInsets.only(bottom: 15.h),
                                      child: Row(
                                        children: [
                                          Container(
                                            height: 88.h,
                                            width: 88.w,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(8.r),
                                              color: Colors.grey[200],
                                            ),
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.circular(8.r),
                                              child: Image.network(
                                                "${productList?.product.images[0]}",
                                                fit: BoxFit.cover,
                                                errorBuilder: (context, error, stackTrace) {
                                                  return Container(
                                                    color: Colors.grey[300],
                                                    child: Icon(Icons.error),
                                                  );
                                                },
                                              ),
                                            ),
                                          ),
                                          Spacing.width(16),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                CommonText(
                                                  text: "${productList?.product.name}",
                                                  fontSize: AppDimensions.fontMedium,
                                                  fontWeight: AppFontWeights.bold,
                                                ),
                                                Spacing.height(6),
                                                CommonText(
                                                  text: "${AppTexts.quantity}: ${productList?.quantity}${AppTexts.kgCap}",
                                                  fontSize: AppDimensions.fontSmall,
                                                  fontWeight: AppFontWeights.medium,
                                                ),
                                                Spacing.height(6),
                                                CommonText(
                                                  text: "₹${productList?.price.toStringAsFixed(2)}",
                                                  fontSize: AppDimensions.fontMedium,
                                                  fontWeight: AppFontWeights.bold,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                            Spacing.height(15),
                            CommonText(
                              text: AppTexts.shippingInformation,
                              fontSize: AppDimensions.fontXMedium,
                              fontWeight: AppFontWeights.bold,
                            ),
                            Spacing.height(15),
                            OrderSummaryRow(
                              label: AppTexts.shipment,
                              value: '${myOrderController.orderDetailList.value?.order.shipmentLabel}',
                            ),
                            Spacing.height(15),
                            OrderSummaryRow(
                              label: AppTexts.receipt,
                              image: ImagePath.copySvg,
                              showLeftImage: true,
                              imageColor: AppColors.blueLightGray,
                              value: myOrderController.orderDetailList.value?.order.receiptNumber == null ? "-" : '${myOrderController.orderDetailList.value?.order.receiptNumber}',
                            ),
                            Spacing.height(15),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CommonText(
                                  text: AppTexts.deliveryAddress,
                                  fontSize: AppDimensions.fontMedium,
                                  color: AppColors.blueLightGray,
                                  fontWeight: AppFontWeights.medium,
                                ),
                                Expanded(
                                  child: CommonText(
                                    text: '${myOrderController.orderDetailList.value?.order.deliveryAddress}',
                                    fontSize: AppDimensions.fontMedium,
                                    color: AppColors.buttonColor,
                                    fontWeight: AppFontWeights.bold,
                                    textAlign: TextAlign.end,
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            Spacing.height(20),
                            CommonText(
                              text: AppTexts.paymentInformation,
                              fontSize: AppDimensions.fontXMedium,
                              fontWeight: AppFontWeights.bold,
                            ),
                            Spacing.height(15),
                            OrderSummaryRow(
                              label: AppTexts.payment,
                              value: '${myOrderController.orderDetailList.value?.order.paymentType}'.toUpperCase(),
                            ),
                            Spacing.height(10),
                            OrderSummaryRow(
                              label: AppTexts.subTotal,
                              value: '${myOrderController.orderDetailList.value?.order.originalSubtotal}',
                              // value: '₹96.97',
                            ),
                            Spacing.height(10),
                            OrderSummaryRow(
                              label: AppTexts.discount,
                              value: '-₹${myOrderController.orderDetailList.value?.order.discountAmount ?? '0.00'}',
                            ),
                            Spacing.height(10),
                            OrderSummaryRow(
                              label: AppTexts.subscriptionBenefit,
                              value: '₹${myOrderController.orderDetailList.value?.order.subscriptionBenefit ?? '0.00'}',
                            ),
                            Spacing.height(10),
                            OrderSummaryRow(label: AppTexts.deliveryFee,
                                value: (myOrderController.orderDetailList.value?.order.originalSubtotal ?? 0) >= 599
                                    ? 'Free'
                                    : '₹80',
                                valueColor: AppColors.alertRed),
                            Spacing.height(10),
                            OrderSummaryRow(
                              label: AppTexts.carbonImpact,
                              value: myOrderController.orderDetailList.value?.order.carbonImpact == "0.00" ? "₹0.0" : '-₹${myOrderController.orderDetailList.value?.order.carbonImpact}',
                              image: ImagePath.carbon,
                              showLeftImage: true,
                              valueColor: AppColors.pinkMagenta,
                              labelColor: AppColors.pinkMagenta,
                            ),
                            Spacing.height(5),
                            Divider(color: AppColors.darkGray.withOpacity(0.5)),
                            Spacing.height(5),
                            OrderSummaryRow(
                              label: AppTexts.total,
                              value: '₹${myOrderController.orderDetailList.value?.order.totalAmount ?? '0.00'}',
                              valueColor: AppColors.buttonColor,
                              labelColor: AppColors.buttonColor,
                            ),
                            Spacing.height(100),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        padding: AppDimensions.paddingAllLarge,
                        color: AppColors.backGroundColor,
                        width: double.infinity,
                        child: CommonButton(
                          width: double.infinity,
                          text: AppTexts.trackOrder,
                          fontSize: AppDimensions.fontMedium,
                          onPressed: () {
                            Get.to(CustomerMobileOrderStatusScreen(orderId: widget.orderId));
                          },
                        ),
                      ),
                    ),
                  ],
                );
        },
      ),
    );
  }
}
