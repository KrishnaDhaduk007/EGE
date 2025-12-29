// import 'package:ege_main_app/customer/controller/sign_up/sign_up_controller.dart';
// import 'package:ege_main_app/customer/mobile/screens/login/mobile_login_screen_1.dart';
// import 'package:ege_main_app/customer/mobile/screens/verification_code/verification_code_screen_1.dart';
// import 'package:ege_main_app/customer/mobile/screens/video_player/video_player_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class MobileSignUpScreen1 extends StatefulWidget {
//   const MobileSignUpScreen1({super.key});
//
//   @override
//   State<MobileSignUpScreen1> createState() => _MobileSignUpScreen1State();
// }
//
// class _MobileSignUpScreen1State extends State<MobileSignUpScreen1> {
//   final DSignUpController dSignUpController = Get.put(DSignUpController());
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           const AssetVideoPlayer(), // Background video
//           SingleChildScrollView(
//             child: SafeArea(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Spacing.height(10),
//                     InkWell(
//                       child: Icon(Icons.close, color: AppColors.backGroundColor, size: 24),
//                       onTap: () => Navigator.pop(context),
//                     ),
//                     Spacing.height(20),
//                     CommonText(
//                       text: 'Welcome!',
//                       fontSize: 24.sp,
//                       videoScreenCheck: true,
//                       fontWeight: FontWeight.bold,
//                     ),
//                     Spacing.height(5),
//                     CommonText(
//                       videoScreenCheck: true,
//                       text: 'Let’s get started with a free EGE account.',
//                       fontSize: 14.sp,
//                       color: AppColors.blueLightGray,
//                     ),
//                     Spacing.height(30),
//                     CustomTextField(
//                       controller: dSignUpController.fullNameController,
//                       hintText: 'Full Name',
//                       prefixIcon: Icons.person,
//                       prefixIconColor: AppColors.backGroundColor,
//                       focusedPrefixIconColor: AppColors.backGroundColor,
//                       keyboardType: TextInputType.name,
//                       videoScreen: true,
//                       validator: (value) {
//                         if (value == null || value.trim().isEmpty) {
//                           return 'Full Name is required';
//                         }
//                         if (value.trim().length < 3) {
//                           return 'Full Name must be at least 3 characters';
//                         }
//                         return null;
//                       },
//                     ),
//                     Spacing.height(15),
//                     CustomTextField(
//                       controller: dSignUpController.emailController,
//                       hintText: 'Email',
//                       videoScreen: true,
//                       prefixIcon: Icons.email_outlined,
//                       prefixIconColor: AppColors.backGroundColor, // Default color
//                       focusedPrefixIconColor: AppColors.backGroundColor,
//                       keyboardType: TextInputType.emailAddress,
//                       validator: (email) {
//                         if (email == null || (!isValidEmail(email, isRequired: true))) {
//                           return 'Please enter valid email';
//                         }
//                         return null;
//                       },
//                     ),
//                     Spacing.height(15),
//                     CustomTextField(
//                       controller: dSignUpController.passwordController,
//                       hintText: 'Password',
//                       videoScreen: true,
//                       prefixIcon: Icons.lock_outline,
//                       isPassword: true,
//                       prefixIconColor: AppColors.backGroundColor,
//                       focusedPrefixIconColor: AppColors.backGroundColor,
//                       // suffixIconColor: AppColors.blueLightGray,
//                       // focusedSuffixIconColor: AppColors.buttonColor,
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Please enter your password';
//                         }
//                         if (value.length < 6) {
//                           return 'Password must be at least 6 characters';
//                         }
//                         return null;
//                       },
//                     ),
//                     Spacing.height(30),
//                     CommonButton(
//                         width: double.infinity,
//                         text: 'Sign Up',
//                         videoScreenCheck: true,
//                         textColor: AppColors.buttonColor,
//                         onPressed: () {
//                           /// Added 01/09
//                           Get.to(() => VerificationCodeScreen1(
//                             email: dSignUpController.emailController.text.trim(),
//                           ));
//                           // Get.to(VerificationCodeScreen1());
//                         }),
//                     Spacing.height(30),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Container(
//                             height: 1.5,
//                             decoration: BoxDecoration(
//                               gradient: LinearGradient(
//                                 colors: [
//                                   Colors.transparent,
//                                   AppColors.backGroundColor.withOpacity(0.3),
//                                   AppColors.backGroundColor.withOpacity(0.6),
//                                   AppColors.backGroundColor,
//                                 ],
//                                 stops: const [0.0, 0.3, 0.7, 1.0],
//                               ),
//                             ),
//                           ),
//                         ),
//                         Container(
//                           padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium),
//                           child: CommonText(
//                             text: "Or sign up with",
//                             fontSize: 14,
//                             videoScreenCheck: true,
//                           ),
//                         ),
//                         Expanded(
//                           child: Container(
//                             height: 1.5,
//                             decoration: BoxDecoration(
//                               gradient: LinearGradient(
//                                 colors: [
//                                   AppColors.backGroundColor,
//                                   AppColors.backGroundColor.withOpacity(0.6),
//                                   AppColors.backGroundColor.withOpacity(0.3),
//                                   Colors.transparent,
//                                 ],
//                                 stops: const [0.0, 0.3, 0.7, 1.0],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     Spacing.height(27),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: CommonButton(
//                             text: 'Google',
//                             backgroundColor: Colors.transparent,
//                             textColor: AppColors.backGroundColor,
//                             borderColor: AppColors.lightGray,
//                             icon: getSvgImage("google_icons.svg", height: 23.h, width: 23.w),
//                             onPressed: () {
//                               print('Continue with Google');
//                             },
//                           ),
//                         ),
//                         Spacing.width(12),
//                         Expanded(
//                           child: CommonButton(
//                             text: 'Apple',
//                             backgroundColor: Colors.transparent,
//                             textColor: AppColors.backGroundColor,
//                             borderColor: AppColors.lightGray,
//                             icon: Icon(
//                               Icons.apple,
//                               color: Colors.black,
//                               size: 26,
//                             ),
//                             onPressed: () {
//                               print('Continue with Apple');
//                             },
//                           ),
//                         ),
//                       ],
//                     ),
//                     Spacing.height(100),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         CommonText(
//                           text: 'Don’t have an account? ',
//                           fontSize: 14.sp,
//                           videoScreenCheck: true,
//                         ),
//                         GestureDetector(
//                           onTap: () {
//                             print('Sign up');
//                             Get.to(MobileLoginScreen1());
//                           },
//                           child: CommonText(
//                             text: 'Sign In',
//                             fontSize: 14.sp,
//                             fontWeight: FontWeight.w600,
//                             color: AppColors.darkOrange,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:ege_main_app/customer/controller/sign_up/sign_up_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/login/mobile_login_screen_1.dart';
import 'package:ege_main_app/customer/mobile/screens/video_player/video_player_screen.dart';
import 'package:ege_main_app/farmer/background_container_screen.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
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
                        Spacing.height(30),
                        Obx(
                          () {
                            return CommonButton(
                                width: double.infinity,
                                text: AppTexts.signUp,
                                videoScreenCheck: false,
                                textColor: AppColors.backGroundColor,
                                isLoading: dSignUpController.issSgnUpLogin.value,
                                onPressed: () {
                                  /// Added 01/09
                                  /// for testing
                                  if (_formKey.currentState!.validate()) {
                                    dSignUpController.signUp(context);
                                  }
                                  // Get.to(() => VerificationCodeScreen1(
                                  //   email: "isEmail@gmail.com" ,
                                  //   mobile: "9987654323",
                                  //   // email: emailController.text.trim(),
                                  // ));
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
                            CommonText(
                              text: AppTexts.donTHaveAnAccount,
                              fontSize: 14.sp,
                              videoScreenCheck: false,
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(MobileLoginScreen1());
                              },
                              child: CommonText(
                                text: AppTexts.signIn,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.darkOrange,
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
