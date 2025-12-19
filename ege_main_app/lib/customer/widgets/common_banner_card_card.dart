import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class CommonBannerCard extends StatelessWidget {
  final String backgroundImage;
  final String title;
  final String subtitle;
  final String buttonText;
  final VoidCallback onPressed;
  final List<Color>? gradientColors;
  final bool isLoading;

  const CommonBannerCard({
    super.key,
    required this.backgroundImage,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.onPressed,
    this.gradientColors,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isMobile = screenWidth < 600;

    final cardHeight = isMobile ? screenHeight * 0.22 : screenHeight * 0.28;
    final borderRadius = isMobile ? 16.r : 20.r;
    final padding = isMobile ? 12.0 : 16.0;

    if (isLoading) {
      return _buildShimmer(cardHeight, borderRadius, padding, isMobile);
    }

    return SizedBox(
      height: cardHeight,
      width: screenWidth,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(borderRadius),
            child: Image.network(
              backgroundImage,
              fit: BoxFit.cover,
              height: cardHeight,
              width: screenWidth,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
              gradient: LinearGradient(
                colors: gradientColors ??
                    [
                      const Color(0xFFDB1273).withOpacity(0.9),
                      const Color(0xFFD60F73).withOpacity(0.6),
                      const Color(0xFFD82F63).withOpacity(0.6),
                      const Color(0xFFF8BBD0).withOpacity(0.5),
                      const Color(0xFF871B40).withOpacity(0.0),
                    ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(padding.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CommonText(
                  text: title,
                  color: AppColors.backGroundColor,
                  fontSize: isMobile ? AppDimensions.fontSmall : AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.medium,
                ),
                Spacing.height(isMobile ? 4.h : 6.h),
                CommonText(
                  text: subtitle,
                  color: AppColors.backGroundColor,
                  fontSize: isMobile ? AppDimensions.fontXMedium - 2.sp: AppDimensions.fontXLarge,
                  fontWeight: AppFontWeights.bold,
                ),
                Spacing.height(isMobile ? 10.h : 14.h),
                CommonButton(
                  height: isMobile ? 36.h : 44.h,
                  textColor: AppColors.backGroundColor,
                  borderRadiusGeometry: BorderRadius.circular(30.r),
                  padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingXMedium),
                  backgroundColor: AppColors.buttonColor,
                  fontSize: isMobile ? 10.sp : 12.sp,
                  text: buttonText,
                  onPressed: onPressed,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmer(double cardHeight, double borderRadius, double padding, bool isMobile) {
    return SizedBox(
      height: cardHeight,
      width: double.infinity,
      child: Shimmer.fromColors(
        baseColor: Colors.grey[200]!,
        highlightColor: Colors.grey[300]!,
        child: Container(
          height: cardHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            color: Colors.white,
          ),
          child: Padding(
            padding: EdgeInsets.all(padding.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 120.w,
                  height: isMobile ? 14.h : 16.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.r),
                    color: Colors.white,
                  ),
                ),
                Spacing.height(isMobile ? 4.h : 6.h),
                Container(
                  width: 200.w,
                  height: isMobile ? 20.h : 24.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.r),
                    color: Colors.white,
                  ),
                ),
                Spacing.height(isMobile ? 10.h : 14.h),
                Container(
                  width: 80.w,
                  height: isMobile ? 36.h : 44.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30.r),
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
