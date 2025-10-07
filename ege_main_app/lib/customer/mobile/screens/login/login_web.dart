import 'dart:async';

import 'package:ege_main_app/customer/controller/login/login_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/onboarding/web_onboarding/web_onboarding_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/sign_up/sign_up_responsive.dart';
import 'package:ege_main_app/customer/mobile/screens/tell_us_about_your_self/tell_us_about_your_self_screen.dart';
import 'package:ege_main_app/customer/web_updated/screens/screens/c_web_home_screen.dart';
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

import '../../../web/screen/order/c_web_order_screen.dart';
import '../../../web/screen/web_customer_home_screen.dart';

class LoginWeb extends StatefulWidget {
  const LoginWeb({super.key});

  @override
  State<LoginWeb> createState() => _LoginWebState();
}

class _LoginWebState extends State<LoginWeb> {
  LoginController loginController = Get.put(LoginController());
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();


  @override
  void initState() {
    super.initState();
    // Auto-scroll pageview every 5 seconds
    Timer.periodic(Duration(seconds: 5), (timer) {
      if (mounted) {
        setState(() {
          loginController.currentPage.value = (loginController.currentPage.value + 1) % loginController.pageViewData.length;
        });
        loginController.pageController.animateToPage(
          loginController.currentPage.value,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: Row(
        children: [
          // Left Side - Login Form
          Expanded(
            child: loginView(),
          ),
          Expanded(
            child: WebOnboardingScreen(),
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    loginController.pageController.dispose();
    loginController.mobileController.dispose();
    loginController.mobileFocusNode.dispose();
    super.dispose();
  }

  Widget loginView() {
    return Padding(
      padding: AppDimensions.webPaddingHorizontalXLarge,
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacing.height(60),
              Row(
                children: [
                  getSvgImage(ImagePath.appLogoGreenMagenta, height: 44, width: 44),
                  Spacing.width(12),
                  CommonText(
                    text: 'EGE',
                    fontSize: 26,
                    fontWeight: AppFontWeights.bold,
                  ),
                ],
              ),
              Spacing.height(155),
              CommonText(
                text: "Login to your account",
                fontSize: 32,
                fontWeight: AppFontWeights.bold,
              ),
              Spacing.height(30),
              CustomTextField(
                controller: loginController.emailController,
                hintText: 'Mobile number',
                focusedPrefixIconColor: AppColors.buttonColor,
                keyboardType: TextInputType.number,
                inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                ],
                onChanged: (value) {
                  _formKey.currentState!.validate();
                },
                validator: (phone) {
                  if (phone == null || phone.isEmpty) {
                    return 'Please enter mobile number';
                  }
                  if (phone.length < 10) {
                    return 'Please enter valid mobile number';
                  }
                  return null;
                },
              ),
              Spacing.height(15),
              CustomTextField(
                controller: loginController.passwordController,
                hintText: 'Password',
                isPassword: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  if (!RegExp(r'[A-Z]').hasMatch(value)) {
                    return 'Password must contain at least one uppercase letter';
                  }
                  if (!RegExp(r'[a-z]').hasMatch(value)) {
                    return 'Password must contain at least one lowercase letter';
                  }
                  if (!RegExp(r'\d').hasMatch(value)) {
                    return 'Password must contain at least one number';
                  }
                  if (!RegExp(r'[!@#\$&*~]').hasMatch(value)) {
                    return 'Password must contain at least one special character (!@#\$&*~)';
                  }
                  return null;
                },
              ),
              Spacing.height(24),
              Obx(
                () {
                  return Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          loginController.rememberMe.value = !loginController.rememberMe.value;
                        },
                        child: Row(
                          children: [
                            Container(
                              width: 24.w,
                              height: 24.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: loginController.rememberMe.value ? AppColors.pinkMagenta : AppColors.transparent,
                                border: Border.all(
                                  color: loginController.rememberMe.value ? AppColors.pinkMagenta : AppColors.lightGray,
                                  width: 2,
                                ),
                              ),
                              child: loginController.rememberMe.value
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
                          _showResetPasswordDialog(context);
                          print('Forgot Password tapped');
                        },
                        child: CommonText(
                          text: "Forgot Password?",
                          color: AppColors.pinkMagenta,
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
                  backgroundColor: loginController.isLoginEnabled.value ? AppColors.pinkMagenta : AppColors.lightPinkMagenta, // Blue until valid
                  // backgroundColor: loginController.isLoginEnabled.value ? AppColors.pinkMagenta : AppColors.lightGreen, // Blue until valid
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      loginController.login(context);
                    }
                    // if (loginController.isLoginEnabled.value) {
                    //   print('Login attempted');
                    //   print('Mobile: ${loginController.webMobileNumberController.text}');
                    //   print('Remember Me: ${loginController.rememberMe.value}');
                    // }
                  },
                );
              }),
              Spacing.height(32),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 1,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.transparent,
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
                      text: "Or login with",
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
                            AppColors.transparent,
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
                      backgroundColor: AppColors.transparent,
                      textColor: AppColors.buttonColor,
                      borderColor: AppColors.lightGray,
                      icon: getSvgImage("google_icons.svg", height: 30.h, width: 30.w),
                      onPressed: () {
                        Get.to(EgeOnboardingFlow());
                        print('Continue with Google');
                      },
                    ),
                  ),
                  Spacing.width(12),
                  Expanded(
                    child: CommonButton(
                      text: 'Apple',
                      backgroundColor: AppColors.transparent,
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
                    text: 'Don\'t have an account? ',
                    fontSize: 14,
                    color: AppColors.slateGray,
                  ),
                  GestureDetector(
                    onTap: () {
                      print('Sign up');
                      Get.to(SignUpResponsive());
                    },
                    child: CommonText(
                      text: 'Get Started',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.pinkMagenta,
                    ),
                  ),
                ],
              ),
              Spacing.height(60),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      print('Sign up');
                      // Get.to(WebCustomerHomeScreen());
                      Get.to(WebUpdatedHomeScreen());
                    },
                    child: CommonText(
                      text: 'Guest User',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.pinkMagenta,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showResetPasswordDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return egeResetPasswordDialog(
          () {},
        );
      },
    );
  }

  Widget egeResetPasswordDialog(VoidCallback? onReturnToLogin) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Container(
        width: 400.w,
        padding: AppDimensions.paddingAllXLarge,
        color: AppColors.backGroundColor,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with logo and close button
            Obx(
              () {
                if (loginController.webResetPassCheck.value == true) {
                  return Center(
                    child: Column(
                      children: [
                        getSvgImage("web_password_success.svg", width: 150.w, height: 130.h),
                        Spacing.height(32),
                        CommonText(
                          text: 'Your successfully changed\nyour password',
                          fontSize: AppDimensions.fontXLarge,
                          textAlign: TextAlign.center,
                          fontWeight: AppFontWeights.bold,
                          color: AppColors.blueColor,
                        ),
                        Spacing.height(10),
                        CommonText(
                          text: 'Commodo gravida eget ultricies sed in lacus.\nCommodo, tellus duis eros pellentesque.',
                          fontSize: AppDimensions.fontXMedium,
                          textAlign: TextAlign.center,
                          fontWeight: AppFontWeights.medium,
                          color: AppColors.slateGray,
                        ),
                        Spacing.height(10),
                      ],
                    ),
                  );
                } else if (loginController.webNewPassCheck.value == true) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonText(
                        text: 'Create new password',
                        fontSize: AppDimensions.fontXLarge,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.blueColor,
                      ),
                      Spacing.height(16),
                      CommonText(
                        text: 'Please enter a new password. Your new password must be different from previous password.',
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.slateGray,
                      ),
                      Spacing.height(20),
                      CustomTextField(
                        controller: loginController.newPasswordController,
                        hintText: 'New Password',
                        isPassword: true,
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
                      Spacing.height(15),
                      CustomTextField(
                        controller: loginController.confirmPasswordController,
                        hintText: 'Confirm password',
                        isPassword: true,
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
                    ],
                  );
                } else {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: InkWell(
                          onTap: () {
                            Get.back();
                          },
                          child: Icon(
                            Icons.close,
                            color: Colors.grey,
                            size: 20,
                          ),
                        ),
                      ),
                      Spacing.height(10),
                      Row(
                        children: [
                          getSvgImage(ImagePath.appLogoGreenMagenta, height: 40, width: 40),
                          Spacing.width(12),
                          CommonText(
                            text: 'EGE',
                            fontSize: AppDimensions.fontXLarge,
                            fontWeight: AppFontWeights.bold,
                          ),
                        ],
                      ),
                      Spacing.height(32),
                      CommonText(
                        text: 'Reset your password',
                        fontSize: AppDimensions.fontXLarge,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.blueColor,
                      ),
                      Spacing.height(16),
                      CommonText(
                        text: 'Enter the email address associated with your account and we\'ll send you a link to reset your password.',
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.slateGray,
                      ),
                      Spacing.height(20),
                      CustomTextField(
                        controller: loginController.mobileController,
                        focusNode: loginController.mobileFocusNode,
                        hintText: 'Mobile number',
                        focusedPrefixIconColor: AppColors.buttonColor,
                        keyboardType: TextInputType.number,
                        onChanged: (value) {
                          loginController.update(); // Manual update
                        },
                        validator: (phone) {
                          if (phone == null || phone.isEmpty) {
                            return 'Please enter mobile number';
                          }
                          if (phone.length < 10) {
                            return 'Please enter valid mobile number';
                          }
                          return null;
                        },
                      ),
                      Spacing.height(24),
                      InkWell(
                        onTap: onReturnToLogin ?? () => Get.back(),
                        child: CommonText(
                          text: 'Return to login',
                          fontSize: AppDimensions.fontSmall,
                          fontWeight: AppFontWeights.bold,
                          color: AppColors.pinkMagenta,
                        ),
                      ),
                    ],
                  );
                }
              },
            ),
            Spacing.height(20),
            Obx(() => CommonButton(
                  width: double.infinity,
                  text: loginController.webResetPassCheck.value == true
                      ? "Back to Login"
                      : loginController.webNewPassCheck.value
                          ? 'Reset Password'
                          : 'Continue',
                  backgroundColor: loginController.isMobileValid.value ? AppColors.pinkMagenta : AppColors.lightPinkMagenta,
                  // backgroundColor: loginController.isMobileValid.value ? AppColors.pinkMagenta : AppColors.lightGreen,
                  onPressed: loginController.isMobileValid.value
                      ? () async {
                    await loginController.forgotPassword(loginController.mobileController.text);
                    // loginController.forgotPassword(loginController.mobileController.text);
                    //       if (loginController.webResetPassCheck.value == true) {
                    //        await loginController.forgotPassword(loginController.mobileController.text);
                    //         Get.back();
                    //       } else if (loginController.webNewPassCheck.value == true) {
                    //         loginController.webResetPassCheck.value = true;
                    //         print("webResetPassCheck===>${loginController.webResetPassCheck.value}");
                    //       } else {
                    //         loginController.webNewPassCheck.value = true;
                    //         print("webNewPassCheck===>${loginController.webNewPassCheck.value}");
                    //       }
                        }
                      : null,
                )),
          ],
        ),
      ),
    );
  }
}
