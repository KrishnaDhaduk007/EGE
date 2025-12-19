import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RewardVoucherCard extends StatelessWidget {
  const RewardVoucherCard({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 8.h : 12.h,
        horizontal: isMobile ? 10.w : 16.w,
      ),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(isMobile ? 70.r : 40.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: isMobile ? 6.r : 10.r,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: _buildItem(
              icon: Icons.wallet,
              title: AppTexts.carbonReward,
              value:AppTexts.carbonReward,
              isMobile: isMobile,
            ),
          ),
          Container(height: isMobile ? 20.h : 30.h, width: 1.w, color: AppColors.buttonColor),
          Expanded(
            child: _buildItem(
              icon: Icons.confirmation_num,
              title: AppTexts.vouchers,
              value: "234",
              isMobile: isMobile,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItem({
    required IconData icon,
    required String title,
    required String value,
    required bool isMobile,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 10.w),
      child: Row(
        children: [
          CircleAvatar(
            radius: isMobile ? 16.r : 20.r,
            backgroundColor: AppColors.grayDarkColor,
            child: Icon(
              icon,
              size: isMobile ? 18.sp : 22.sp,
              color: AppColors.backGroundColor,
            ),
          ),
          Spacing.width(isMobile ? 6 : 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText(
                text: title,
                color: AppColors.buttonColor,
                fontSize: isMobile ? AppDimensions.fontSmall - 4 : AppDimensions.fontSmall - 2,
                fontWeight: AppFontWeights.medium,
              ),
              Spacing.height(2),
              CommonText(
                text: value,
                color: AppColors.buttonColor,
                fontSize: isMobile ? AppDimensions.fontSmall - 2 : AppDimensions.fontSmall,
                fontWeight: AppFontWeights.bold,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
