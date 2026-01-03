import 'package:ege_main_app/customer/web/widgets/c_web_payment_info_card.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'promo_select_promo_available_screen.dart';

class OrderDetailInvoiceScreen extends StatefulWidget {
  const OrderDetailInvoiceScreen({super.key});

  @override
  State<OrderDetailInvoiceScreen> createState() => _OrderDetailInvoiceScreenState();
}

class _OrderDetailInvoiceScreenState extends State<OrderDetailInvoiceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightXXGray,
      appBar: CommonAppBar(
        showGradient: true,
        // leading: getSvgImage("app_bar_logo.svg"),
        backgroundColor: AppColors.lightXXGray,
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        actions: [
          Container(
            padding: EdgeInsets.all(10.r),
            margin: EdgeInsets.only(right: 10.w),
            decoration: BoxDecoration(
              color: AppColors.backGroundColor,
              shape: BoxShape.circle,
            ),
            child: getSvgImage("download.svg"),
          ),
        ],
        title: AppTexts.invoice,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppDimensions.paddingAllXMedium,
          child: Column(
            children: [
              Container(
                // height: 500.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.backGroundColor,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Padding(
                  padding: AppDimensions.paddingAllXMedium,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommonText(
                                text: AppTexts.invoiceNumber,
                                fontSize: AppDimensions.fontSmall,
                                fontWeight: AppFontWeights.medium,
                                color: AppColors.blueLightGray,
                              ),
                              CommonText(
                                text: AppTexts.hintText220615V5UTVXJ,
                                fontSize: AppDimensions.fontXMedium,
                                fontWeight: AppFontWeights.bold,
                              ),
                            ],
                          ),
                          Spacer(),
                          Container(
                            padding: EdgeInsets.all(15.r),
                            decoration: BoxDecoration(
                              color: AppColors.lightXXGray,
                              shape: BoxShape.circle,
                            ),
                            child: getSvgImage("receipt_text.svg"),
                          ),
                        ],
                      ),
                      Spacing.height(15),
                      InkWell(
                        onTap: () {
                          Get.to(PromoCodeSelectScreen(orderAmount: 0,));
                        },
                        child: Container(
                          margin: EdgeInsets.only(bottom: 15.h),
                          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
                          decoration: BoxDecoration(
                            color:AppColors.backGroundColor,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color: AppColors.lightGray,
                            ),
                          ),
                          child: Row(
                            children: [
                              // Icon Circle
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CommonText(
                                    text: AppTexts.totalPayment,
                                    fontSize: AppDimensions.fontSmall,
                                    fontWeight: AppFontWeights.medium,
                                    color: AppColors.blueLightGray,
                                  ),
                                  Spacing.height(3),
                                  CommonText(
                                    text: '\$79.97',
                                    fontSize: AppDimensions.fontMedium,
                                    fontWeight: AppFontWeights.bold,
                                  ),
                                ],
                              ),
                              Spacer(),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  CommonText(
                                    text: AppTexts.purchaseTime,
                                    fontSize: AppDimensions.fontSmall,
                                    fontWeight: AppFontWeights.medium,
                                    color: AppColors.blueLightGray,
                                  ),
                                  Spacing.height(3),
                                  CommonText(
                                    text: '20 July 2025',
                                    fontSize: AppDimensions.fontMedium,
                                    fontWeight: AppFontWeights.bold,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Spacing.height(20),
                      CommonText(
                        text: AppTexts.purchasedItem,
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: AppFontWeights.bold,
                      ),
                      Spacing.height(10),
                      OrderSummaryRow(
                        label: 'Celery',
                        value: '\$72.40',
                        image: "carbon.svg",
                        // valueColor: AppColors.pinkMagenta,
                        fontSize: AppDimensions.fontSmall,
                        labelColor: AppColors.buttonColor,
                      ),
                      Spacing.height(3),
                      CommonText(
                        text: "${AppTexts.quantity}: 4 kg",
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.blueLightGray,
                      ),
                      Spacing.height(12),
                      OrderSummaryRow(
                        label: AppTexts.broadBeans,
                        value: '\$4.36',
                        fontSize: AppDimensions.fontSmall,
                        labelColor: AppColors.buttonColor,
                      ),
                      Spacing.height(3),
                      CommonText(
                        text: "${AppTexts.quantity}: 1 kg",
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.blueLightGray,
                      ),
                      Spacing.height(24),
                      CommonText(
                        text: AppTexts.paymentMethod,
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: AppFontWeights.bold,
                      ),
                      Spacing.height(12),
                      OrderSummaryRow(
                        label: AppTexts.payment,
                        value: 'random@upi',
                        endImage: "upi.svg",
                      ),
                      Spacing.height(24),
                      CommonText(
                        text: AppTexts.orderSummary,
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: AppFontWeights.bold,
                      ),
                      Spacing.height(15),
                      OrderSummaryRow(
                        label: AppTexts.payment,
                        value: 'random@upi',
                      ),
                      Spacing.height(10),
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
                      // Spacing.height(10),
                      Spacing.height(5),
                      Divider(color: AppColors.lightXGray),
                      Spacing.height(5),
                      OrderSummaryRow(
                        label: AppTexts.orderTotal,
                        value: '\$79.97',
                        valueColor: AppColors.buttonColor,
                        labelColor: AppColors.buttonColor,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
