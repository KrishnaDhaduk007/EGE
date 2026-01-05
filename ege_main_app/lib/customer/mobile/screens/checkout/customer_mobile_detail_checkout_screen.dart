import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/cart_checklist/cart_check_list_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/checkout/checkout_success_screen.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_payment_info_card.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerMobileDetailCheckoutScreen extends StatefulWidget {
  final String deliveryType;
  const CustomerMobileDetailCheckoutScreen({super.key, required this.deliveryType});

  @override
  State<CustomerMobileDetailCheckoutScreen> createState() => _CustomerMobileDetailCheckoutScreenState();
}

class _CustomerMobileDetailCheckoutScreenState extends State<CustomerMobileDetailCheckoutScreen> {
  CartCheckListController cartCheckListController = Get.put(CartCheckListController());
  final CartController cartController = Get.find<CartController>();
  @override
  Widget build(BuildContext context) {
    print("deliveryType=====checkout-==${widget.deliveryType}");
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        showGradient: true,
        // leading: getSvgImage("app_bar_logo.svg"),
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            Get.back();
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        actions: [],
        title: AppTexts.detailCheckout,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: AppDimensions.paddingAllXMedium,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(
                  text: AppTexts.purchasedItem,
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.bold,
                ),
                Spacing.height(20),
                Obx(
                  () {
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: cartController.getCartList.length,
                      separatorBuilder: (context, index) => SizedBox(),
                      itemBuilder: (context, index) {
                        final item = cartController.getCartList[index];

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
                                      color: AppColors.blueGrey,
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8.r),
                                      child: Image.network(
                                        item.product.images.isEmpty ? "https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=300&h=200&fit=crop" : item.product.images.first,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Container(color: AppColors.blueGrey, child: const Icon(Icons.error));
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
                                          text: item.product.name,
                                          fontSize: AppDimensions.fontMedium,
                                          fontWeight: AppFontWeights.bold,
                                        ),
                                        Spacing.height(6),
                                        CommonText(
                                          text: "${AppTexts.quantity}: ${item.quantity}",
                                          fontSize: AppDimensions.fontSmall,
                                          fontWeight: AppFontWeights.medium,
                                        ),
                                        Spacing.height(6),
                                        CommonText(
                                          text: "₹${item.product.pricePerKg.toStringAsFixed(2)}",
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
                    );
                  },
                ),
                Spacing.height(20),
                CommonText(
                  text: AppTexts.deliveryAddress,
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.bold,
                ),
                Spacing.height(20),
                Row(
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
                        child: getAssetImage(ImagePath.mapPng),
                      ),
                    ),
                    Spacing.width(16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText(
                            text: AppTexts.home,
                            fontSize: AppDimensions.fontMedium,
                            fontWeight: AppFontWeights.bold,
                          ),
                          Spacing.height(6),
                          SizedBox(height: 4.h),
                          CommonText(
                            text: AppTexts.hintFullAddress,
                            fontSize: AppDimensions.fontSmall,
                            color: AppColors.blueLightGray,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Spacing.height(20),
                CommonText(
                  text: AppTexts.paymentMethod,
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.bold,
                ),
                Spacing.height(20),
                Container(
                  margin: EdgeInsets.only(bottom: 15.h),
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  decoration: BoxDecoration(
                    color: AppColors.backGroundColor,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: AppColors.lightGray,
                    ),
                  ),
                  child: Row(
                    children: [
                      // Icon Circle
                      Spacing.width(16),
                      Container(
                        padding: EdgeInsets.all(10.r),
                        decoration: BoxDecoration(
                          color: AppColors.lightXXGray,
                          shape: BoxShape.circle,
                        ),
                        child: getSvgImage(ImagePath.upi),
                      ),
                      Spacing.width(12),
                      CommonText(
                        text: AppTexts.upi,
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.bold,
                      ),
                      Spacer(),
                      CommonText(
                        text: AppTexts.random123upi,
                        fontSize: AppDimensions.fontSmall,
                        color: AppColors.blueLightGray,
                      ),
                      Spacing.width(16),
                    ],
                  ),
                ),
                Spacing.height(20),
                Obx(
                  () {
                    return OrderSummaryRow(
                      label: AppTexts.subTotal,
                      value: '₹${cartController.totalAmount.value.toStringAsFixed(2)}',
                    );
                  },
                ),
                Spacing.height(10),
                Obx(
                  () {
                    return OrderSummaryRow(
                      label: AppTexts.discount,
                      value: cartController.discountAmount.value > 0 ? '-₹${cartController.discountAmount.value.toStringAsFixed(2)}' : '₹0.00',
                    );
                  },
                ),
                Spacing.height(10),
                OrderSummaryRow(
                  label: AppTexts.subscriptionBenefit,
                  value: '₹0.00',
                ),
                Spacing.height(10),
                OrderSummaryRow(
                  label: AppTexts.deliveryFee,
                  value: 'Free',
                  valueColor: AppColors.alertRed,
                ),
                Spacing.height(10),
                OrderSummaryRow(
                  label: AppTexts.carbonImpact,
                  value: '-₹5.00',
                  image: ImagePath.carbon,
                  valueColor: AppColors.pinkMagenta,
                  labelColor: AppColors.pinkMagenta,
                ),
                Spacing.height(10),
                Obx(
                  () {
                    return OrderSummaryRow(
                      label: AppTexts.total,
                      value: '₹${cartController.finalAmount.value.toStringAsFixed(2)}',
                      valueColor: AppColors.buttonColor,
                      labelColor: AppColors.buttonColor,
                    );
                  },
                ),
                Spacing.height(30),
                TrendingNowSection(titleText: AppTexts.youMightAlsoLike),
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
              color: AppColors.transparent,
              width: double.infinity,
              child: CommonButton(
                width: double.infinity,
                text: AppTexts.confirmOrder,
                fontSize: 13,
                onPressed: () {
                  Get.to(CheckoutSuccessScreen());
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
