import 'package:ege_main_app/customer/controller/check_out/check_out_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/checkout/add_upi.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AddDebitCardScreen extends StatefulWidget {
  const AddDebitCardScreen({super.key});

  @override
  State<AddDebitCardScreen> createState() => _AddDebitCardScreenState();
}

class _AddDebitCardScreenState extends State<AddDebitCardScreen> {
  final CheckOutController checkOutController = Get.put(CheckOutController());
  @override
  void initState() {
    // TODO: implement initState
    checkOutController.cardNumber.text = "1111 9087 6785 9009";
    checkOutController.dateController.text = "12/2026";
    checkOutController.numberController.text = "334";
    checkOutController.cardNameController.text = "Jackson Carter";
    super.initState();
  }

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
        title: "Add Payment Card",
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: AppDimensions.paddingAllXMedium,
              child: Column(
                children: [
                  Spacing.height(15),
                  CustomTextField(
                    controller: checkOutController.cardNumber,
                    hintText: '1111 9087 6785 9009',
                    prefixIconColor: AppColors.blueLightGray,
                    prefixIconWidget: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: getSvgImage("card.svg", color: AppColors.blueLightGray),
                    ),
                    suffixIconWidget: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Container(
                        height: 24.h,
                        width: 24.w,
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: getSvgImage(ImagePath.vectorImage),
                        ),
                      ),
                    ),
                    focusedPrefixIconColor: AppColors.buttonColor,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  Spacing.height(15),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: checkOutController.dateController,
                          hintText: '12/2026',
                          prefixIconColor: AppColors.blueLightGray,
                          focusedPrefixIconColor: AppColors.buttonColor,
                          keyboardType: TextInputType.emailAddress,
                        ),
                      ),
                      Spacing.width(10),
                      Expanded(
                        child: CustomTextField(
                          controller: checkOutController.numberController,
                          hintText: '334',
                          isPassword: true,
                          focusedPrefixIconColor: AppColors.buttonColor,
                          keyboardType: TextInputType.emailAddress,
                        ),
                      )
                    ],
                  ),
                  Spacing.height(15),
                  CustomTextField(
                    controller: checkOutController.cardNameController,
                    hintText: 'Jackson Carter',
                    focusedPrefixIconColor: AppColors.buttonColor,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  Spacing.height(25),
                  Obx(
                    () {
                      return InkWell(
                        onTap: () {
                          checkOutController.isSelected.value = !checkOutController.isSelected.value;
                        },
                        child: Row(
                          children: [
                            Container(
                              width: 20.w,
                              height: 20.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: checkOutController.isSelected.value ? AppColors.buttonColor : Colors.transparent,
                                border: Border.all(
                                  color: checkOutController.isSelected.value ? Color(0xFF1A2B47) : AppColors.blueLightGray,
                                  width: 1,
                                ),
                                // color: isSelected ? Color(0xFF1A2B47) : Colors.transparent,
                              ),
                              child: checkOutController.isSelected.value
                                  ? Icon(
                                      Icons.check,
                                      size: 12,
                                      color: AppColors.backGroundColor,
                                    )
                                  : null,
                            ),
                            Spacing.width(7),
                            CommonText(
                              text: 'Save payment card to account.',
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: AppFontWeights.medium,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  Spacing.height(10),
                  Divider(
                    color: AppColors.borderColor,
                  ),
                  Spacing.height(20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CommonText(
                        text: 'Billing Address',
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: AppFontWeights.bold,
                      ),
                      CommonText(
                        text: 'Add New',
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.darkOrange,
                      ),
                    ],
                  ),
                  Spacing.height(20),
                  Column(
                    children: List.generate(checkOutController.billingAddress.length, (index) {
                      final method = checkOutController.billingAddress[index];

                      return Obx(
                        () {
                          return GestureDetector(
                            onTap: () {
                              checkOutController.selectedBillingAddress.value = method['title'];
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
                                    width: 48.h,
                                    height: 48.w,
                                    decoration: BoxDecoration(
                                      color: AppColors.lightXXGray,
                                      shape: BoxShape.circle,
                                    ),
                                    // child: getSvgImage( method['icon']),
                                    child:Icon(
                                      method['icon'],
                                      color: method['iconColor'],
                                      size: 20.sp,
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
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Radio Button
                                  Radio<String>(
                                    value: method['title'],
                                    groupValue: checkOutController.selectedBillingAddress.value,
                                    onChanged: (value) {
                                      setState(() {
                                        checkOutController.selectedBillingAddress.value = value!;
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
              // height: 50,
              padding: AppDimensions.paddingAllLarge,
              color: AppColors.backGroundColor,
              width: double.infinity,
              child: CommonButton(
                width: double.infinity,
                text: "Add Credit Card",
                fontSize: 13,
                onPressed: () {
                  Get.to(AddUpiScreen());
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}
