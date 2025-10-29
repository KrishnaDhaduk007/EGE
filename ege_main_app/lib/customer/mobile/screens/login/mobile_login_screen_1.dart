import 'package:ege_main_app/config.dart';
import 'package:ege_main_app/customer/controller/login/login_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/forgot_password/forgot_password_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/home/customer_mobile_home_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/sign_up/mobile_sign_up_screen_1.dart';
import 'package:ege_main_app/customer/mobile/screens/video_player/video_player_screen.dart';
import 'package:ege_main_app/delivery/screen/availability_toggle/availability_toggle_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class MobileLoginScreen1 extends StatefulWidget {
  const MobileLoginScreen1({super.key});

  @override
  State<MobileLoginScreen1> createState() => _MobileLoginScreen1State();
}

class _MobileLoginScreen1State extends State<MobileLoginScreen1> {
  LoginController loginController = Get.put(LoginController());
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const AssetVideoPlayer(), // Background video
          SingleChildScrollView(
            child: Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Spacing.height(50),
                    getSvgImage(ImagePath.egeLogoNew,
                        height: 65.h, width: 65.w),
                    // getSvgImage(ImagePath.appLogoPinkMagenta, height: 44, width: 44),
                    Spacing.height(25),
                    CommonText(
                      text: 'Welcome back!',
                      fontSize: AppDimensions.fontXLarge,
                      fontWeight: FontWeight.bold,
                      color: AppColors.backGroundColor,
                    ),
                    Spacing.height(5),
                    CommonText(
                      text: 'Please enter your details.',
                      fontSize: AppDimensions.fontMedium,
                      color: AppColors.backGroundColor,
                    ),
                    Spacing.height(30),
                    // AppConfig.appFlavor == AppFlavor.customer
                    //     ? CustomTextField(
                    //         controller: loginController.emailController,
                    //         hintText: 'Mobile Number',
                    //         videoScreen: true,
                    //         prefixIcon: Icons.phone,
                    //         prefixIconColor: AppColors.backGroundColor,
                    //         // Default color
                    //         focusedPrefixIconColor: AppColors.backGroundColor,
                    //         keyboardType: TextInputType.number,
                    //         validator: validateMobile)

                   (AppConfig.appFlavor == AppFlavor.customer || AppConfig.appFlavor == AppFlavor.delivery)
                            ? CustomTextField(
                                controller: loginController.emailController,
                                hintText: 'Email or Mobile',
                                videoScreen: true,
                                prefixIcon: Icons.person_outline,
                                prefixIconColor: AppColors.backGroundColor,
                                focusedPrefixIconColor:
                                    AppColors.backGroundColor,
                                keyboardType: TextInputType.emailAddress,
                                validator: validateEmailOrMobile,
                              )
                            : CustomTextField(
                                controller: loginController.emailController,
                                hintText: 'Email',
                                videoScreen: true,
                                prefixIcon: Icons.email_outlined,
                                prefixIconColor: AppColors.backGroundColor,
                                // Default color
                                focusedPrefixIconColor:
                                    AppColors.backGroundColor,
                                keyboardType: TextInputType.emailAddress,
                                validator: (email) {
                                  if (email == null ||
                                      (!isValidEmail(email,
                                          isRequired: true))) {
                                    return 'Please enter valid email';
                                  }
                                  return null;
                                }),
                    Spacing.height(15),
                    CustomTextField(
                      controller: loginController.passwordController,
                      hintText: 'Password',
                      videoScreen: true,
                      prefixIcon: Icons.lock_outline,
                      isPassword: true,
                      prefixIconColor: AppColors.backGroundColor,
                      focusedPrefixIconColor: AppColors.backGroundColor,
                      validator: validatePassword,
                      // suffixIconColor: AppColors.blueLightGray,
                      // focusedSuffixIconColor: AppColors.buttonColor,
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter your password';
                      //   }
                      //   if (value.length < 6) {
                      //     return 'Password must be at least 6 characters';
                      //   }
                      //   return null;
                      // },
                    ),
                    Spacing.height(15),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: InkWell(
                        onTap: () {
                          Get.to(ForgotPasswordScreen());
                        },
                        child: CommonText(
                          text: 'Forgot Password?',
                          fontSize: AppDimensions.fontMedium,
                          color: AppColors.darkOrange,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Spacing.height(30),
                    Obx(
                      () => CommonButton(
                          width: double.infinity,
                          text: 'Sign in',
                          isLoading: loginController.isLoading.value,
                          textColor: AppColors.buttonColor,
                          videoScreenCheck: true,
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              loginController.login(context);
                            }
                          }),
                    ),
                    /// Hide Social Option
                    Spacing.height(30),
                    // Row(
                    //   children: [
                    //     Expanded(
                    //       child: Container(
                    //         height: 2,
                    //         decoration: BoxDecoration(
                    //           gradient: LinearGradient(
                    //             colors: [
                    //               Colors.transparent,
                    //               Colors.white.withValues(alpha: 0.3),
                    //               Colors.white.withValues(alpha: 0.6),
                    //               // Colors.white.withOpacity(0.3),
                    //               // Colors.white.withOpacity(0.6),
                    //               AppColors.backGroundColor,
                    //             ],
                    //             stops: const [0.0, 0.3, 0.7, 1.0],
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //     Container(
                    //       padding: EdgeInsets.symmetric(
                    //           horizontal: AppDimensions.paddingMedium),
                    //       child: CommonText(
                    //         text: "Or sign in with",
                    //         videoScreenCheck: true,
                    //         fontSize: 14,
                    //       ),
                    //     ),
                    //     Expanded(
                    //       child: Container(
                    //         height: 2,
                    //         decoration: BoxDecoration(
                    //           gradient: LinearGradient(
                    //             colors: [
                    //               AppColors.backGroundColor,
                    //               Colors.white.withValues(alpha: 0.3),
                    //               Colors.white.withValues(alpha: 0.6),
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
                    //         text: 'Google',
                    //         backgroundColor: Colors.transparent,
                    //         textColor: AppColors.backGroundColor,
                    //         borderColor: AppColors.lightGray,
                    //         icon: getSvgImage("google_icons.svg",
                    //             height: 23.h, width: 23.w),
                    //         onPressed: () {
                    //           print('Continue with Google');
                    //           Get.to(AvailabilityToggleScreen());
                    //         },
                    //       ),
                    //     ),
                    //     Spacing.width(12),
                    //     Expanded(
                    //       child: CommonButton(
                    //         text: 'Apple',
                    //         backgroundColor: Colors.transparent,
                    //         textColor: AppColors.backGroundColor,
                    //         borderColor: AppColors.lightGray,
                    //         icon: Icon(
                    //           Icons.apple,
                    //           color: Colors.black,
                    //           size: 26,
                    //         ),
                    //         onPressed: () {
                    //           print('Continue with Apple');
                    //         },
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    // Spacing.height(100),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CommonText(
                          text: 'Don’t have an account? ',
                          videoScreenCheck: true,
                          fontSize: 14,
                        ),
                        GestureDetector(
                          onTap: () {
                            print('Sign up');
                            Get.to(MobileSignUpScreen1());
                          },
                          child: CommonText(
                            text: 'Sign Up',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.darkOrange,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
