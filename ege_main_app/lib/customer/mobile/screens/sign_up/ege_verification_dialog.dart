import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EgeVerificationDialog extends StatefulWidget {
  final String phoneNumber;
  final VoidCallback? onVerify;
  final VoidCallback? onResendCode;

  const EgeVerificationDialog({
    Key? key,
    required this.phoneNumber,
    this.onVerify,
    this.onResendCode,
  }) : super(key: key);

  @override
  State<EgeVerificationDialog> createState() => _EgeVerificationDialogState();
}

class _EgeVerificationDialogState extends State<EgeVerificationDialog> {
  final List<TextEditingController> _controllers = List.generate(6, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());

  @override
  void initState() {
    super.initState();
  }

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
      if (index < 5) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
      }
    }
    setState(() {});
  }

  void _onKeyPressed(RawKeyEvent event, int index) {
    if (event is RawKeyDownEvent && event.logicalKey == LogicalKeyboardKey.backspace) {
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
    return _verificationCode.length == 6 && _verificationCode.replaceAll(RegExp(r'\D'), '').length == 6;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        width: 430.w,
        padding: AppDimensions.paddingAllXLarge.copyWith(top: 25.h),
        color: AppColors.backGroundColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header with logo and close button
            Row(
              children: [
                getSvgImage(ImagePath.egeLogoNewSvg, height: 40, width: 40),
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
              text: 'Enter verification code',
              fontSize: AppDimensions.fontXLarge,
              fontWeight: AppFontWeights.bold,
              color: AppColors.blueColor,
            ),
            Spacing.height(16),
            CommonText(
              text: 'We have just sent a verification code to',
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.medium,
              color: AppColors.slateGray,
            ),
            CommonText(
              text: '(671) 565-0110',
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.medium,
              color: AppColors.slateGray,
            ),
            Spacing.height(32),

            // Verification code input boxes
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(6, (index) {
                return Container(
                  margin: EdgeInsets.only(
                    right: index < 5 ? 12 : 0,
                  ),
                  child: SizedBox(
                    width: 48.w,
                    height: 75.h,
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
                          fontWeight: FontWeight.bold,
                        ),
                        decoration: InputDecoration(
                          counterText: '',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: Color(0xFF4CAF50),
                              width: 2,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 16.h,
                            horizontal: 16.w,
                          ),
                          isDense: true,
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

            Spacing.height(30),

            // Resend code button
            InkWell(
              onTap: widget.onResendCode,
              child: CommonText(
                text: 'Send the code again',
                fontSize: AppDimensions.fontSmall,
                fontWeight: AppFontWeights.bold,
                color: AppColors.pinkMagenta,
              ),
            ),

            Spacing.height(24),

            CommonButton(
              width: double.infinity,
              text: 'Verify',
              backgroundColor: _isCodeComplete ? AppColors.pinkMagenta : AppColors.lightPinkMagenta, // Blue until valid
              // backgroundColor: _isCodeComplete ? AppColors.pinkMagenta : AppColors.lightGreen, // Blue until valid
              onPressed: _isCodeComplete ? widget.onVerify : null,
            )
          ],
        ),
      ),
    );
  }
}
