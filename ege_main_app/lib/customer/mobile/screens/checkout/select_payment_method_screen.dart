import 'package:ege_main_app/customer/controller/check_out/check_out_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/checkout/add_debit_card_screen.dart';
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

class SelectPaymentMethodScreen extends StatefulWidget {
  const SelectPaymentMethodScreen({super.key});

  @override
  State<SelectPaymentMethodScreen> createState() => _SelectPaymentMethodScreenState();
}

class _SelectPaymentMethodScreenState extends State<SelectPaymentMethodScreen> {
  final CheckOutController checkOutController = Get.put(CheckOutController());

  // final CheckOutController checkOutController = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        // leading: getSvgImage("app_bar_logo.svg"),
        showGradient: true,
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        actions: [],
        title: AppTexts.paymentMethod,
      ),
      body: SingleChildScrollView(
        padding: AppDimensions.paddingAllXMedium,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonText(
              text: AppTexts.uPIPayment,
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.bold,
            ),
            Spacing.height(20),
            Container(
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
                    padding: EdgeInsets.all(10.r),
                    decoration: BoxDecoration(
                      color: AppColors.buttonColor,
                      shape: BoxShape.circle,
                    ),
                    child: getSvgImage("upi.svg"),
                  ),
                  Spacing.width(12),

                  // Title & Subtitle
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonText(
                          text: AppTexts.upi,
                          fontSize: AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.bold,
                        ),
                        SizedBox(height: 4.h),
                        CommonText(
                          text: AppTexts.addNewUpi,
                          fontSize: AppDimensions.fontSmall,
                          color: AppColors.blueLightGray,
                        ),
                      ],
                    ),
                  ),

                  // Radio Button
                  Icon(
                    Icons.arrow_forward_ios_sharp,
                    color: AppColors.blueLightGray,
                    size: 15.sp,
                  ),
                  Spacing.width(10),
                ],
              ),
            ),
            Spacing.height(20),
            Column(
              children: List.generate(checkOutController.paymentMethodsList.length, (index) {
                final method = checkOutController.paymentMethodsList[index];

                return Obx(
                  () {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          checkOutController.selectedPaymentMethod.value = method['title'];
                        });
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
                              padding: EdgeInsets.all(10.r),
                              decoration: BoxDecoration(
                                color: AppColors.lightXXGray,
                                shape: BoxShape.circle,
                              ),
                              child: getSvgImage(
                                method['icon'],
                              ),
                            ),
                            Spacing.width(12),

                            // Title & Subtitle
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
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

                            // Radio Button
                            Radio<String>(
                              value: method['title'],
                              groupValue: checkOutController.selectedPaymentMethod.value,
                              onChanged: (value) {
                                setState(() {
                                  checkOutController.selectedPaymentMethod.value = value!;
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
            Spacing.height(15),
            CommonText(
              text: AppTexts.debitCreditCard,
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.bold,
            ),
            Spacing.height(20),
            Column(
              children: List.generate(checkOutController.debitCreditCardList.length, (index) {
                final method = checkOutController.debitCreditCardList[index];
                return GestureDetector(
                  onTap: () {},
                  child: InkWell(
                    onTap: () {
                      Get.to(AddDebitCardScreen());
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
                            padding: EdgeInsets.all(10.r),
                            decoration: BoxDecoration(
                              color: AppColors.lightXXGray,
                              shape: BoxShape.circle,
                            ),
                            child: getSvgImage(
                              method['icon'],
                            ),
                          ),
                          Spacing.width(12),

                          // Title & Subtitle
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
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
                          Icon(
                            Icons.arrow_forward_ios_sharp,
                            color: AppColors.blueLightGray,
                            size: 15.sp,
                          ),
                          Spacing.width(10),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
