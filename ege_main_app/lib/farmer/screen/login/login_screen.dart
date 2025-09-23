// import 'package:ege_main_app/customer/mobile/screens/video_player/video_player_screen.dart';
// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/farmer/screen/sign_up/f_sign_up_screen.dart';
// import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import '../../controller/login/f_login_controller .dart';
//
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   final FLoginController loginController = Get.put(FLoginController());
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: FCommonAppBar(
//         fontSize: 18,
//         isAuth: true,
//       ),
//       extendBodyBehindAppBar: true,
//       body: Stack(
//         children: [
//           const AssetVideoPlayer(),
//           Positioned(
//             top: 85.h,
//             left: 0.w,
//             right: 0.w,
//             child: Divider(
//               color: AppColors.backGroundColor,
//             ),
//           ),
//           SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Spacing.height(85),
//                 Divider(
//                   color: AppColors.backGroundColor,
//                 ),
//                 Padding(
//                   padding: AppDimensions.paddingAllXMedium,
//                   child: Form(
//                     key: _formKey,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         CommonText(
//                           text: 'Login to your account',
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold,
//                           color: AppColors.backGroundColor,
//                         ),
//                         Spacing.height(20),
//                         FCustomTextField(
//                           controller: loginController.emailController,
//                           hintText: 'Mobile Number',
//                           keyboardType: TextInputType.number,
//                           maxLength: 10,
//                           inputFormatters: [
//                             FilteringTextInputFormatter.digitsOnly,
//                           ],
//                           validator: (phone) {
//                             if (phone == null || phone.isEmpty) {
//                               return 'Please enter mobile number';
//                             }
//                             if (phone.length < 10) {
//                               return 'Please enter valid mobile number';
//                             }
//                             return null;
//                           },
//                         ),
//                         Spacing.height(10),
//                         FCustomTextField(
//                           controller: loginController.passwordController,
//                           hintText: 'Password',
//                           isPassword: true,
//                           validator: (value) {
//                             if (value == null || value.isEmpty) {
//                               return 'Please enter your password';
//                             }
//                             if (value.length < 6) {
//                               return 'Password must be at least 6 characters';
//                             }
//                             if (!RegExp(r'[A-Z]').hasMatch(value)) {
//                               return 'Password must contain at least one uppercase letter';
//                             }
//                             if (!RegExp(r'[a-z]').hasMatch(value)) {
//                               return 'Password must contain at least one lowercase letter';
//                             }
//                             if (!RegExp(r'\d').hasMatch(value)) {
//                               return 'Password must contain at least one number';
//                             }
//                             if (!RegExp(r'[!@#\$&*~]').hasMatch(value)) {
//                               return 'Password must contain at least one special character (!@#\$&*~)';
//                             }
//                             return null;
//                           },
//                         ),
//                         Spacing.height(24),
//                         Obx(
//                           () {
//                             return Row(
//                               children: [
//                                 GestureDetector(
//                                   onTap: () {
//                                     loginController.rememberMe.value = !loginController.rememberMe.value;
//                                   },
//                                   child: Row(
//                                     children: [
//                                       Container(
//                                         width: 20.w,
//                                         height: 20.h,
//                                         decoration: BoxDecoration(
//                                           shape: BoxShape.circle,
//                                           color: loginController.rememberMe.value ? AppColors.pinkMagenta : Colors.transparent,
//                                           border: Border.all(
//                                             color: loginController.rememberMe.value ? AppColors.pinkMagenta : AppColors.lightGray,
//                                             width: 2,
//                                           ),
//                                         ),
//                                         child: loginController.rememberMe.value
//                                             ? Center(
//                                                 child: Icon(
//                                                   Icons.check,
//                                                   size: 15.sp,
//                                                   color: AppColors.backGroundColor,
//                                                 ),
//                                               )
//                                             : null,
//                                       ),
//                                       Spacing.width(8),
//                                       CommonText(
//                                         text: "Remember me",
//                                         fontSize: 14,
//                                         color: AppColors.backGroundColor,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 const Spacer(),
//                                 GestureDetector(
//                                   onTap: () {
//                                     _showResetPasswordDialog(context);
//                                     print('Forgot Password tapped');
//                                   },
//                                   child: CommonText(
//                                     text: "Forgot Password?",
//                                     color: AppColors.backGroundColor,
//                                     fontSize: AppDimensions.fontMedium,
//                                   ),
//                                 ),
//                               ],
//                             );
//                           },
//                         ),
//                         Spacing.height(30),
//                         Obx(() {
//                           return CommonButton(
//                             width: double.infinity,
//                             text: 'Sign in with email',
//                             isLoading:loginController.isLoading.value,
//                             backgroundColor:
//                                 loginController.isLoginEnabled.value
//                                     ? AppColors.pinkMagenta
//                                     : AppColors.lightPinkMagenta,
//                                     // : AppColors.lightGreen,
//                             onPressed: () {
//                               if (_formKey.currentState!.validate()) {
//                                 loginController.login(context);
//                               }
//                               // if (loginController.isLoginEnabled.value) {
//                               //   // Get.to(FHomeScreen());
//                               // }
//                             },
//                           );
//                         }),
//                         Spacing.height(32),
//                         Row(
//                           children: [
//                             Expanded(
//                               child: Container(
//                                 height: 1,
//                                 color: AppColors.backGroundColor,
//                               ),
//                             ),
//                             Container(
//                               padding: EdgeInsets.symmetric(
//                                   horizontal: AppDimensions.paddingMedium),
//                               child: CommonText(
//                                 text: "Or login with",
//                                 fontSize: 14,
//                                 color: AppColors.slateGray,
//                               ),
//                             ),
//                             Expanded(
//                               child: Container(
//                                 height: 1,
//                                 color: AppColors.backGroundColor,
//                               ),
//                             ),
//                           ],
//                         ),
//                         Spacing.height(27),
//                         Row(
//                           children: [
//                             Expanded(
//                               child: CommonButton(
//                                 text: 'Google',
//                                 backgroundColor: Colors.transparent,
//                                 textColor: AppColors.backGroundColor,
//                                 borderColor: AppColors.lightGray,
//                                 icon: getSvgImage("google_icons.svg",
//                                     height: 30.h, width: 30.w),
//                                 onPressed: () {
//                                   print('Continue with Google');
//                                 },
//                               ),
//                             ),
//                             Spacing.width(12),
//                             Expanded(
//                               child: CommonButton(
//                                 text: 'Apple',
//                                 backgroundColor: Colors.transparent,
//                                 textColor: AppColors.backGroundColor,
//                                 borderColor: AppColors.lightGray,
//                                 icon: Icon(
//                                   Icons.apple,
//                                   color: AppColors.backGroundColor,
//                                   size: 26.h,
//                                 ),
//                                 onPressed: () {
//                                   print('Continue with Apple');
//                                 },
//                               ),
//                             ),
//                           ],
//                         ),
//                         Spacing.height(30),
//                         Row(
//                           children: [
//                             CommonText(
//                               text: 'Don\'t have an account? ',
//                               fontSize: 14,
//                               color: AppColors.slateGray,
//                             ),
//                             GestureDetector(
//                               onTap: () {
//                                 print('Sign up');
//                                 Get.to(FSignUpScreen());
//                               },
//                               child: CommonText(
//                                 text: 'Get Started',
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600,
//                                 videoScreenCheck: true,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _showResetPasswordDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (BuildContext context) {
//         return egeResetPasswordDialog(
//           () {
//
//           },
//         );
//       },
//     );
//   }
//
//   Widget egeResetPasswordDialog(VoidCallback? onReturnToLogin) {
//     return Dialog(
//       backgroundColor: AppColors.backGroundColor,
//       alignment: Alignment.center,
//       insetPadding: AppDimensions.paddingAllMedium,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16.r),
//       ),
//       child: Container(
//         padding: AppDimensions.paddingAllMedium.copyWith(top: 16.h),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(16.r),
//           color: AppColors.backGroundColor,
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Header with logo and close button
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Align(
//                   alignment: Alignment.topRight,
//                   child: InkWell(
//                     onTap: () {
//                       Get.back();
//                     },
//                     child: Icon(
//                       Icons.close,
//                       color: Colors.grey,
//                       size: 20,
//                     ),
//                   ),
//                 ),
//                 Spacing.height(10),
//                 Row(
//                   children: [
//                     getSvgImage(
//                         "app_logo_pink.svg", height: 44, width: 44
//                       // "Logo.svg",
//                     ),
//                     Spacing.width(12),
//                     CommonText(
//                       text: 'EGE',
//                       fontSize: AppDimensions.fontLarge,
//                       fontWeight: AppFontWeights.black,
//                       color: AppColors.blueColor,
//                     ),
//                   ],
//                 ),
//                 // getSvgImage(
//                 //   "Logo.svg",
//                 // ),
//                 Spacing.height(20),
//                 CommonText(
//                   text: 'Reset your password',
//                   fontSize: AppDimensions.fontLarge,
//                   fontWeight: AppFontWeights.bold,
//                   color: AppColors.blueColor,
//                 ),
//                 Spacing.height(10),
//                 CommonText(
//                   text:
//                       'Enter the email address associated with your account and we\'ll send you a link to reset your password.',
//                   fontSize: AppDimensions.fontMedium,
//                   fontWeight: AppFontWeights.medium,
//                   color: AppColors.slateGray,
//                 ),
//                 Spacing.height(20),
//                 FCustomTextField(
//                   controller: loginController.mobileController,
//                   focusNode: loginController.mobileFocusNode,
//                   hintText: 'Mobile number',
//                   fillColorCheck: true,
//                   fillColor: AppColors.gray,
//                   focusedPrefixIconColor: AppColors.buttonColor,
//                   focusedBorderColor: Colors.transparent,
//                   keyboardType: TextInputType.number,
//                   onChanged: (value) {
//                     loginController.update(); // Manual update
//                   },
//                   validator: (phone) {
//                     if (phone == null || phone.isEmpty) {
//                       return 'Please enter mobile number';
//                     }
//                     if (phone.length < 10) {
//                       return 'Please enter valid mobile number';
//                     }
//                     return null;
//                   },
//                 ),
//                 Spacing.height(24),
//                 InkWell(
//                   onTap: onReturnToLogin ?? () => Get.back(),
//                   child: CommonText(
//                     text: 'Return to login',
//                     fontSize: AppDimensions.fontMedium,
//                     fontWeight: AppFontWeights.bold,
//                     color: AppColors.pinkMagenta,
//                   ),
//                 ),
//               ],
//             ),
//             Spacing.height(20),
//             Obx(() => CommonButton(
//                   width: double.infinity,
//                   text: 'Continue',
//                   backgroundColor: loginController.isMobileValid.value
//                       ? AppColors.pinkMagenta
//                       : AppColors.lightPinkMagenta,
//                       // : AppColors.lightGreen,
//                   onPressed: () {
//                     loginController.forgotPassword(loginController.mobileController.text);
//                   },
//                 )),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:ege_main_app/customer/mobile/screens/video_player/video_player_screen.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/farmer/screen/sign_up/f_sign_up_screen.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import '../../controller/login/f_login_controller .dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final FLoginController loginController = Get.put(FLoginController());
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FCommonAppBar(
        fontSize: 18,
        isAuth: true,
        isAuthSection: true,
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          AssetVideoPlayer(),
          Positioned(
            top: 85.h,
            left: 0.w,
            right: 0.w,
            child: Divider(
              color: AppColors.backGroundColor,
            ),
          ),
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Spacing.height(85),
                Divider(
                  color: AppColors.backGroundColor,
                ),
                Padding(
                  padding: AppDimensions.paddingAllXMedium,
                  child: Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonText(
                          text: 'Login to your account',
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.backGroundColor,
                        ),
                        Spacing.height(20),
                        FCustomTextField(
                          controller: loginController.emailController,
                          hintText: 'Mobile Number',
                          keyboardType: TextInputType.number,
                          maxLength: 10,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          onChanged: (value) {
                            loginController.updateLoginEnabled();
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
                        Spacing.height(10),
                        FCustomTextField(
                          controller: loginController.passwordController,
                          hintText: 'Password',
                          isPassword: true,
                          onChanged: (value) {
                            loginController.updateLoginEnabled();
                            _formKey.currentState!.validate();
                          },
                          /// for testing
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
                                        width: 20.w,
                                        height: 20.h,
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
                                            size: 15.sp,
                                            color: AppColors.backGroundColor,
                                          ),
                                        )
                                            : null,
                                      ),
                                      Spacing.width(8),
                                      CommonText(
                                        text: "Remember me",
                                        fontSize: 14,
                                        color: AppColors.backGroundColor,
                                      ),
                                    ],
                                  ),
                                ),
                                const Spacer(),
                                GestureDetector(
                                  onTap: () {
                                    _showResetPasswordDialog(context);
                                    print('Forgot Password tapped');
                                  },
                                  child: CommonText(
                                    text: "Forgot Password?",
                                    color: AppColors.backGroundColor,
                                    fontSize: AppDimensions.fontMedium,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        Spacing.height(30),
                        Obx(() {
                          return CommonButton(
                            width: double.infinity,
                            text: 'Sign in',//with email',
                            isLoading:loginController.isLoading.value,
                            backgroundColor: loginController.isLoginEnabled.value
                                ? AppColors.pinkMagenta
                                : AppColors.lightPinkMagenta,
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                loginController.login(context);
                              }
                              // if (loginController.isLoginEnabled.value) {
                              //   // Get.to(FHomeScreen());
                              // }
                            },
                          );
                        }),
                        Spacing.height(32),
                        // Row(
                        //   children: [
                        //     Expanded(
                        //       child: Container(
                        //         height: 1,
                        //         color: AppColors.backGroundColor,
                        //       ),
                        //     ),
                        //     Container(
                        //       padding: EdgeInsets.symmetric(
                        //           horizontal: AppDimensions.paddingMedium),
                        //       child: CommonText(
                        //         text: "Or login with",
                        //         fontSize: 14,
                        //         color: AppColors.slateGray,
                        //       ),
                        //     ),
                        //     Expanded(
                        //       child: Container(
                        //         height: 1,
                        //         color: AppColors.backGroundColor,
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
                        //             height: 30.h, width: 30.w),
                        //         onPressed: () async {
                        //           print('Continue with Google');
                        //           await _handleGoogleSignIn();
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
                        //           color: AppColors.backGroundColor,
                        //           size: 26.h,
                        //         ),
                        //         onPressed: () async {
                        //           print('Continue with Apple');
                        //           await _handleAppleSignIn();
                        //
                        //         },
                        //       ),
                        //     ),
                        //   ],
                        // ),
                        // Spacing.height(30),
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
                                Get.to(FSignUpScreen());
                              },
                              child: CommonText(
                                text: 'Get Started',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                videoScreenCheck: true,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  bool _isGoogleInitialized = false;

  Future<void> _initializeGoogleSignIn() async {
    await _googleSignIn.initialize();
    _isGoogleInitialized = true;
  }

  Future<void> _handleGoogleSignIn() async {
    if (!_isGoogleInitialized) {
      await _initializeGoogleSignIn();
    }

    try {
      final GoogleSignInAccount user = await _googleSignIn.authenticate(
        scopeHint: ['email'],
      );
      print("Name: ${user.displayName}");
      print("Email: ${user.email}");
      print("Photo: ${user.photoUrl}");


    } on GoogleSignInException catch (e) {
      print("Google Sign-In Exception → code: ${e.code.name}, desc: ${e.description}");
    } catch (error) {
      print("Unexpected Google Sign-In error: $error");
    }
  }

  Future<void> _handleAppleSignIn() async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      print("✅ Apple Sign-In Successful");
      print("User ID: ${credential.userIdentifier}");
      print("Email: ${credential.email}");
      print("Name: ${credential.givenName} ${credential.familyName}");

      // Aap backend ko yeh details bhej sakte ho
      // await sendToBackend(credential.userIdentifier, credential.email, ...);

    } catch (error) {
      print("❌ Apple Sign-In Failed: $error");
    }
  }

  void _showResetPasswordDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return egeResetPasswordDialog();
      },
    );
  }
  final GlobalKey<FormState> _resetFormKey = GlobalKey<FormState>();

  Widget egeResetPasswordDialog({VoidCallback? onReturnToLogin}) {
    return Dialog(
      backgroundColor: AppColors.backGroundColor,
      alignment: Alignment.center,
      insetPadding: AppDimensions.paddingAllMedium,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Container(
        padding: AppDimensions.paddingAllMedium.copyWith(top: 16.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: AppColors.backGroundColor,
        ),
        child: Form(
          key: _resetFormKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: InkWell(
                      onTap: () {
                        loginController.mobileController.clear();
                        Get.back();
                      },
                      child: Icon(
                        Icons.close,
                        color: Colors.grey,
                        size: 20,
                      ),
                    ),
                  ),
                  // Spacing.height(8),
                  Row(
                    children: [
                      getSvgImage(ImagePath.egeLogoNew, height: 70, width: 70),
                      // getSvgImage("app_logo_pink.svg", height: 44, width: 44),
                      // Spacing.width(12),
                      // CommonText(
                      //   text: 'EDE',
                      //   fontSize: AppDimensions.fontLarge,
                      //   fontWeight: AppFontWeights.black,
                      //   color: AppColors.blueColor,
                      // ),
                    ],
                  ),
                  Spacing.height(15),
                  CommonText(
                    text: 'Reset your password',
                    fontSize: AppDimensions.fontLarge,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.blueColor,
                  ),
                  Spacing.height(8),
                  CommonText(
                    text:
                    'Enter the email address associated with your account and we\'ll send you a link to reset your password.',
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.medium,
                    color: AppColors.slateGray,
                  ),
                  Spacing.height(18),
                  FCustomTextField(
                    controller: loginController.mobileController,
                    focusNode: loginController.mobileFocusNode,
                    hintText: 'Mobile number',
                    fillColorCheck: true,
                    fillColor: AppColors.gray,
                    focusedPrefixIconColor: AppColors.buttonColor,
                    focusedBorderColor: AppColors.transparent,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10),
                    ],
                    onChanged: (value) {
                      loginController.updateMobileValidation(value);
                      _resetFormKey.currentState!.validate();
                      loginController.update();
                    },
                    validator: (value) => validateMobile(value),
                    // validator: (phone) {
                    //   if (phone == null || phone.isEmpty) {
                    //     return 'Please enter mobile number';
                    //   }
                    //   if (phone.length < 10) {
                    //     return 'Please enter valid mobile number';
                    //   }
                    //   return null;
                    // },
                  ),
                  Spacing.height(22),
                  InkWell(
                    onTap: onReturnToLogin ?? () {
                      loginController.mobileController.clear();
                      Get.back();
                    },
                    child: CommonText(
                      text: 'Return to login',
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.bold,
                      color: AppColors.pinkMagenta,
                    ),
                  ),
                ],
              ),
              Spacing.height(16),
              Obx(() => CommonButton(
                width: double.infinity,
                text: 'Continue',
                isLoading: loginController.isForgotPassLoading.value,
                backgroundColor: loginController.isMobileValid.value
                    ? AppColors.pinkMagenta
                    : AppColors.lightPinkMagenta,
                onPressed: () {
                  if (_resetFormKey.currentState!.validate()) {
                    loginController.forgotPassword(loginController.mobileController.text);
                  }
                },
              )),
            ],
          ),
        ),
      ),
    );
  }
}
