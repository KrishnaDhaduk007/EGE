import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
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
              getSvgImage(ImagePath.paymentSuccessSvg, height: 180.h, width: 180.w),
              Spacing.height(25),
              CommonText(
                text:AppTexts.paymentSuccess,
                color: AppColors.buttonColor,
                fontSize: AppDimensions.fontXLarge,
                fontWeight: FontWeight.w700,
              ),
              Spacing.height(8),
              CommonText(
                textAlign: TextAlign.center,
                text: AppTexts.orderForwardedMessageWithSpace,
                color: AppColors.blueLightGray,
                fontSize: AppDimensions.fontMedium,
                fontWeight: FontWeight.w400,
              ),
              Spacing.height(32),
              CommonButton(
                width: double.infinity,
                text: AppTexts.exploreMore,
                fontSize: AppDimensions.fontMedium,
                backgroundColor: AppColors.pinkMagenta,
                textColor: AppColors.backGroundColor,
                onPressed: () {},
              ),
              Spacing.height(15),
              CommonButton(
                width: double.infinity,
                text: AppTexts.trackOrder,
                backgroundColor: Colors.transparent,
                textColor: AppColors.pinkMagenta,
                borderColor: AppColors.pinkMagenta,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
