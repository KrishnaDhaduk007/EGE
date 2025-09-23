import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
/// Added 12/09
class CWebOfferBannerView extends StatelessWidget {
  const CWebOfferBannerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      margin: EdgeInsets.symmetric(vertical: Get.height * 0.02),
      padding: EdgeInsets.symmetric(horizontal: Get.width * 0.05, vertical: Get.height * 0.07,
      ),
      decoration: BoxDecoration(
        color: AppColors.darkGreen,
        borderRadius: BorderRadius.circular(32.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText(text:"FARM-FRESH",
                  fontSize: Get.width * 0.010,
                  color: AppColors.backGroundColor,letterSpacing: 2.7,
                  fontWeight: AppFontWeights.normal),
              SizedBox(height: Get.height * 0.014),
              Text(
                "Organic Goodness\nEveryday Greatness",
                style: TextStyle(
                  fontSize: Get.width * 0.024,
                  fontWeight: AppFontWeights.black,
                  color: Colors.white,
                  height: 1.8.h,
                ),
              ),
              SizedBox(height: Get.height * 0.02),
              SizedBox(
                width: Get.width * 0.35,
                child: Text(
                  "There are many variations of passages of Lorem Ipsum available "
                      "but the majority have suffered alteration in some.",
                  style: TextStyle(
                    fontSize: Get.width * 0.010,
                    color: AppColors.backGroundColor,fontWeight: AppFontWeights.medium,
                    height: 1.8.h,
                  ),
                ),
              ),
              SizedBox(height: Get.height * 0.03),
              ElevatedButton.icon(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xffFED700),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: Get.width * 0.02,
                    vertical: Get.height * 0.015,
                  ),
                ),
                label: Row(
                  children: [
                    CommonText(text:"Shop Now",
                        fontSize: Get.width * 0.010,
                        color: AppColors.buttonColor,
                        fontWeight: AppFontWeights.medium),
                    SizedBox(width: Get.height * 0.003),
                    Icon(Icons.arrow_forward, color: AppColors.buttonColor),
                  ],
                ),
              ),
            ],
          ),
          Container(
            width: Get.width * 0.09,
            height: Get.width * 0.09,
            decoration: BoxDecoration(
              color:  Color(0xffFED700),
              shape: BoxShape.circle,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CommonText(text:"Save Upto",
                    fontSize: Get.width * 0.012,
                    color: AppColors.buttonColor,
                    fontWeight: AppFontWeights.medium),
                CommonText(text:"50%\nOFF",
                  fontSize: Get.width * 0.018,
                  color: AppColors.buttonColor,
                  fontWeight: AppFontWeights.bold,letterSpacing: 1.9.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
