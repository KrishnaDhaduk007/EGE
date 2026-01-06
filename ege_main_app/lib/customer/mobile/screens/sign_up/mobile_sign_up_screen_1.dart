import 'package:ege_main_app/config/app_config.dart';
import 'package:ege_main_app/customer/controller/sign_up/sign_up_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/login/mobile_login_screen_1.dart';
import 'package:ege_main_app/farmer/background_container_screen.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class MobileSignUpScreen1 extends StatefulWidget {
  const MobileSignUpScreen1({super.key});

  @override
  State<MobileSignUpScreen1> createState() => _MobileSignUpScreen1State();
}

class _MobileSignUpScreen1State extends State<MobileSignUpScreen1> {
  final DSignUpController dSignUpController = Get.put(DSignUpController());
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: FCommonAppBar(
        fontSize: AppDimensions.fontXMedium + 2.sp,
        shadowColor: AppColors.transparent,
        backgroundColor: AppColors.pinkMagenta,
        isAuth: true,
        isAuthSection: true,
        showGradient: false,
      ),
      body: Stack(
        children: [
          // const AssetVideoPlayer(),
          BackgroundContainer(
            child: SingleChildScrollView(
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Spacing.height(10),
                        InkWell(
                          child: Icon(Icons.close, color: AppColors.backGroundColor, size: AppDimensions.fontXLarge),
                          onTap: () => Navigator.pop(context),
                        ),
                        Spacing.height(15),
                        CommonText(text: AppTexts.welcome, fontSize: 24.sp, videoScreenCheck: false, fontWeight: FontWeight.bold,color: AppColors.backGroundColor,),
                        Spacing.height(5),
                        CommonText(videoScreenCheck: false, text: AppTexts.letsGetStarted, fontSize: AppDimensions.fontMedium, color: AppColors.backGroundColor),
                        Spacing.height(20),
                        CustomTextField(
                          controller: dSignUpController.fullNameController,
                          hintText: AppTexts.fullName,
                          prefixIcon: Icons.person,
                          prefixIconColor: AppColors.blueLightGray,
                          focusedPrefixIconColor: AppColors.buttonColor,
                          focusedBorderColor: AppColors.pinkMagenta,
                          keyboardType: TextInputType.name,
                          fillColor: AppColors.gray,                          videoScreen: false,
                          validator: (value) => validateName(value, fieldName: AppTexts.firstName),
                          onChanged: (value) {
                            dSignUpController.validateSignUpFields();
                          },
                        ),
                        Spacing.height(15),
                        // CustomTextField(
                        //   controller: dSignUpController.emailController,
                        //   hintText: 'Email',
                        //   videoScreen: true,
                        //   prefixIcon: Icons.email_outlined,
                        //   prefixIconColor: AppColors.backGroundColor,
                        //   focusedPrefixIconColor: AppColors.backGroundColor,
                        //   keyboardType: TextInputType.emailAddress,
                        //   onChanged: (value) {
                        //     dSignUpController.validateSignUpFields();
                        //   },
                        //   validator: (email) {
                        //     if (email == null || (!isValidEmail(email, isRequired: true))) {
                        //       return 'Please enter valid email';
                        //     }
                        //     return null;
                        //   },
                        // ),
                        CustomTextField(
                          controller: dSignUpController.emailOrMobileController,
                          hintText: AppTexts.emailOrMobile,
                          videoScreen: false,
                          prefixIcon: Icons.email_outlined,
                          prefixIconColor: AppColors.blueLightGray,
                          focusedPrefixIconColor: AppColors.buttonColor,
                          keyboardType: TextInputType.emailAddress,
                          fillColor: AppColors.gray,
                          onChanged: (value) {
                            dSignUpController.validateSignUpFields();
                          },
                          validator: validateEmailOrMobile,
                        ),
                        Spacing.height(15),
                        CustomTextField(
                          controller: dSignUpController.passwordController,
                          hintText: AppTexts.password,
                          videoScreen: false,
                          prefixIcon: Icons.lock_outline,
                          isPassword: true,
                          fillColor: AppColors.gray,
                          prefixIconColor: AppColors.blueLightGray,
                          focusedPrefixIconColor: AppColors.buttonColor,
                          validator: validatePassword,
                          onChanged: (value) {
                            dSignUpController.validateSignUpFields();
                          },
                        ),
                        if (AppConfig.appFlavor == AppFlavor.delivery) ...[
                          Spacing.height(17),
                          CustomTextField(
                            controller: dSignUpController.pinCodeController,
                            hintText: AppTexts.pinCode,
                            videoScreen: false,
                            prefixIcon: Icons.location_on_outlined,
                            fillColor: AppColors.gray,
                            prefixIconColor: AppColors.blueLightGray,
                            focusedPrefixIconColor: AppColors.buttonColor,
                            keyboardType: TextInputType.number,
                            validator: validatePinCode,
                            onChanged: (value) {
                              dSignUpController.validateSignUpFields();
                            },
                          ),
                        ],
                        Spacing.height(30),
                        Obx(() {
                            return CommonButton(
                                width: double.infinity,
                                text: AppTexts.signUp,
                                videoScreenCheck: false,
                                textColor: AppColors.backGroundColor,
                                isLoading: dSignUpController.issSgnUpLogin.value,
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    dSignUpController.signUp(context);
                                  }
                                });
                          },
                        ),
                        Spacing.height(30),
                        // Row(
                        //   children: [
                        //     Expanded(
                        //       child: Container(
                        //         height: 1.5,
                        //         decoration: BoxDecoration(
                        //           gradient: LinearGradient(
                        //             colors: [
                        //               Colors.transparent,
                        //               AppColors.backGroundColor.withOpacity(0.3),
                        //               AppColors.backGroundColor.withOpacity(0.6),
                        //               AppColors.backGroundColor,
                        //             ],
                        //             stops: const [0.0, 0.3, 0.7, 1.0],
                        //           ),
                        //         ),
                        //       ),
                        //     ),
                        //     Container(
                        //       padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium),
                        //       child: CommonText(
                        //         text: AppTexts.orSignUpWith,
                        //         fontSize: 14,
                        //         videoScreenCheck: false,
                        //       ),
                        //     ),
                        //     Expanded(
                        //       child: Container(
                        //         height: 1.5,
                        //         decoration: BoxDecoration(
                        //           gradient: LinearGradient(
                        //             colors: [
                        //               AppColors.backGroundColor,
                        //               AppColors.backGroundColor.withOpacity(0.6),
                        //               AppColors.backGroundColor.withOpacity(0.3),
                        //               Colors.transparent,
                        //             ],
                        //             stops: const [0.0, 0.3, 0.7, 1.0],
                        //           ),
                        //         ),
                        //       ),
                        //     ),
                        //   ],
                        // ),
                        // Spacing.height(27),
                        // Row(
                        //   children: [
                        //     Expanded(
                        //       child: CommonButton(
                        //         text: AppTexts.google,
                        //         backgroundColor: Colors.transparent,
                        //         textColor: AppColors.backGroundColor,
                        //         borderColor: AppColors.lightGray,
                        //         icon: getSvgImage("google_icons.svg", height: 23.h, width: 23.w),
                        //         onPressed: () {},
                        //       ),
                        //     ),
                        //     Spacing.width(12),
                        //     Expanded(
                        //       child: CommonButton(
                        //         text: AppTexts.apple,
                        //         backgroundColor: Colors.transparent,
                        //         textColor: AppColors.backGroundColor,
                        //         borderColor: AppColors.lightGray,
                        //         icon: Icon(
                        //           Icons.apple,
                        //           color: Colors.black,
                        //           size: 26,
                        //         ),
                        //         onPressed: () {},
                        //       ),
                        //     ),
                        //   ],
                        // ),
                        // Spacing.height(80),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CommonText(text: AppTexts.donTHaveAnAccount, fontSize: AppDimensions.fontMedium, videoScreenCheck: false),
                            GestureDetector(
                              onTap: () {
                                Get.to(MobileLoginScreen1());
                              },
                              child: CommonText(
                                text: AppTexts.signIn, fontSize: AppDimensions.fontMedium, fontWeight: FontWeight.w600, color: AppColors.darkOrange
                              ),
                            ),
                          ],
                        ),
                        Spacing.height(30),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
