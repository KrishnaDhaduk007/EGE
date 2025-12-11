import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/screen/login/login_screen.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class FarmerSuccessStateScreen extends StatefulWidget {
  const FarmerSuccessStateScreen({super.key});

  @override
  State<FarmerSuccessStateScreen> createState() => _FarmerSuccessStateScreenState();
}

class _FarmerSuccessStateScreenState extends State<FarmerSuccessStateScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FCommonAppBar(
        fontSize: 18,
        textColor: AppColors.buttonColor,
        iconColor: AppColors.buttonColor,
        backgroundColor: AppColors.backGroundColor,
        isAuth: true,showGradient: true,isAuthSection: true,
      ),
      backgroundColor: Color(0xffF9FAFB),
      body: Column(
        children: [
          Divider(
            color: AppColors.borderColor,
          ),
          Padding(
            padding: AppDimensions.paddingAllXLarge,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.backGroundColor,
                borderRadius: BorderRadius.circular(16.r),
              ),
              padding: AppDimensions.paddingAllMedium,
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: InkWell(
                      onTap: () {
                        Get.offAll(LoginScreen());
                      },
                      child:  Icon(Icons.close, color: AppColors.closeColor)
                    ),
                  ),
                  Spacing.height(20),
                  getSvgImage(ImagePath.webPasswordSuccessPinkSvg, width: 123.w, height: 108.h),
                  Spacing.height(25),
                  CommonText(
                    text: AppTexts.yourSuccessfullyChangedYourPassword,
                    fontSize: 20,
                    textAlign: TextAlign.center,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.blueColor,
                  ),
                  Spacing.height(10),
                  CommonText(
                    text: AppTexts.commodoGravidaEgeTUltriciesSedIn,
                    fontSize: AppDimensions.fontMedium,
                    textAlign: TextAlign.center,
                    fontWeight: AppFontWeights.medium,
                    color: AppColors.slateGray,
                  ),
                  Spacing.height(20),
                  CommonButton(
                    width: double.infinity,
                    text: AppTexts.backToLogin,
                    backgroundColor: AppColors.pinkMagenta,
                    onPressed: () {
                      Get.offAll(LoginScreen());
                    },
                  ),
                  Spacing.height(10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
