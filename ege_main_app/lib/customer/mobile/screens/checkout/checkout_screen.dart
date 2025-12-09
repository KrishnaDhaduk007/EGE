import 'package:ege_main_app/customer/controller/check_out/check_out_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/checkout/select_payment_method_screen.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_payment_info_card.dart';
import 'package:ege_main_app/utils/app_texts.dart';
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

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final CheckOutController checkOutController = Get.put(CheckOutController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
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
            icon: Icon(
              Icons.more_vert,
              color: AppColors.buttonColor,
            ),
            onPressed: () {
              print('Filter/Settings pressed');
            },
          ),
        ],
        title: AppTexts.checkout,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: AppDimensions.paddingAllXMedium,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonText(
                      text: AppTexts.paymentMethod,
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: AppFontWeights.bold,
                    ),
                    InkWell(
                      onTap: () {
                        Get.to(SelectPaymentMethodScreen());
                      },
                      child: CommonText(
                        text: AppTexts.viewAll,
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.darkOrange,
                      ),
                    ),
                  ],
                ),
                Spacing.height(20),
                Column(
                  children: List.generate(
                      checkOutController.paymentMethods.length, (index) {
                    final method = checkOutController.paymentMethods[index];

                    return Obx(
                      () {
                        return GestureDetector(
                          onTap: () {
                            // setState(() {
                              checkOutController.selectedPaymentMethod.value = method['title'];
                            // });
                          },
                          child: Container(
                            margin: EdgeInsets.only(bottom: 15.h),
                            padding: EdgeInsets.symmetric(vertical: 16.h),
                            decoration: BoxDecoration(
                              color: AppColors.backGroundColor,
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(
                                color: AppColors.lightGray,
                              ),
                            ),
                            child: Row(
                              children: [
                                Spacing.width(16),
                                Container(
                                  // width: 48.h,
                                  // height: 48.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.lightXXGray,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Padding(
                                    padding:EdgeInsets.all(10.0.r),
                                    child: getSvgImage(
                                      method['image'],
                                      // height: 30.h,
                                      // width: 30.w,
                                    ),
                                  ),
                                ),
                                Spacing.width(12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CommonText(
                                        text: method['title'],
                                        fontSize: AppDimensions.fontMedium,
                                        fontWeight: AppFontWeights.bold,
                                      ),
                                      SizedBox(height: 4.h),
                                      CommonText(
                                        text: method['subtitle'],
                                        fontSize: AppDimensions.fontSmall,
                                        color: AppColors.blueLightGray,
                                      ),
                                    ],
                                  ),
                                ),
                                Radio<String>(
                                  value: method['title'],
                                  groupValue: checkOutController.selectedPaymentMethod.value,
                                  onChanged: (value) {
                                    // setState(() {
                                      checkOutController
                                          .selectedPaymentMethod.value = value!;
                                    // });
                                  },
                                  activeColor: AppColors.buttonColor,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }),
                ),
                Spacing.height(15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonText(
                      text: AppTexts.billingAddress,
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: AppFontWeights.bold,
                    ),
                    CommonText(
                      text: AppTexts.viewAll,
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.bold,
                      color: AppColors.darkOrange,
                    ),
                  ],
                ),
                Spacing.height(20),
                Column(
                  children: List.generate(
                      checkOutController.billingAddress.length, (index) {
                    final method = checkOutController.billingAddress[index];

                    return Obx(
                      () {
                        return GestureDetector(
                          onTap: () {
                            checkOutController.selectedBillingAddress.value =
                                method['title'];
                          },
                          child: Container(
                            margin: EdgeInsets.only(bottom: 15.h),
                            padding: EdgeInsets.symmetric(vertical: 16.h),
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
                                  // width: 48.h,
                                  // height: 48.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.lightXXGray,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Padding(
                                    padding:EdgeInsets.all(14.0.r),
                                    child: getSvgImage(method['image']),
                                  ),
                                ),
                                Spacing.width(12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CommonText(
                                        text: method['title'],
                                        fontSize: AppDimensions.fontMedium,
                                        fontWeight: AppFontWeights.bold,
                                      ),
                                      SizedBox(height: 4.h),
                                      CommonText(
                                        text: method['subtitle'],
                                        fontSize: AppDimensions.fontSmall,
                                        color: AppColors.blueLightGray,
                                      ),
                                    ],
                                  ),
                                ),
                                Radio<String>(
                                  value: method['title'],
                                  groupValue: checkOutController
                                      .selectedBillingAddress.value,
                                  onChanged: (value) {
                                    setState(() {
                                      checkOutController.selectedBillingAddress
                                          .value = value!;
                                    });
                                  },
                                  activeColor: AppColors.buttonColor,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }),
                ),
                Spacing.height(20),
                CommonText(
                  text: AppTexts.orderSummary,
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.bold,
                ),
                Spacing.height(15),
                OrderSummaryRow(
                  label: AppTexts.subTotal,
                  value: '\$96.97',
                ),
                Spacing.height(10),
                OrderSummaryRow(
                  label: AppTexts.discount,
                  value: '-\$10.00',
                ),
                Spacing.height(10),
                OrderSummaryRow(
                  label: AppTexts.subscriptionBenefit,
                  value: '\$0.00',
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
                  value: '-\$5.00',
                  image: "carbon.svg",
                  valueColor: AppColors.pinkMagenta,
                  labelColor: AppColors.pinkMagenta,
                ),
                Spacing.height(200),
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
              color: AppColors.backGroundColor,
              width: double.infinity,
              child: Column(
                children: [
                  CommonButton(
                    width: double.infinity,
                    text:AppTexts.youAreSavingCO2OnThisOrder(2.5),
                    // text: "You're saving 2.5kg CO₂ on this order",
                    fontSize: 13,
                    backgroundColor: AppColors.pinkMagenta,
                    icon: getSvgImage(
                      "carbon.svg",
                      width: 19,
                      height: 19,
                    ),
                    onPressed: () {},
                  ),
                  Spacing.height(20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText(
                            text: AppTexts.orderTotal,
                            fontSize: AppDimensions.fontSmall,
                            color: AppColors.blueLightGray,
                          ),
                          CommonText(
                            text: '\$81.97',
                            fontSize: AppDimensions.fontLarge,
                            fontWeight: AppFontWeights.bold,
                          ),
                        ],
                      ),
                      CommonButton(
                        width: 150,
                        height: 50,
                        text:AppTexts.placeYourOrder,
                        fontSize: 13,
                        onPressed: () {
                          Get.to(CheckoutScreen());
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

