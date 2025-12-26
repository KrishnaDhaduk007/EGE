import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
//
// class FEgeVerificationDialog extends StatefulWidget {
//   final String phoneNumber;
//   final Function(String)? onVerify;
//   final VoidCallback? onResendCode;
//
//   const FEgeVerificationDialog({
//     Key? key,
//     required this.phoneNumber,
//     this.onVerify,
//     this.onResendCode,
//   }) : super(key: key);
//
//   @override
//   State<FEgeVerificationDialog> createState() => _FEgeVerificationDialogState();
// }
//
// class _FEgeVerificationDialogState extends State<FEgeVerificationDialog> {
//   final List<TextEditingController> _controllers = List.generate(6, (index) => TextEditingController());
//   final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());
//
//   @override
//   void initState() {
//     super.initState();
//   }
//
//   @override
//   void dispose() {
//     for (var controller in _controllers) {
//       controller.dispose();
//     }
//     for (var focusNode in _focusNodes) {
//       focusNode.dispose();
//     }
//     super.dispose();
//   }
//
//   void _onDigitChanged(String value, int index) {
//     if (value.isNotEmpty) {
//       if (index < 5) {
//         _focusNodes[index + 1].requestFocus();
//       } else {
//         _focusNodes[index].unfocus();
//         widget.onVerify!(_verificationCode);
//       }
//     }
//
//     setState(() {});
//   }
//
//   void _onKeyPressed(RawKeyEvent event, int index) {
//     if (event is RawKeyDownEvent && event.logicalKey == LogicalKeyboardKey.backspace) {
//       if (_controllers[index].text.isEmpty && index > 0) {
//         _focusNodes[index - 1].requestFocus();
//       }
//     }
//     setState(() {});
//   }
//
//   String get _verificationCode {
//     return _controllers.map((controller) => controller.text).join();
//   }
//
//   bool get _isCodeComplete {
//     return _verificationCode.length == 6 && _verificationCode.replaceAll(RegExp(r'\D'), '').length == 6;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       alignment: Alignment.center,
//       insetPadding: AppDimensions.paddingHorizontalMedium,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16.r),
//       ),
//       child: Container(
//         // width: 430.w,
//         padding: AppDimensions.paddingAllMedium.copyWith(top: 25.h),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(16.r),
//           color: AppColors.backGroundColor,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Align(
//               alignment: Alignment.topRight,
//               child: InkWell(
//                 onTap: () {
//                   Get.back();
//                 },
//                 child: Icon(
//                   Icons.close,
//                   color: AppColors.closeColor,
//                 ),
//               ),
//             ),
//             Row(
//              children: [
//                getSvgImage(
//                  "app_logo_pink.svg", height: 44, width: 44
//                  // "Logo.svg",
//                ),
//                Spacing.width(12),
//                CommonText(
//                  text: 'EGE',
//                  fontSize: AppDimensions.fontLarge,
//                  fontWeight: AppFontWeights.black,
//                  color: AppColors.blueColor,
//                ),
//              ],
//             ),
//             // getSvgImage(
//             //   "Logo.svg",
//             // ),
//             Spacing.height(32),
//             CommonText(
//               text: 'Enter verification code',
//               fontSize: AppDimensions.fontLarge,
//               fontWeight: AppFontWeights.bold,
//               color: AppColors.blueColor,
//             ),
//             Spacing.height(16),
//             CommonText(
//               text: 'We have just sent a verification code to',
//               fontSize: AppDimensions.fontMedium,
//               fontWeight: AppFontWeights.medium,
//               color: AppColors.slateGray,
//             ),
//             CommonText(
//               text: widget.phoneNumber,
//               fontSize: AppDimensions.fontMedium,
//               fontWeight: AppFontWeights.medium,
//               color: AppColors.slateGray,
//             ),
//             Spacing.height(32),
//
//             // Verification code input boxes
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: List.generate(6, (index) {
//                 return Container(
//                   margin: EdgeInsets.only(
//                     right: 5,
//                     // right: index < 4 ? 12 : 0,
//                   ),
//                   child: SizedBox(
//                     width: 48.h,
//                     height: 48.h,
//                     child: RawKeyboardListener(
//                       focusNode: FocusNode(),
//                       onKey: (event) => _onKeyPressed(event, index),
//                       child: TextFormField(
//                         controller: _controllers[index],
//                         focusNode: _focusNodes[index],
//                         textAlign: TextAlign.center,
//                         keyboardType: TextInputType.number,
//                         maxLength: 1,
//                         style: TextStyle(
//                           fontSize: 20.sp,
//                           fontWeight: FontWeight.bold,
//                         ),
//                         decoration: InputDecoration(
//                           counterText: '',
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(8),
//                             borderSide: BorderSide.none,
//                           ),
//                           focusedBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(8),
//                             borderSide:  BorderSide(
//                               color: AppColors.pinkMagenta,
//                               // color: Color(0xFF4CAF50),
//                               width: 2,
//                             ),
//                           ),
//                           enabledBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(8),
//                             borderSide: BorderSide.none,
//                           ),
//                           filled: true,
//                           fillColor: Colors.grey.shade100,
//                           contentPadding: EdgeInsets.symmetric(
//                             vertical: 10.h,
//                             horizontal: 16.w,
//                           ),
//                           isDense: true,
//                         ),
//                         inputFormatters: [
//                           FilteringTextInputFormatter.digitsOnly,
//                         ],
//                         onChanged: (value) => _onDigitChanged(value, index),
//                       ),
//                     ),
//                   ),
//                 );
//               }),
//             ),
//
//             Spacing.height(20),
//
//             // Resend code button
//             InkWell(
//               onTap: widget.onResendCode,
//               child: CommonText(
//                 text: 'Send the code again',
//                 fontSize: AppDimensions.fontMedium,
//                 fontWeight: AppFontWeights.bold,
//                 color: AppColors.pinkMagenta,
//               ),
//             ),
//
//             Spacing.height(24),
//
//             CommonButton(
//               width: double.infinity,
//               text: 'Verify',
//               backgroundColor: _isCodeComplete ? AppColors.pinkMagenta : AppColors.lightPinkMagenta,
//               // backgroundColor: _isCodeComplete ? AppColors.pinkMagenta : AppColors.lightGreen,
//               onPressed: _isCodeComplete && widget.onVerify!=null ?
//               widget.onVerify!(_verificationCode) : null,
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
class FarmerEgeVerificationDialog extends StatefulWidget {
  final String phoneNumber;
  final Function(String)? onVerify;
  final VoidCallback? onResendCode;
  final bool isLoading;

  const FarmerEgeVerificationDialog({
    super.key,
    required this.phoneNumber,
    this.onVerify,
    this.onResendCode, required this.isLoading,
  });

  @override
  State<FarmerEgeVerificationDialog> createState() => _FarmerEgeVerificationDialogState();
}

class _FarmerEgeVerificationDialogState extends State<FarmerEgeVerificationDialog> {
  final List<TextEditingController> _controllers =
  List.generate(4, (index) => TextEditingController());
  final List<FocusNode> _focusNodes =
  List.generate(4, (index) => FocusNode());

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _onDigitChanged(String value, int index) {
    if (value.isNotEmpty) {
      if (index < 3) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
        // Removed auto-verification - user must click verify button
        // if (widget.onVerify != null) widget.onVerify!(_verificationCode);
      }
    }
    setState(() {});
  }

  void _onKeyPressed(RawKeyEvent event, int index) {
    if (event is RawKeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.backspace) {
      if (_controllers[index].text.isEmpty && index > 0) {
        _focusNodes[index - 1].requestFocus();
      }
    }
    setState(() {});
  }

  String get _verificationCode {
    return _controllers.map((controller) => controller.text).join();
  }

  bool get _isCodeComplete {
    return _verificationCode.length == 4 && _verificationCode.replaceAll(RegExp(r'\D'), '').length == 4;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      alignment: Alignment.center,
      insetPadding: AppDimensions.paddingHorizontalMedium,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Container(
        padding: AppDimensions.paddingAllMedium.copyWith(top: 25.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: AppColors.backGroundColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: InkWell(
                onTap: () {
                  Get.back();
                },
                child: Icon(
                  Icons.close,
                  color: AppColors.closeColor,
                ),
              ),
            ),
            Row(
              children: [
                getSvgImage(ImagePath.appLogoPinkSvg, height: 44, width: 44),
                Spacing.width(12),
                CommonText(
                  text: AppTexts.ege,
                  fontSize: AppDimensions.fontLarge,
                  fontWeight: AppFontWeights.black,
                  color: AppColors.blueColor,
                ),
              ],
            ),
            Spacing.height(32),
            CommonText(
              text: AppTexts.enterVerificationCode,
              fontSize: AppDimensions.fontLarge,
              fontWeight: AppFontWeights.bold,
              color: AppColors.blueColor,
            ),
            Spacing.height(16),
            CommonText(
              text: AppTexts.weHaveJustSentVerificationCodeTo,
              fontSize: AppDimensions.fontMedium,
              fontWeight: AppFontWeights.medium,
              color: AppColors.slateGray,
            ),
            CommonText(
              text: widget.phoneNumber,
              fontSize: AppDimensions.fontMedium,
              fontWeight: AppFontWeights.medium,
              color: AppColors.slateGray,
            ),
            Spacing.height(32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) {
                return Container(
                  margin: EdgeInsets.only(right: index < 3 ? 12 : 0),
                  child: SizedBox(
                    width: 48.h,
                    height: 48.h,
                    child: RawKeyboardListener(
                      focusNode: FocusNode(),
                      onKey: (event) => _onKeyPressed(event, index),
                      child: TextFormField(
                        controller: _controllers[index],
                        focusNode: _focusNodes[index],
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold
                        ),
                        decoration: InputDecoration(
                          counterText: '',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              color: AppColors.pinkMagenta,
                              width: 2.w
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide.none,// 9879838537
                          ),
                          contentPadding: EdgeInsets.only(top: 0.h,bottom: 0.h),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                        ),

                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        onChanged: (value) => _onDigitChanged(value, index),
                      ),
                    ),
                  ),
                );
              }),
            ),

            Spacing.height(20),

            InkWell(
              onTap: widget.onResendCode,
              child: CommonText(
                text: AppTexts.sendTheCodeAgain,
                fontSize: AppDimensions.fontMedium,
                fontWeight: AppFontWeights.bold,
                color: AppColors.pinkMagenta,
              ),
            ),

            Spacing.height(24),

            CommonButton(
              width: double.infinity,
              text: AppTexts.verify,
              backgroundColor: _isCodeComplete
                  ? AppColors.pinkMagenta
                  : AppColors.lightPinkMagenta,
              isLoading: widget.isLoading,
              onPressed: _isCodeComplete && widget.onVerify != null
                  ? () => widget.onVerify!(_verificationCode)
                  : null,
            )
          ],
        ),
      ),
    );
  }
}
