import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/my_order_screen.dart';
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

class CheckoutSuccessScreen extends StatefulWidget {
  const CheckoutSuccessScreen({super.key});

  @override
  State<CheckoutSuccessScreen> createState() => _CheckoutSuccessScreenState();
}

class _CheckoutSuccessScreenState extends State<CheckoutSuccessScreen> {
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
        title: "",
      ),
      body: Stack(
        children: [
          Padding(
            padding: AppDimensions.paddingHorizontalXLarge,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  getAssetImage(ImagePath.checkoutSuccess, height: 120.h, width: 120.w),
                  CommonText(
                    text: AppTexts.paymentSuccess,
                    fontSize: AppDimensions.fontXLarge,
                    color: AppColors.buttonColor,
                    fontWeight: AppFontWeights.bold,
                  ),
                  Spacing.height(8),
                  CommonText(
                    text: AppTexts.orderForwardedMessage,
                    textAlign: TextAlign.center,
                    fontSize: AppDimensions.fontMedium,
                    color: AppColors.blueLightGray,
                  ),
                  Spacing.height(80),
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
              child: Column(
                children: [
                  CommonButton(
                    width: double.infinity,
                    text: AppTexts.exploreMore,
                    // text: AppTexts.buyAgain,
                    // fontSize: 13,
                    onPressed: () {
                      Get.to(MyOrderScreen());
                    },
                  ),
                  Spacing.height(15),
                  CommonButton(
                    text: AppTexts.myOrder,
                    // text: AppTexts.trackOrder,
                    width: double.infinity,
                    backgroundColor: Colors.transparent,
                    textColor: AppColors.pinkMagenta,
                    borderColor: AppColors.pinkMagenta,
                    onPressed: () {
                      Get.to(MyOrderScreen());
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
