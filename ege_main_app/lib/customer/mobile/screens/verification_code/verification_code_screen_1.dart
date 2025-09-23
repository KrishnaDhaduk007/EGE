import 'package:ege_main_app/customer/controller/sign_up/sign_up_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/video_player/video_player_screen.dart';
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
  const VerificationCodeScreen1({super.key,  this.email, this.mobile,});

  @override
  State<VerificationCodeScreen1> createState() => _VerificationCodeScreen1State();
}

class _VerificationCodeScreen1State extends State<VerificationCodeScreen1> {
  final DSignUpController dSignUpController = Get.put(DSignUpController());
  List<String> verificationCode = ['', '', '', ''];
  List<FocusNode> focusNodes = List.generate(4, (index) => FocusNode());

  @override
  void dispose() {
    for (var node in focusNodes) {
      node.dispose();
    }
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
      body: Stack(
        children: [
          const AssetVideoPlayer(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Spacing.height(40),
                InkWell(
                  child: Icon(Icons.close, color: AppColors.backGroundColor, size: 24),
                  onTap: () => Navigator.pop(context),
                ),
                Spacing.height(20),
                CommonText(
                  text: 'Activate Account!',
                  fontSize: 24,
                  videoScreenCheck: true,
                  fontWeight: FontWeight.bold,
                ),
                Spacing.height(10),
                CommonText(
                  text: 'Enter the verification code sent to',
                  fontSize: 14,
                  videoScreenCheck: true,
                  color: AppColors.blueLightGray,
                ),
                /// Added 01/09
                CommonText(
                  text: widget.email != null
                      ? obscureEmail(widget.email!)
                      : obscureMobile(widget.mobile ?? ""),
                  // text: '*******dyne@mail.com',
                  fontSize: 14,
                  videoScreenCheck: true,
                  color: AppColors.buttonColor,
                ),
                Spacing.height(40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(4, (index) {
                    return Container(
                      width: 60.w,
                      height: 60.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          // color: verificationCode[index].isNotEmpty ? Colors.black : Colors.grey[300]!,
                          color: AppColors.backGroundColor,
                          width: 1.5,
                        ),
                      ),
                      child: Center(
                        child: TextField(
                          focusNode: focusNodes[index],
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          maxLength: 1,
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.backGroundColor,
                          ),
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            counterText: '',
                          ),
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
                Spacing.height(30),
                GestureDetector(
                  onTap: () {
                    /// Added 05/09
                    dSignUpController.resendOtp();
                  },
                  child: CommonText(
                    text: 'Send a new code',
                    fontWeight: FontWeight.w700,
                    color: AppColors.darkOrange,
                  ),
                ),
                Spacer(),
                CommonButton(
                  width: double.infinity,
                  text: 'Confirm',
                  textColor: AppColors.buttonColor,
                  videoScreenCheck: true,
                  onPressed: () {
                    /// Added 05/09
                    String fullCode = verificationCode.join();
                    if (fullCode.length == 4) {
                      dSignUpController.verifyOtp(fullCode);
                    } else {
                      Constant().showCommonSnackBar(message: "Please enter the 4-digit code", isError: true,);
                    }
                    // Get.to(FingerprintEnableScreen());
                  },
                  // onPressed: verificationCode.every((code) => code.isNotEmpty)
                  //     ? () {
                  //         // Handle confirmation
                  //         String fullCode = verificationCode.join();
                  //         print('Verification code: $fullCode');
                  //         ScaffoldMessenger.of(context).showSnackBar(
                  //           SnackBar(content: Text('Account activated!')),
                  //         );
                  //       }
                  //     : null,
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
