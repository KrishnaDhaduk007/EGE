import 'package:ege_main_app/customer/controller/login/login_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/forgot_password/success_new_password_screen.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EnterNewPasswordScreen extends StatefulWidget {
  const EnterNewPasswordScreen({super.key});

  @override
  State<EnterNewPasswordScreen> createState() => _EnterNewPasswordScreenState();
}

class _EnterNewPasswordScreenState extends State<EnterNewPasswordScreen> {
  final LoginController loginController = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: Get.back,
          child: Icon(Icons.arrow_back,color: AppColors.buttonColor),
        ),
        showGradient: true,
        title: "",
        actions: [],
      ),
      body: Padding(
        padding: AppDimensions.paddingHorizontalXMedium,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Spacing.height(20),
            CommonText(
              text: 'New Password',
              fontSize: AppDimensions.fontXLarge,
              fontWeight: FontWeight.bold,
            ),
            Spacing.height(10),
            CommonText(
              text: 'Your password must different from previous password.',
              fontSize: AppDimensions.fontMedium,
              color: AppColors.blueLightGray,
            ),
            Spacing.height(32),
            CustomTextField(
              controller: loginController.newPasswordController,
              hintText: 'New Password',
              prefixIcon: Icons.lock_outline,
              isPassword: true,
              prefixIconColor: AppColors.blueLightGray,
              focusedPrefixIconColor: AppColors.buttonColor,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your password';
                }
                if (value.length < 8) {
                  return 'Your password needs to be at least 8 characters long. Includes some words and phrases to make it even safer';
                }
                return null;
              },
            ),
            Spacing.height(8),
            CommonText(
              text: "Your password needs to be at least 8 characters long. Includes some words and phrases to make it even safer",
              color: AppColors.blueLightGray,
              fontSize: AppDimensions.fontSmall,
            ),
            Spacing.height(15),
            CustomTextField(
              controller: loginController.confirmPasswordController,
              hintText: 'Confirm password',
              prefixIcon: Icons.lock_outline,
              isPassword: true,
              prefixIconColor: AppColors.blueLightGray,
              focusedPrefixIconColor: AppColors.buttonColor,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please confirm your password';
                }
                if (value != loginController.newPasswordController.text) {
                  return 'Passwords do not match';
                }
                return null;
              },
            ),
            const Spacer(),
            CommonButton(
                width: double.infinity,
                text: 'Continue',
                onPressed: () {
                  Get.to(PasswordUpdatedScreen());
                }),
            Spacing.height(20),
          ],
        ),
      ),
    );
  }
}
