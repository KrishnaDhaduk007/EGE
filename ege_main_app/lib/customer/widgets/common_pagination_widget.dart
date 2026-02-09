import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonPaginationWidget extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final int totalCount;
  final String itemCountLabel;
  final bool hasPrevPage;
  final bool hasNextPage;
  final VoidCallback? onPreviousPage;
  final VoidCallback? onNextPage;

  const CommonPaginationWidget({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.totalCount,
    required this.hasPrevPage,
    required this.hasNextPage,
    this.onPreviousPage,
    this.onNextPage,
    this.itemCountLabel = 'items',
  });

  @override
  Widget build(BuildContext context) {
    // Temporarily remove condition for testing - show pagination even with 1 page
    // if (totalPages <= 1) return const SizedBox.shrink();


    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10.r,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(
                text: "${AppTexts.page} $currentPage of $totalPages",
                color: AppColors.grayDarkColor,
                fontSize: AppDimensions.fontSmall,
                fontWeight: AppFontWeights.black,
              ),
              CommonText(
                text: "$totalCount $itemCountLabel",
                color: AppColors.grayDarkColor,
                fontSize: AppDimensions.fontSmall,
                fontWeight: AppFontWeights.semiBold,
              ),
            ],
          ),
          Spacing.height(12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: hasPrevPage ? onPreviousPage : null,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: hasPrevPage ? AppColors.buttonColor : AppColors.lightXXGray,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.arrow_back_ios,
                        size: 16.sp,
                        color: hasPrevPage ? AppColors.backGroundColor : AppColors.blueLightGray,
                      ),
                      Spacing.width(4),
                      CommonText(
                        text: AppTexts.previous,
                        color: hasPrevPage ? AppColors.backGroundColor : AppColors.blueLightGray,
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: AppFontWeights.medium,
                      ),
                    ],
                  ),
                ),
              ),
              Spacing.width(16),
              InkWell(
                onTap: hasNextPage ? onNextPage : null, // Restore null check
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: hasNextPage ? AppColors.buttonColor : AppColors.lightXXGray,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CommonText(
                        text: AppTexts.next,
                        color: hasNextPage ? AppColors.backGroundColor : AppColors.blueLightGray,
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: AppFontWeights.medium,
                      ),
                      Spacing.width(4),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 16.sp,
                        color: hasNextPage ? AppColors.backGroundColor : AppColors.blueLightGray,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
