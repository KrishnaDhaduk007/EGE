import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoResultsWidget extends StatelessWidget {
  final String searchText;
  final Color? backgroundColor;
  final VoidCallback? onTryAnotherKeyword;

  const NoResultsWidget({
    super.key,
    required this.searchText,
    this.backgroundColor,
    this.onTryAnotherKeyword,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            getSvgImage(ImagePath.noResultsSvg, height: 130.h, width: 130.w),
            // Spacing.height(10),
            CommonText(text: AppTexts.noResultFound, color: AppColors.buttonColor, fontSize: AppDimensions.fontLarge, fontWeight: FontWeight.w700),
            Spacing.height(8),
            Text.rich(
              TextSpan(
                text: AppTexts.couldNotFindResultsFor,
                style: TextStyle(color: AppColors.blueLightGray, fontSize: AppDimensions.fontSmall, fontWeight: FontWeight.w400),
                children: [
                  TextSpan(
                    text: searchText,
                    style: TextStyle(color: backgroundColor ?? AppColors.buttonColor, fontSize: AppDimensions.fontSmall, fontWeight: FontWeight.w400),
                  ),
                  TextSpan(
                    text: AppTexts.pleaseTryDifferentOrMoreGeneralKeyword,
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            Spacing.height(25),
            CommonButton(
              text: AppTexts.tryAnotherKeyword,
              fontSize: AppDimensions.fontSmall,
              backgroundColor: AppColors.buttonColor,
              textColor: AppColors.backGroundColor,
              // height: 48.h,
              // width: 200.w,
              onPressed: onTryAnotherKeyword ?? () {},
            ),
          ],
        ),
      ),
    );
  }
}
