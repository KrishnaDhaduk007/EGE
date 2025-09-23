import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// add new N. 01/06
class NoConnectionWidget extends StatelessWidget {
  const NoConnectionWidget({super.key});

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
              getSvgImage("no_connection.svg", height: 150.h, width: 150.w),
              Spacing.height(25),
              CommonText(
                text: "No Connection",
                color: AppColors.buttonColor,
                fontSize: AppDimensions.fontXLarge,
                fontWeight: FontWeight.w700,
              ),
              Spacing.height(8),
              CommonText(
                textAlign: TextAlign.center,
                text: "No internet connection found. Check your connection or try again.",
                color: AppColors.blueLightGray,
                fontSize: AppDimensions.fontMedium,
                fontWeight: FontWeight.w400,
              ),
              Spacing.height(32),
              CommonButton(
                text: 'Try Again',
                fontSize: AppDimensions.fontMedium,
                backgroundColor: AppColors.buttonColor,
                textColor: AppColors.backGroundColor,
                // height: 48.h,
                width: 200.w,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
