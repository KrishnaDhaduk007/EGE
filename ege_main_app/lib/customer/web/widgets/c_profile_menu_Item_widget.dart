import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileMenuItem extends StatelessWidget {
  final String image;
  final String title;
  final VoidCallback? onTap;
  final bool isLast;

  const ProfileMenuItem({
    super.key,
    required this.image,
    required this.title,
    this.onTap,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Spacing.height(10),
        GestureDetector(
          onTap: onTap,
          child: Row(
            children: [
              getSvgImage(image, height: 28.h, width: 28.w),
              Spacing.width(16),
              Expanded(
                child: CommonText(
                  text: title,
                  color: AppColors.buttonColor,
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight:  AppFontWeights.medium,
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 20.r,
                color: AppColors.blueLightGray,
              ),
            ],
          ),
        ),
        Spacing.height(20),
        if (!isLast)
          Divider(height: 1.5.h, thickness: 0.8, color: AppColors.lightXGray),
        Spacing.height(16),
      ],
    );
  }
}
