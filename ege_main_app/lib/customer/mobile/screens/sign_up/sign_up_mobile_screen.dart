// import 'package:ege_main_app/controller/sign_up/f_sign_up_controller.dart';
// import 'package:ege_main_app/screens/login/login_responsive.dart';
// import 'package:ege_main_app/screens/verification_code/verification_code_screen.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/widgets/common_button_widget.dart';
// import 'package:ege_main_app/widgets/common_text.dart';
// import 'package:ege_main_app/widgets/constant_widget.dart';
// import 'package:ege_main_app/widgets/custom_text_field_widget.dart';
// import 'package:ege_main_app/widgets/spacing_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class SignUpMobileScreen extends StatefulWidget {
//   const SignUpMobileScreen({super.key});
//
//   @override
//   State<SignUpMobileScreen> createState() => _SignUpMobileScreenState();
// }
//
// class _SignUpMobileScreenState extends State<SignUpMobileScreen> {
//   final SignUpController signUpController = Get.put(SignUpController());
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backGroundColor,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.close, color: Colors.black, size: 24),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: SafeArea(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Spacing.height(20),
//                 CommonText(
//                   text: 'Welcome!',
//                   fontSize: 24.sp,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 Spacing.height(5),
//                 CommonText(
//                   text: 'Let’s get started with a free EGE account.',
//                   fontSize: 14.sp,
//                   color: AppColors.blueLightGray,
//                 ),
//                 Spacing.height(30),
//                 CustomTextField(
//                   controller: signUpController.fullNameController,
//                   hintText: 'Full Name',
//                   prefixIcon: Icons.person,
//                   prefixIconColor: AppColors.blueLightGray, // Default color
//                   focusedPrefixIconColor: AppColors.buttonColor,
//                   keyboardType: TextInputType.name,
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Full Name is required';
//                     }
//                     if (value.trim().length < 3) {
//                       return 'Full Name must be at least 3 characters';
//                     }
//                     return null;
//                   },
//                 ),
//                 Spacing.height(15),
//                 CustomTextField(
//                     controller: signUpController.emailController,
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
//                   controller: signUpController.passwordController,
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
//                 Spacing.height(30),
//                 CommonButton(
//                     width: double.infinity,
//                     text: 'Sign Up',
//                     onPressed: () {
//                       Get.to(ActivateAccountScreen());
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
//                         text: "Or sign up with",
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
//                       fontSize: 14.sp,
//                     ),
//                     GestureDetector(
//                       onTap: () {
//                         print('Sign up');
//                         Get.to(LoginResponsive());
//                       },
//                       child: CommonText(
//                         text: 'Sign In',
//                         fontSize: 14.sp,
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
