// import 'package:ege_main_app/controller/login/login_controller.dart';
// import 'package:ege_main_app/screens/forgot_password/customer_mobile_forgot_password_screen.dart';
// import 'package:ege_main_app/screens/sign_up/sign_up_responsive.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/utils/images.dart';
// import 'package:ege_main_app/widgets/c_common_bottom_nav.dart';
// import 'package:ege_main_app/widgets/common_button_widget.dart';
// import 'package:ege_main_app/widgets/common_text.dart';
// import 'package:ege_main_app/widgets/constant_widget.dart';
// import 'package:ege_main_app/widgets/custom_text_field_widget.dart';
// import 'package:ege_main_app/widgets/spacing_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class LoginMobile extends StatefulWidget {
//   const LoginMobile({super.key});
//
//   @override
//   State<LoginMobile> createState() => _LoginMobileState();
// }
//
// class _LoginMobileState extends State<LoginMobile> {
//   LoginController loginController = Get.put(LoginController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backGroundColor,
//       body: SingleChildScrollView(
//         child: SafeArea(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Spacing.height(40),
//                 getSvgImage(ImagePath.appLogo, height: 44, width: 44),
//                 Spacing.height(30),
//                 CommonText(
//                   text: 'Welcome back!',
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 Spacing.height(5),
//                 CommonText(
//                   text: 'Please enter your details.',
//                   fontSize: 14,
//                   color: AppColors.blueLightGray,
//                 ),
//                 Spacing.height(30),
//                 CustomTextField(
//                     controller: loginController.emailController,
//                     hintText: 'Email',
//                     prefixIcon: Icons.email_outlined,
//                     prefixIconColor: AppColors.blueLightGray, // Default color
//                     focusedPrefixIconColor: AppColors.buttonColor,
//                     keyboardType: TextInputType.emailAddress,
//                     validator: (email) {
//                       if (email == null || (!isValidEmail(email, isRequired: true))) {
//                         return 'Please enter valid email';
//                       }
//                       return null;
//                     }),
//                 Spacing.height(15),
//                 CustomTextField(
//                   controller: loginController.passwordController,
//                   hintText: 'Password',
//                   prefixIcon: Icons.lock_outline,
//                   isPassword: true,
//                   prefixIconColor: AppColors.blueLightGray,
//                   focusedPrefixIconColor: AppColors.buttonColor,
//                   // suffixIconColor: AppColors.blueLightGray,
//                   // focusedSuffixIconColor: AppColors.buttonColor,
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Please enter your password';
//                     }
//                     if (value.length < 6) {
//                       return 'Password must be at least 6 characters';
//                     }
//                     return null;
//                   },
//                 ),
//                 Spacing.height(15),
//                 Align(
//                   alignment: Alignment.bottomRight,
//                   child: InkWell(
//                     onTap: () {
//                       Get.to(ForgotPasswordScreen());
//                     },
//                     child: CommonText(
//                       text: 'Forgot Password?',
//                       fontSize: 14,
//                       color: AppColors.darkOrange,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ),
//                 Spacing.height(30),
//                 CommonButton(
//                     width: double.infinity,
//                     text: 'Sign in',
//                     onPressed: () {
//                       Get.to(() => MainScreen());
//                     }),
//                 Spacing.height(30),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Container(
//                         height: 1,
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [
//                               Colors.transparent,
//                               Colors.grey.withOpacity(0.3),
//                               Colors.grey.withOpacity(0.6),
//                               Colors.grey,
//                             ],
//                             stops: const [0.0, 0.3, 0.7, 1.0],
//                           ),
//                         ),
//                       ),
//                     ),
//                     Container(
//                       padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium),
//                       child: CommonText(
//                         text: "Or sign in with",
//                         fontSize: 14,
//                       ),
//                     ),
//                     Expanded(
//                       child: Container(
//                         height: 1,
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [
//                               Colors.grey,
//                               Colors.grey.withOpacity(0.6),
//                               Colors.grey.withOpacity(0.3),
//                               Colors.transparent,
//                             ],
//                             stops: const [0.0, 0.3, 0.7, 1.0],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 Spacing.height(27),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: CommonButton(
//                         text: 'Google',
//                         backgroundColor: Colors.transparent,
//                         textColor: AppColors.buttonColor,
//                         borderColor: AppColors.lightGray,
//                         icon: getSvgImage("google_icons.svg", height: 23.h, width: 23.w),
//                         onPressed: () {
//                           print('Continue with Google');
//                         },
//                       ),
//                     ),
//                     Spacing.width(12),
//                     Expanded(
//                       child: CommonButton(
//                         text: 'Apple',
//                         backgroundColor: Colors.transparent,
//                         textColor: AppColors.buttonColor,
//                         borderColor: AppColors.lightGray,
//                         icon: Icon(
//                           Icons.apple,
//                           color: Colors.black,
//                           size: 26,
//                         ),
//                         onPressed: () {
//                           print('Continue with Apple');
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//                 Spacing.height(100),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     CommonText(
//                       text: 'Don’t have an account? ',
//                       fontSize: 14,
//                     ),
//                     GestureDetector(
//                       onTap: () {
//                         print('Sign up');
//                         Get.to(SignUpResponsive());
//                       },
//                       child: CommonText(
//                         text: 'Sign Up',
//                         fontSize: 14,
//                         fontWeight: FontWeight.w600,
//                         color: AppColors.darkOrange,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
