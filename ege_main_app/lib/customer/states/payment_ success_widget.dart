import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentSuccessWidget extends StatelessWidget {
  const PaymentSuccessWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
                getSvgImage("payment_ success.svg", height: 180.h, width: 180.w),
              Spacing.height(25),
              CommonText(
                text: "Payment Success!",
                color: AppColors.buttonColor,
                fontSize: AppDimensions.fontXLarge,
                fontWeight: FontWeight.w700,
              ),
              Spacing.height(8),
              CommonText(
                textAlign: TextAlign.center,
                text:
                    "The order will be forwarded to the seller. Please check\nthe status of your order in the transaction list.",
                color: AppColors.blueLightGray,
                fontSize: AppDimensions.fontMedium,
                fontWeight: FontWeight.w400,
              ),
              Spacing.height(32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CommonButton(
                    text: "Explore More",
                    fontSize: AppDimensions.fontMedium,
                    backgroundColor: AppColors.buttonColor,
                    textColor: AppColors.backGroundColor,
                    onPressed: () {},
                  ),
                  Spacing.width(15),
                  CommonButton(
                    text: 'Track Order',
                    backgroundColor: Colors.transparent,
                    textColor: AppColors.buttonColor,
                    borderColor: AppColors.buttonColor,
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
