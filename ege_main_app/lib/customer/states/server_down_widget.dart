import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';

/// add new N. 01/06
class ServerDownWidget extends StatelessWidget {
  const ServerDownWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
          child: Column(
            children: [
              const Spacer(),
              getSvgImage("server_down.svg", height: 150.h, width: 150.w),
              Spacing.height(25),
              CommonText(
                text: "We’re temporary down",
                color: AppColors.buttonColor,
                fontSize: AppDimensions.fontXLarge,
                fontWeight: FontWeight.w700,
              ),
              Spacing.height(8),
              CommonText(
                textAlign: TextAlign.center,
                text: "Try again later or turn on notifications, so we could notify you when it’s done.",
                color: AppColors.blueLightGray,
                fontSize: AppDimensions.fontMedium,
                fontWeight: FontWeight.w400,
              ),
              const Spacer(),
              CommonButton(
                text: 'Notify Me',
                fontSize: AppDimensions.fontMedium,
                backgroundColor: AppColors.buttonColor,
                textColor: AppColors.backGroundColor,
                // height: 48.h,
                width: double.infinity,
                onPressed: () {},
              ),
              Spacing.height(32), // Bottom spacing
            ],
          ),
        ),
      ),
    );
  }
}
