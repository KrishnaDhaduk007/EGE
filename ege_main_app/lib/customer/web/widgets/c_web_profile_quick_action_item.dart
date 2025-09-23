import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../utils/colors.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/constant.dart';

class ProfileQuickActionItem extends StatelessWidget {
  final String image;
  final String label;

  const ProfileQuickActionItem({
    super.key,
    required this.image,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(18.r),
          decoration: BoxDecoration(
            color: AppColors.lightXXGray,
            shape: BoxShape.circle,
          ),
          child: getSvgImage(image),
        ),
        Spacing.height(12),
        CommonText(
          text: label,
          color: AppColors.buttonColor,
          fontSize: AppDimensions.fontSmall,
          fontWeight: FontWeight.w500,
        ),
      ],
    );
  }
}
