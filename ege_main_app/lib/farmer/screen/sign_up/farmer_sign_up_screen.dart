import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/background_container_screen.dart';
import 'package:ege_main_app/farmer/screen/login/login_screen.dart';
import 'package:ege_main_app/farmer/screen/sign_up/f_sign_up_controller.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class FarmerSignUpScreen extends StatefulWidget {
  const FarmerSignUpScreen({super.key});

  @override
  State<FarmerSignUpScreen> createState() => _FarmerSignUpScreenState();
}

class _FarmerSignUpScreenState extends State<FarmerSignUpScreen> {
  final FSignUpController signUpController = FSignUpController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FCommonAppBar(
        fontSize: 18,
        shadowColor: AppColors.transparent,
        backgroundColor: AppColors.pinkMagenta,
        isAuth: true,isAuthSection: true,
      ),
      // extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // const AssetVideoPlayer(),
          // Positioned(
          //   top: 85.h,
          //   left: 0.w,
          //   right: 0.w,
          //   child: Divider(
          //     color: AppColors.backGroundColor,
          //   ),
          // ),
          BackgroundContainer(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Spacing.height(85),
                    // Divider(
                    //   color: AppColors.backGroundColor,
                    // ),
                    Padding(
                      padding: AppDimensions.paddingAllXMedium,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText(
                            text: AppTexts.createYourAccount,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.backGroundColor,
                          ),
                          Spacing.height(20),
                          Row(
                            children: [
                              Expanded(
                                child: FCustomTextField(
                                  controller: signUpController.firstNameController,
                                  hintText: AppTexts.firstName,
                                  fillColor: AppColors.gray,
                                  fillColorCheck: true,
                                  borderColor: AppColors.lightGray,
                                  focusedPrefixIconColor: AppColors.buttonColor,
                                  keyboardType: TextInputType.text,
                                  focusedBorderColor: AppColors.pinkMagenta,
                                  onChanged: (value) {
                                    signUpController.updateSignUpEnabled();
                                    // _formKey.currentState!.validate();
                                  },
                                  validator: (value) => validateName(value, fieldName: AppTexts.firstName),
                                  // validator: (value) {
                                  //   if (value == null || value.isEmpty) {
                                  //     return 'Please enter first name';
                                  //   }
                                  //   return null;
                                  // },
                                ),
                              ),
                              Spacing.width(10),
                              Expanded(
                                child: FCustomTextField(
                                  controller: signUpController.lastNameController,
                                  hintText: AppTexts.lastName,
                                  borderColor: AppColors.lightGray,
                                  fillColor: AppColors.gray,
                                  focusedBorderColor: AppColors.pinkMagenta,
                                  fillColorCheck: true,
                                  focusedPrefixIconColor: AppColors.buttonColor,
                                  keyboardType: TextInputType.text,
                                  onChanged: (value) {
                                    signUpController.updateSignUpEnabled();
                                    // _formKey.currentState!.validate();
                                  },
                                  validator: (value) => validateName(value, fieldName: AppTexts.lastName),

                                  // validator: (value) {
                                  //   if (value == null || value.isEmpty) {
                                  //     return 'Please enter last name';
                                  //   }
                                  //
                                  //   return null;
                                  // },
                                ),
                              ),
                            ],
                          ),
                          Spacing.height(20),
                          FCustomTextField(
                            fillColor: AppColors.gray,
                            fillColorCheck: true,
                            controller: signUpController.mobileNumberController,
                            hintText: AppTexts.mobileNumber,
                            focusedPrefixIconColor: AppColors.buttonColor,
                            focusedBorderColor: AppColors.pinkMagenta,
                            keyboardType: TextInputType.number,
                            borderColor: AppColors.lightGray,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                            ],
                            onChanged: (value) {
                              signUpController.updateSignUpEnabled();
                              // _formKey.currentState!.validate();
                            },
                            validator: validateMobile,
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
                          Spacing.height(20),
                          FCustomTextField(
                            fillColor: AppColors.gray,
                            borderColor: AppColors.lightGray,
                            focusedBorderColor: AppColors.pinkMagenta,
                            fillColorCheck: true,
                            controller: signUpController.passwordController,
                            focusedPrefixIconColor: AppColors.buttonColor,
                            prefixIconColor:AppColors.buttonColor,
                            hintText: AppTexts.password,
                            isPassword: true,
                            onChanged: (value) {
                              signUpController.updateSignUpEnabled();
                              // _formKey.currentState!.validate();
                            },
                              validator: validatePassword,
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
                          Spacing.height(20),
                          FCustomTextField(
                            fillColor: AppColors.gray,
                            focusedBorderColor: AppColors.pinkMagenta,
                            fillColorCheck: true,
                            controller: signUpController.referralCodeController,
                            hintText: AppTexts.referralCode,
                            borderColor: AppColors.lightGray,
                            focusedPrefixIconColor: AppColors.buttonColor,
                            keyboardType: TextInputType.text,
                            onChanged: (value) {},
                          ),
                          Spacing.height(24),
                          Obx(() {
                            return GestureDetector(
                              onTap: () {
                                signUpController.termsAndConditionsCheck.value =
                                    !signUpController
                                        .termsAndConditionsCheck.value;
                              },
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 20.w,
                                    height: 20.h,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: signUpController
                                              .termsAndConditionsCheck.value
                                          ? AppColors.pinkMagenta
                                          : Colors.transparent,
                                      border: Border.all(
                                        color: signUpController
                                                .termsAndConditionsCheck.value
                                            ? AppColors.pinkMagenta
                                            : AppColors.blackColor,//AppColors.lightGray,
                                          width: 0.9,
                                      ),
                                    ),
                                    child: signUpController
                                            .termsAndConditionsCheck.value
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
                                  // Wrap the RichText in Expanded
                                  Expanded(
                                    child: RichText(
                                      text: TextSpan(
                                        text: AppTexts.byProceedingYouAgreeToThe,
                                        style: TextStyle(
                                          fontFamily: AppTexts.generalSans,
                                          color: AppColors.slateGray,
                                          fontWeight: AppFontWeights.semiBold,
                                          fontSize: AppDimensions.fontMedium,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: AppTexts.termsAndConditions,
                                            style: TextStyle(
                                              fontFamily: AppTexts.generalSans,
                                              fontSize: AppDimensions.fontMedium,
                                              color:  AppColors.buttonColor,
                                              fontWeight: AppFontWeights.semiBold,
                                              decoration: TextDecoration.underline, // optional underline
                                            ),
                                            recognizer: TapGestureRecognizer()
                                              ..onTap = () {
                                                launchURL("https://www.egeorganic.com/terms");
                                              },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                ],
                              ),
                            );
                          }),
                          Spacing.height(20),
                          /// N. 02/07
                          // Obx(() {
                          //   return Column(
                          //     children: signUpController.flavorOptions.map((option) {
                          //       final isSelected = signUpController.selectedFlavor.value == option['value'];
                          //
                          //       return GestureDetector(
                          //         onTap: () {
                          //             signUpController.selectedFlavor.value = option['value'];
                          //             print("role====${signUpController.selectedFlavor.value}");
                          //         },
                          //         child: Padding(
                          //           padding: EdgeInsets.only(top: 8.0.h),
                          //           child: Row(
                          //             crossAxisAlignment:
                          //                 CrossAxisAlignment.center,
                          //             children: [
                          //               Container(
                          //                 width: 20.w,
                          //                 height: 20.h,
                          //                 decoration: BoxDecoration(
                          //                   shape: BoxShape.circle,
                          //                   color: isSelected
                          //                       ? AppColors.backGroundColor
                          //                       : Colors.transparent,
                          //                   border: Border.all(
                          //                     color: AppColors.buttonColor,
                          //                     // color: isSelected ? AppColors.pinkMagenta : AppColors.buttonColor,
                          //                     width: 2,
                          //                   ),
                          //                 ),
                          //                 child: isSelected
                          //                     ? Center(
                          //                         child: Icon(
                          //                           Icons.check,
                          //                           size: 15,
                          //                           color: AppColors.buttonColor,
                          //                         ),
                          //                       )
                          //                     : null,
                          //               ),
                          //               Spacing.width(8),
                          //               Text(
                          //                 option['label'],
                          //                 style: TextStyle(
                          //                   fontFamily: "GeneralSans",
                          //                   color: AppColors.buttonColor,
                          //                   fontSize: 16.sp,
                          //                   fontWeight: AppFontWeights.medium,
                          //                 ),
                          //               ),
                          //             ],
                          //           ),
                          //         ),
                          //       );
                          //     }).toList(),
                          //   );
                          // }),
                          // Spacing.height(40),
                          Obx(() {
                            return CommonButton(
                              width: double.infinity,
                              text: AppTexts.signUp,//with email',
                              isLoading: signUpController.isLogin.value,
                              backgroundColor:
                                  signUpController.isLoginEnabled.value
                                      ? AppColors.pinkMagenta
                                      : AppColors.lightPinkMagenta,
                                      // : AppColors.lightGreen,
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  if (signUpController.termsAndConditionsCheck.value) {
                                    signUpController.signUp(context);
                                  } else {
                                    Constant().showCommonSnackBar(message: AppTexts.pleaseAcceptTermsAndConditions, isError: true,);
                                  }
                                }
                              },
                              // onPressed: () {
                              //   print("role====11====${signUpController.selectedFlavor.value}");
                              //
                              //   if (_formKey.currentState!.validate() &&
                              //       signUpController
                              //           .termsAndConditionsCheck.value) {
                              //     signUpController.signUp(context);
                              //   } else {
                              //     Constant().showCommonSnackBar(
                              //         message: "Please Select Terms & Condition",
                              //         isError: true);
                              //   }
                              //
                              //   // _showVerificationDialog(context);
                              //   // if (signUpController.isLoginEnabled.value) {
                              //   //   print('Login attempted');
                              //   //   print('Mobile: ${signUpController.emailController.text}');
                              //   // }
                              // },
                            );
                          }),
                          Spacing.height(30),
                          // Row(
                          //   children: [
                          //     Expanded(
                          //       child: Container(
                          //         height: 1,
                          //         decoration: BoxDecoration(
                          //             color: AppColors.backGroundColor),
                          //       ),
                          //     ),
                          //     Container(
                          //       padding: EdgeInsets.symmetric(
                          //           horizontal: AppDimensions.paddingMedium),
                          //       child: CommonText(
                          //         text: "Or sign up with",
                          //         fontSize: 14,
                          //         color: AppColors.slateGray,
                          //       ),
                          //     ),
                          //     Expanded(
                          //       child: Container(
                          //         height: 1,
                          //         decoration: BoxDecoration(
                          //           color: AppColors.backGroundColor,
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
                          //             height: 30.h, width: 30.w),
                          //         onPressed: () {
                          //           print('Continue with Google');
                          //           _handleGoogleSignIn();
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
                          //         onPressed: () {
                          //           print('Continue with Apple');
                          //         },
                          //       ),
                          //     ),
                          //   ],
                          // ),
                          // Spacing.height(30),
                          Row(
                            children: [
                              CommonText(
                                text: 'Already have an account? ',
                                fontSize: AppDimensions.fontMedium,
                                color: AppColors.slateGray,
                                fontWeight: AppFontWeights.semiBold,
                              ),
                              GestureDetector(
                                onTap: () {
                                  Get.to(LoginScreen());
                                },
                                child: CommonText(
                                  text: AppTexts.signIn,
                                  fontSize: AppDimensions.fontMedium,
                                  color: AppColors.buttonColor,
                                  fontWeight: AppFontWeights.semiBold,
                                  videoScreenCheck: false,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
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
