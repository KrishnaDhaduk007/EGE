import 'package:ege_main_app/customer/mobile/screens/home/customer_mobile_home_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class FaceRecognitionScreen extends StatefulWidget {
  const FaceRecognitionScreen({super.key});

  @override
  State<FaceRecognitionScreen> createState() => _FaceRecognitionScreenState();
}

class _FaceRecognitionScreenState extends State<FaceRecognitionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: AppColors.backGroundColor,
      // appBar: AppBar(
      //   backgroundColor: Colors.white,
      //   elevation: 0,
      //   leading: IconButton(
      //     icon: const Icon(Icons.arrow_back, color: Colors.black),
      //     onPressed: () => Navigator.pop(context),
      //   ),
      // ),
      // body: Column(
      //   mainAxisAlignment: MainAxisAlignment.center,
      //   children: [
      //     Spacing.height(100),
      //     getSvgImage("face_image.svg", height: 120, width: 120),
      //     Spacing.height(10),
      //     CommonText(
      //       text: 'Password Updated!',
      //       fontSize: AppDimensions.fontXLarge,
      //       color: AppColors.buttonColor,
      //       fontWeight: AppFontWeights.bold,
      //     ),
      //     Spacing.height(8),
      //     CommonText(
      //       text: 'Your password has been set up\nsuccessfully.',
      //       textAlign: TextAlign.center,
      //       fontSize: AppDimensions.fontMedium,
      //       color: AppColors.blueLightGray,
      //     ),
      //     Spacer(),
      //   ],
      // ),
      backgroundColor: AppColors.backGroundColor,
      appBar: AppBar(
        backgroundColor:AppColors.backGroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: AppDimensions.paddingHorizontalXMedium,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacing.height(110),
            getSvgImage("face_image.svg", height: 120, width: 120),
            Spacing.height(10),
            CommonText(
              text: AppTexts.faceRecognition,
              fontSize: AppDimensions.fontXLarge,
              color: AppColors.buttonColor,
              fontWeight: AppFontWeights.bold,
            ),
            Spacing.height(8),
            CommonText(
              text: AppTexts.verifyPersonalData,
              textAlign: TextAlign.center,
              fontSize: AppDimensions.fontMedium,
              color: AppColors.blueLightGray,
            ),
            Spacer(),
            Spacing.height(16),
            CommonButton(width: double.infinity, text: AppTexts.faceVerification, onPressed: () {
              Get.to(CustomerMobileHomeScreen());
            }),
            Spacing.height(30),
          ],
        ),
      ),
    );
  }
}
