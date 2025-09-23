import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/my_order_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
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
                  getAssetImage("checkout_success.png", height: 120, width: 120),
                  CommonText(
                    text: 'Payment Success!',
                    fontSize: AppDimensions.fontXLarge,
                    color: AppColors.buttonColor,
                    fontWeight: AppFontWeights.bold,
                  ),
                  Spacing.height(8),
                  CommonText(
                    text: 'The order will be forwarded to the seller. Please check the status of your order in the transaction list.',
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
                    text: "Buy Again",
                    fontSize: 13,
                    onPressed: () {
                      Get.to(MyOrderScreen());
                    },
                  ),
                  Spacing.height(15),
                  CommonButton(
                    text: 'Track Order',
                    width: double.infinity,
                    backgroundColor: Colors.transparent,
                    textColor: AppColors.buttonColor,
                    borderColor: AppColors.lightGray,
                    onPressed: () {
                      print('Continue with Google');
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
