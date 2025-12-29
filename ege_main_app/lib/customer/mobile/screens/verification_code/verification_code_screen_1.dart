import 'package:ege_main_app/customer/controller/sign_up/sign_up_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/video_player/video_player_screen.dart';
import 'package:ege_main_app/farmer/background_container_screen.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class VerificationCodeScreen1 extends StatefulWidget {
  final String? email;
  final String? mobile;
  const VerificationCodeScreen1({
    super.key,
    this.email,
    this.mobile,
  });

  @override
  State<VerificationCodeScreen1> createState() => _VerificationCodeScreen1State();
}

class _VerificationCodeScreen1State extends State<VerificationCodeScreen1> {
  final DSignUpController dSignUpController = Get.put(DSignUpController());
  List<String> verificationCode = ['', '', '', ''];
  List<FocusNode> focusNodes = List.generate(4, (index) => FocusNode());

  @override
  void dispose() {
    // for (var node in focusNodes) {
    //   node.dispose();
    // }
    super.dispose();
  }

  void _onCodeChanged(String value, int index) {
    setState(() {
      verificationCode[index] = value;
    });

    if (value.isNotEmpty && index < 3) {
      focusNodes[index + 1].requestFocus();
    }
  }

  void onBackspace(int index) {
    if (verificationCode[index].isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
      setState(() {
        verificationCode[index - 1] = '';
      });
    }
  }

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
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Spacing.height(10),
                  InkWell(
                    child: Icon(Icons.close, color: AppColors.backGroundColor, size: AppDimensions.fontXLarge),
                    onTap: () => Navigator.pop(context),
                  ),
                  Spacing.height(10),
                  CommonText(
                    text: 'Activate Account!',
                    fontSize: AppDimensions.fontXLarge - 4.sp,
                    videoScreenCheck: false,
                    fontWeight: FontWeight.bold,
                    color: AppColors.backGroundColor,
                  ),
                  Spacing.height(8),
                  CommonText(
                    text: 'Enter the verification code sent to',
                    fontSize: AppDimensions.fontMedium - 2.sp,
                    videoScreenCheck: false,
                    color: AppColors.backGroundColor,
                  ),
                  /// Added 01/09
                  CommonText(
                    text: widget.email != null ? obscureEmail(widget.email!) : obscureMobile(widget.mobile ?? ""),
                    // text: '*******dyne@mail.com',
                    fontSize: AppDimensions.fontMedium,
                    videoScreenCheck: false,
                    color: AppColors.backGroundColor,
                  ),
                  Spacing.height(20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(4, (index) {
                      return Container(
                        width: 55.w,
                        height: 55.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.backGroundColor, width: 1.5.w),
                        ),
                        child: Center(
                          child: TextField(
                            // focusNode: focusNodes[index],
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            maxLength: 1,
                            style: TextStyle(fontSize: AppDimensions.fontXLarge, fontWeight: FontWeight.w500, color: AppColors.buttonColor),
                            decoration: InputDecoration(border: InputBorder.none, counterText: ''),
                            onChanged: (value) => _onCodeChanged(value, index),
                            onTap: () {
                              if (verificationCode[index].isNotEmpty) {
                                setState(() {
                                  verificationCode[index] = '';
                                });
                              }
                            },
                          ),
                        ),
                      );
                    }),
                  ),
                  Spacing.height(25),
                  GestureDetector(
                    onTap: () {
                      /// Added 05/09
                      dSignUpController.resendOtp();
                    },
                    child: CommonText(
                      text: 'Send a new code',
                      fontWeight: FontWeight.w500,
                      color: AppColors.buttonColor,
                      // color: AppColors.darkOrange,
                    ),
                  ),
                  Spacer(),
                  Obx(
                    () {
                      return CommonButton(
                        width: double.infinity,
                        text: 'Confirm',
                        textColor: AppColors.backGroundColor,
                        isLoading: dSignUpController.isVerifying.value,
                        videoScreenCheck: false,
                        onPressed: () {
                          /// Added 05/09
                          String fullCode = verificationCode.join();
                          if (fullCode.length == 4) {
                            dSignUpController.verifyOtp(fullCode);
                          } else {
                            Constant().showCommonSnackBar(
                              message: "Please enter the 4-digit code",
                              isError: true,
                            );
                          }
                          // Get.to(FingerprintEnableScreen());
                        },
                      );
                    },
                  ),
                  Spacing.height(40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
