import 'package:ege_main_app/customer/controller/login/login_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/forgot_password/success_new_password_screen.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerMobileEnterNewPasswordScreen extends StatefulWidget {
  const CustomerMobileEnterNewPasswordScreen({super.key});

  @override
  State<CustomerMobileEnterNewPasswordScreen> createState() => _CustomerMobileEnterNewPasswordScreenState();
}

class _CustomerMobileEnterNewPasswordScreenState extends State<CustomerMobileEnterNewPasswordScreen> {
  final LoginController loginController = Get.find();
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
        appBar: CommonAppBar(
          leading: InkWell(
            splashColor: Colors.transparent,
            onTap: () {
              clearPasswordFields();
              Get.back();
            },
            child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
          ),
          showGradient: true,
          title: "",
          actions: [],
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
                      CustomTextField(
                        controller: loginController.newPasswordController,
                        hintText: AppTexts.newPassword,
                        prefixIcon: Icons.lock_outline,
                        isPassword: true,
                        fillColor: AppColors.gray,
                        prefixIconColor: AppColors.slateGray,
                        focusedPrefixIconColor: AppColors.buttonColor,
                        focusedBorderColor: AppColors.pinkMagenta,
                        onChanged: (value) {
                          _formKey.currentState!.validate();
                          loginController.checkResetEnabled();
                        },
                        validator: validatePassword,
                      ),
                      Spacing.height(15),
                      CustomTextField(
                        controller: loginController.confirmPasswordController,
                        hintText: AppTexts.confirmPassword,
                        prefixIcon: Icons.lock_outline,
                        isPassword: true,
                        fillColor: AppColors.gray,
                        prefixIconColor: AppColors.slateGray,
                        focusedPrefixIconColor: AppColors.buttonColor,
                        focusedBorderColor: AppColors.pinkMagenta,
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
                        text: AppTexts.Continue,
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
