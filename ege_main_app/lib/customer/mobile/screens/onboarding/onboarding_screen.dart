import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/customer/controller/onboarding/onboarding_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/lets_get_started/lets_get_started_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  final OnboardingController controller = Get.put(OnboardingController());
  final PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Obx(
                () {
                  return PageView.builder(
                    controller: pageController,
                    itemCount: controller.onboardingPages.length,
                    onPageChanged: (index) => controller.currentPage.value = index,
                    itemBuilder: (context, index) {
                      final data = controller.onboardingPages[index];
                      return Padding(
                        padding: AppDimensions.paddingHorizontalXMedium,
                        child: Column(
                          children: [
                            Spacing.height(40),
                            getAssetImage(data.image, height: 300),
                            Spacing.height(30),
                            CommonText(
                              text: data.title,
                              textAlign: TextAlign.center,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.buttonColor,
                            ),
                            Spacing.height(16),
                            CommonText(
                              text: data.description,
                              textAlign: TextAlign.center,
                              fontSize: 13,
                              color: AppColors.blueLightGray,
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            Obx(() => _buildIndicator(controller)),
            Spacing.height(20),
            _buildGetStartedButton(),
            Spacing.height(30),
            _buildTermsText(),
            Spacing.height(40),
          ],
        ),
      ),
    );
  }

  Widget _buildIndicator(OnboardingController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(controller.onboardingPages.length, (index) {
        return Obx(() {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 5),
            height: 6.h,
            width: controller.currentPage.value == index ? 32.w : 6.w,
            decoration: BoxDecoration(
              color: controller.currentPage.value == index ? AppColors.buttonColor : Colors.black26,
              borderRadius: BorderRadius.circular(4),
            ),
          );
        });
      }),
    );
  }

  Widget _buildGetStartedButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
      child: CommonButton(
        width: double.infinity,
        text: AppTexts.getStarted,
        onPressed: () {
          if (controller.currentPage.value < controller.onboardingPages.length - 1) {
            pageController.animateToPage(
              controller.currentPage.value + 1,
              duration: const Duration(milliseconds: 500),
              curve: Curves.ease,
            );
          } else {
            Get.to(const GetStartedScreen());
          }
        },
      ),
    );
  }

  Widget _buildTermsText() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
      child: Text.rich(
        TextSpan(
          text: AppTexts.getStartedAgreement,
          style: TextStyle(fontSize: 11.sp, color: AppColors.buttonColor),
          children: [
            TextSpan(
              text: AppTexts.termsOfService,
              style: TextStyle(color: AppColors.darkOrange),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  launchURL(ApiConstant.termsOfServiceUrl);},
            ),
            TextSpan(text: ' ${AppTexts.and} '),
            TextSpan(
              text: '${AppTexts.privacyPolicy}.',
              style: TextStyle(color: AppColors.darkOrange),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  launchURL(ApiConstant.privacyUrl);
                },
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }}
