import 'package:ege_main_app/customer/controller/login/login_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/login/login_responsive.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PasswordUpdatedScreen extends StatefulWidget {
  const PasswordUpdatedScreen({super.key});

  @override
  _PasswordUpdatedScreenState createState() => _PasswordUpdatedScreenState();
}

class _PasswordUpdatedScreenState extends State<PasswordUpdatedScreen> {
  final LoginController controller = Get.find();
  @override
  void initState() {
    super.initState();
    controller.startCountdown();
  }

  @override
  void dispose() {
    controller.timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backGroundColor,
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
            Spacing.height(100),
            /// Added 01/09
            getSvgImage("password_upsated.svg"),
            // getSvgImage("password_updated.svg"),
            CommonText(
              text: 'Password Updated!',
              fontSize: AppDimensions.fontXLarge,
              color: AppColors.buttonColor,
              fontWeight: AppFontWeights.bold,
            ),
            Spacing.height(8),
            CommonText(
              text: 'Your password has been set up\nsuccessfully.',
              textAlign: TextAlign.center,
              fontSize: AppDimensions.fontMedium,
              color: AppColors.blueLightGray,
            ),
            Spacer(),
            Obx(
              () {
                return RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: AppDimensions.fontMedium,
                      color: AppColors.buttonColor,
                      fontWeight: FontWeight.normal,
                    ),
                    children: [
                      TextSpan(text: 'Redirecting sign in page in '),
                      TextSpan(
                        text: '${controller.secondsRemaining.value}',
                        style: TextStyle(
                          color: AppColors.darkOrange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(text: ' sec'),
                    ],
                  ),
                );
              },
            ),
            Spacing.height(16),
            CommonButton(
                width: double.infinity,
                text: 'Back to Sign In',
                onPressed: () {
                  Get.to(LoginResponsive());
                }),
            Spacing.height(20),
          ],
        ),
      ),
    );
  }
}
