import 'package:ege_main_app/customer/mobile/screens/login/login_responsive.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 450.h,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/Rectangle 4232.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.white.withOpacity(0.3),
                      Colors.white.withOpacity(0.7),
                      Colors.white.withOpacity(0.95),
                    ],
                    stops: const [0.0, 0.4, 0.7, 1.0],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CommonText(
                      text: AppTexts.ege,
                      textAlign: TextAlign.center,
                      fontSize: 27,
                      fontWeight: FontWeight.w800,
                      color: AppColors.buttonColor,
                    ),
                    Spacing.height(5),
                  ],
                ),
              ),
            ),
            CommonText(
              text: AppTexts.oneBestAppForAllNeeds,
              textAlign: TextAlign.center,
              fontSize: 13,
              color: AppColors.blueLightGray,
            ),
            Spacing.height(30),

            // Authentication buttons container
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
              child: Column(
                children: [
                  // Continue with Email button

                  CommonButton(
                    width: double.infinity,
                    text: AppTexts.continueWithEmail,
                    backgroundColor: Colors.transparent,
                    textColor: AppColors.buttonColor,
                    borderColor: AppColors.lightGray,
                    icon: Icon(
                      Icons.email_outlined,
                      color: Colors.black,
                      size: 22,
                    ),
                    onPressed: () {
                      print('Continue with Email pressed');
                    },
                  ),
                  const SizedBox(height: 20),
                  CommonButton(
                    width: double.infinity,
                    text:AppTexts.continueWithGoogle,
                    backgroundColor: Colors.transparent,
                    textColor: AppColors.buttonColor,
                    borderColor: AppColors.lightGray,
                    icon: getSvgImage("google_icons.svg", height: 23.h, width: 23.w),
                    onPressed: () {
                      print('Continue with Google');
                    },
                  ),
                  const SizedBox(height: 20),
                  CommonButton(
                    width: double.infinity,
                    text: AppTexts.continueWithApple ,
                    backgroundColor: Colors.transparent,
                    textColor: AppColors.buttonColor,
                    borderColor: AppColors.lightGray,
                    icon: Icon(
                      Icons.apple,
                      color: Colors.black,
                      size: 26,
                    ),
                    onPressed: () {
                      print('Continue with Apple');
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CommonText(
                  text: '${AppTexts.alreadyHaveAccount} ',
                  fontSize: 14,
                ),
                GestureDetector(
                  onTap: () {
                    print('Sign In');
                    Get.to(LoginResponsive());
                  },
                  child: CommonText(
                    text: AppTexts.signIn,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.darkOrange,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            // Bottom home indicator
            Container(
              width: 140,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
