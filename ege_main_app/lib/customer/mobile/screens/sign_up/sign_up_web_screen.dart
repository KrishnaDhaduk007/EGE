import 'package:ege_main_app/customer/controller/sign_up/sign_up_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/login/login_responsive.dart';
import 'package:ege_main_app/customer/mobile/screens/onboarding/web_onboarding/web_onboarding_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/sign_up/ege_verification_dialog.dart';
import 'package:ege_main_app/customer/mobile/screens/tell_us_about_your_self/tell_us_about_your_self_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SignUpWebScreen extends StatefulWidget {
  const SignUpWebScreen({super.key});

  @override
  State<SignUpWebScreen> createState() => _SignUpWebScreenState();
}

class _SignUpWebScreenState extends State<SignUpWebScreen> {
  final DSignUpController signUpController = Get.put(DSignUpController());
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: Row(
        children: [
          // Left Side - Login Form
          Expanded(
            child: signUpView(),
          ),
          Expanded(
            child: WebOnboardingScreen(),
          )
        ],
      ),
    );
  }

  void _showVerificationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return EgeVerificationDialog(
          phoneNumber: '(671) 565-0110',
          onVerify: () {
            Get.to(EgeOnboardingFlow());
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Verification successful!'),
                backgroundColor: Color(0xFF4CAF50),
              ),
            );
          },
          onResendCode: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Verification code sent again!'),
              ),
            );
          },
        );
      },
    );
  }

  Widget signUpView() {
    return Padding(
      padding: AppDimensions.webPaddingHorizontalXLarge,
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacing.height(60),
              Row(
                children: [
                  getSvgImage(ImagePath.egeLogoNew, height: 65.h, width: 65.w),
                  // getSvgImage(ImagePath.appLogoPinkMagenta, height: 44, width: 44),
                  Spacing.width(12),
                  CommonText(
                    text: 'EGE',
                    fontSize: 26,
                    fontWeight: AppFontWeights.bold,
                  ),
                ],
              ),
              Spacing.height(100),
              CommonText(
                text: "Create your account",
                // text: "Create your EGE ID",
                fontSize: 32,
                fontWeight: AppFontWeights.bold,
              ),
              Spacing.height(30),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: signUpController.firstNameController,
                      hintText: 'First name',
                      focusedPrefixIconColor: AppColors.buttonColor,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter first name';
                        }
                        return null;
                      },
                    ),
                  ),
                  Spacing.width(10),
                  Expanded(
                    child: CustomTextField(
                      controller: signUpController.lastNameController,
                      hintText: 'Last name',
                      focusedPrefixIconColor: AppColors.buttonColor,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter last name';
                        }

                        return null;
                      },
                    ),
                  ),
                ],
              ),
              Spacing.height(20),
              CustomTextField(
                controller: signUpController.mobileNumberController,
                hintText: 'Mobile number',
                focusedPrefixIconColor: AppColors.buttonColor,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                onChanged: (value) {
                  signUpController.updateSignUpEnabled();
                  // _formKey.currentState!.validate();
                },
                validator: validateMobile,
              ),
              Spacing.height(20),
              CustomTextField(
                controller: signUpController.passwordController,
                hintText: 'Password',
                prefixIcon: Icons.lock_outline,
                isPassword: true,
                prefixIconColor: AppColors.blueLightGray,
                focusedPrefixIconColor: AppColors.buttonColor,
                // suffixIconColor: AppColors.blueLightGray,
                // focusedSuffixIconColor: AppColors.buttonColor,
                onChanged: (value) {
                  signUpController.updateSignUpEnabled();
                  // _formKey.currentState!.validate();
                },
                validator: validatePassword,
              ),
              Spacing.height(24),
              Obx(
                () {
                  return Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          signUpController.termsAndConditionsCheck.value = !signUpController.termsAndConditionsCheck.value;
                        },
                        child: Row(
                          children: [
                            Container(
                              width: 24.w,
                              height: 24.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: signUpController.termsAndConditionsCheck.value ? AppColors.pinkMagenta : Colors.transparent,
                                border: Border.all(
                                  color: signUpController.termsAndConditionsCheck.value ? AppColors.pinkMagenta : AppColors.lightGray,
                                  width: 2,
                                ),
                              ),
                              child: signUpController.termsAndConditionsCheck.value
                                  ? Center(
                                      child: Icon(
                                        Icons.check,
                                        size: 10,
                                        color: AppColors.backGroundColor,
                                      ),
                                    )
                                  : null,
                            ),
                            Spacing.width(8),
                            CommonText(
                              text: "Remember me",
                              color: AppColors.blueColor,
                              fontSize: 14,
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          // Handle forgot password
                          print('Forgot Password tapped');
                        },
                        child: CommonText(
                          text: "Forgot Password?",
                          color: AppColors.pinkMagenta,//AppColors.greenColor,
                          fontSize: AppDimensions.fontMedium,
                        ),
                      ),
                    ],
                  );
                },
              ),
              Spacing.height(40),
              Obx(() {
                return CommonButton(
                  width: double.infinity,
                  text: 'Sign in with email',
                  backgroundColor: signUpController.isLoginEnabled.value ? AppColors.pinkMagenta : AppColors.lightPinkMagenta, // Blue until valid
                  // backgroundColor: signUpController.isLoginEnabled.value ? AppColors.pinkMagenta : AppColors.lightGreen, // Blue until valid
                  onPressed: () {

                    if (_formKey.currentState!.validate()) {
                      signUpController.signUp(context);
                    }
                    // _showVerificationDialog(context);
                    // if (signUpController.isLoginEnabled.value) {
                    //   print('Login attempted');
                    //   // print('Mobile: ${signUpController.emailController.text}');
                    // }
                  },
                );
              }),
              Spacing.height(30),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 1,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            Colors.grey.withOpacity(0.3),
                            Colors.grey.withOpacity(0.6),
                            Colors.grey,
                          ],
                          stops: const [0.0, 0.3, 0.7, 1.0],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium),
                    child: CommonText(
                      text: "Or sign up with",
                      fontSize: 14,
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 1,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.grey,
                            Colors.grey.withOpacity(0.6),
                            Colors.grey.withOpacity(0.3),
                            Colors.transparent,
                          ],
                          stops: const [0.0, 0.3, 0.7, 1.0],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Spacing.height(27),
              Row(
                children: [
                  Expanded(
                    child: CommonButton(
                      text: 'Google',
                      backgroundColor: Colors.transparent,
                      textColor: AppColors.buttonColor,
                      borderColor: AppColors.lightGray,
                      icon: getSvgImage(ImagePath.googleIcons, height: 30.h, width: 30.w),
                      onPressed: () {
                        print('Continue with Google');
                      },
                    ),
                  ),
                  Spacing.width(12),
                  Expanded(
                    child: CommonButton(
                      text: 'Apple',
                      backgroundColor: Colors.transparent,
                      textColor: AppColors.buttonColor,
                      borderColor: AppColors.lightGray,
                      icon: Icon(
                        Icons.apple,
                        color: Colors.black,
                        size: 26.h,
                      ),
                      onPressed: () {
                        print('Continue with Apple');
                      },
                    ),
                  ),
                ],
              ),
              Spacing.height(30),
              Row(
                children: [
                  CommonText(
                    text: 'Already have an account? ',
                    fontSize: 14,
                    color: AppColors.slateGray,
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.to(LoginResponsive());
                      print('Sign In');
                    },
                    child: CommonText(
                      text: 'Sign In',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.pinkMagenta,
                    ),
                  ),
                ],
              ),
              Spacing.height(60),
            ],
          ),
        ),
      ),
    );
  }
}
