import 'package:flutter/material.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// add new N. 01/06
class NoResultsWidget extends StatelessWidget {
  const NoResultsWidget({
    super.key,
  });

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
              getSvgImage("no_results.svg", height: 150.h, width: 150.w),
              Spacing.height(25),
              CommonText(
                text: "No result found",
                color: AppColors.buttonColor,
                fontSize: AppDimensions.fontXLarge,
                fontWeight: FontWeight.w700,
              ),
              Spacing.height(8),
              Text.rich(
                TextSpan(
                  text: "Could not find results for '",
                  style: TextStyle(
                    color: AppColors.blueLightGray,
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: FontWeight.w400,
                  ),
                  children: [
                    TextSpan(
                      text: "Fcfcfc",
                      style: TextStyle(
                        color: AppColors.buttonColor,
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    TextSpan(
                      text: "'. Please try a different or more general keyword.",
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              // CommonText(
              //   textAlign: TextAlign.center,
              //   text: "Could not find results for 'Fcfcfc'. Please try\n a different or more general keyword.",
              //   color: AppColors.blueLightGray,
              //   fontSize: AppDimensions.fontMedium,
              //   fontWeight: FontWeight.w400,
              // ),
              Spacing.height(32),
              CommonButton(
                text: 'Try Another keyword',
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
