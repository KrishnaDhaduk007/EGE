import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/login/farmer_login_controller .dart';

class FarmerEnterNewPasswordScreen extends StatefulWidget {
  const FarmerEnterNewPasswordScreen({super.key});

  @override
  State<FarmerEnterNewPasswordScreen> createState() => _FarmerEnterNewPasswordScreenState();
}

class _FarmerEnterNewPasswordScreenState extends State<FarmerEnterNewPasswordScreen> {
  final FarmerLoginController loginController = Get.put(FarmerLoginController());
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void clearPasswordFields() {
    loginController.newPasswordController.clear();
    loginController.confirmPasswordController.clear();
    loginController.isResetEnabled.value = false;
  }

  @override
  void dispose() {
    clearPasswordFields();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        clearPasswordFields();
        return true;
      },
      child: Scaffold(
        appBar: FCommonAppBar(
          fontSize: 18,
          textColor: AppColors.buttonColor,
          iconColor: AppColors.buttonColor,
          isAuth: true,showGradient: true,
          backgroundColor: AppColors.transparent,
        ),
        backgroundColor: AppColors.backGroundColor,
        body: Stack(
          children: [
            Divider(
              color: AppColors.borderColor,
            ),
            SingleChildScrollView(
              child: Padding(
                padding: AppDimensions.paddingAllXMedium,
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Spacing.height(30),
                      CommonText(
                        text: AppTexts.createNewPassword,
                        fontSize: AppDimensions.fontXLarge,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.blueColor,
                      ),
                      Spacing.height(16),
                      CommonText(
                        text: AppTexts.pleaseEnterNewPassword,
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.slateGray,
                      ),
                      Spacing.height(25),
                      FCustomTextField(
                        controller: loginController.newPasswordController,
                        hintText: AppTexts.newPassword,
                        suffixIconColor: AppColors.slateGray,
                        isPassword: true,
                        fillColorCheck: true,
                        fillColor: AppColors.gray,
                        focusedBorderColor: AppColors.pinkMagenta,
                        onChanged: (value) {
                          _formKey.currentState!.validate();
                          loginController.checkResetEnabled();
                        },
                        validator: validatePassword,
                        // focusedBorderColor: AppColors.greenColor,
                        // validator: (value) {
                        //   if (value == null || value.isEmpty) {
                        //     return 'Please enter your password';
                        //   }
                        //   if (value.length < 8) {
                        //     return 'Your password needs to be at least 8 characters long. Includes some words and phrases to make it even safer';
                        //   }
                        //   return null;
                        // },
                      ),
                      Spacing.height(15),
                      FCustomTextField(
                        controller: loginController.confirmPasswordController,
                        hintText: AppTexts.confirmPassword,
                        isPassword: true,
                        fillColorCheck: true,
                        fillColor: AppColors.gray,
                        suffixIconColor: AppColors.slateGray,
                        focusedBorderColor: AppColors.pinkMagenta,
                        // focusedBorderColor: AppColors.greenColor,
                        onChanged: (value) {
                          _formKey.currentState!.validate();
                          loginController.checkResetEnabled();
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppTexts.pleaseConfirmYourPassword;
                          }
                          if (value != loginController.newPasswordController.text) {
                            return AppTexts.passwordMismatch;
                          }
                          return null;
                        },
                      ),
                      Spacing.height(30),
                      Obx(() => CommonButton(
                        width: double.infinity,
                        text: 'Reset Password',
                        isLoading: loginController.isResetLoading.value,
                        backgroundColor: loginController.isResetEnabled.value
                            ? AppColors.pinkMagenta
                            : AppColors.lightPinkMagenta,
                        onPressed: () {
                          if (loginController.isResetEnabled.value && _formKey.currentState!.validate()) {
                            loginController.resetPassword();
                          }
                        },
                      ))
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
