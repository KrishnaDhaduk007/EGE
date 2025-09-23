import 'package:flutter/material.dart';
import 'package:ege_main_app/customer/controller/login/login_controller.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class WebOnboardingScreen extends StatefulWidget {
  const WebOnboardingScreen({super.key});

  @override
  State<WebOnboardingScreen> createState() => _WebOnboardingScreenState();
}

class _WebOnboardingScreenState extends State<WebOnboardingScreen> {
  LoginController loginController = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF2D8B57),
      padding: const EdgeInsets.all(60),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: PageView.builder(
              controller: loginController.pageController,
              onPageChanged: (index) {
                loginController.currentPage.value = index;
              },
              itemCount: loginController.pageViewData.length,
              itemBuilder: (context, index) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Image with error handling
                    getAssetImage(
                      "login_logo.png",
                      height: 400,
                      width: 531,
                    ),
                    Spacing.height(40),

                    // Title
                    CommonText(
                      text: loginController.pageViewData[index]['title']!,
                      textAlign: TextAlign.center,
                      fontSize: 40,
                      color: AppColors.backGroundColor,
                      fontWeight: AppFontWeights.bold,
                    ),
                    Spacing.height(20),

                    // Description
                    CommonText(
                      text: loginController.pageViewData[index]['description']!,
                      textAlign: TextAlign.center,
                      fontSize: 18.sp,
                      color: AppColors.backGroundColor,
                      fontWeight: AppFontWeights.medium,
                    ),
                  ],
                );
              },
            ),
          ),
          Spacing.height(25),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              loginController.pageViewData.length,
              (index) => Container(
                margin: EdgeInsets.symmetric(horizontal: 2),
                width: 9.w,
                height: 9.h,
                decoration: BoxDecoration(
                    color: loginController.currentPage.value == index ? AppColors.backGroundColor : Colors.white.withOpacity(0.4), shape: BoxShape.circle),
              ),
            ),
          ),
          Spacing.height(40),
        ],
      ),
    );
  }
}
