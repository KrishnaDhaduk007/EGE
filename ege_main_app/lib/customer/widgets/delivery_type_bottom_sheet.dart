import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DeliveryTypeBottomSheet {
  static void show({required BuildContext context, required Function(String deliveryType) onDeliverySelected, String title = AppTexts.chooseDeliveryType}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.backGroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(margin: EdgeInsets.only(top: 12.h), width: 40.w, height: 4.h, decoration: BoxDecoration(color: AppColors.blueGrey, borderRadius: BorderRadius.circular(2.r))),
              Padding(
                padding: EdgeInsets.all(20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonText(text: title, fontSize: AppDimensions.fontXMedium, fontWeight: AppFontWeights.black),
                    GestureDetector(onTap: () => Get.back(), child: Icon(Icons.close, color: AppColors.lightXGray1, size: 24.sp)),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _deliveryOptions(
                      icon: Icons.local_shipping_outlined,
                      title: AppTexts.regularDelivery,
                      subtitle: AppTexts.getYourOrderIn5To7Days,
                      price: AppTexts.standard,
                      onTap: () {
                        onDeliverySelected('regular');
                      },
                    ),
                    Spacing.height(16),
                    _deliveryOptions(
                      icon: Icons.flash_on_outlined,
                      title: AppTexts.quickDelivery,
                      subtitle: AppTexts.getYourOrderByTomorrowOrSameDay,
                      price: AppTexts.express,
                      onTap: () {
                        onDeliverySelected('quick');
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: MediaQuery.of(context).padding.bottom + 20.h),
            ],
          ),
        );
      },
    );
  }

  static Widget _deliveryOptions({required IconData icon, required String title, required String subtitle, required String price, required VoidCallback onTap}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.blueGrey),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(color: AppColors.backGroundColor, shape: BoxShape.circle),
                  child: Padding(
                    padding: EdgeInsets.all(10.r),
                    child: Icon(icon, color: AppColors.buttonColor, size: 24.sp),
                  ),
                ),
                Spacing.width(16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonText(text: title, fontSize: AppDimensions.fontMedium + 1.sp, fontWeight: AppFontWeights.semiBold, color: AppColors.buttonColor),
                      Spacing.height(4),
                      CommonText(text: subtitle, fontSize: AppDimensions.fontSmall, fontWeight: AppFontWeights.medium, color: AppColors.blueLightGray),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: price == AppTexts.express ? AppColors.darkOrange.withOpacity(0.1) : AppColors.successGreen.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: CommonText(text: price, fontSize: AppDimensions.fontSmall, fontWeight: AppFontWeights.black, color: price == AppTexts.express ? AppColors.darkOrange : AppColors.successGreen),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
