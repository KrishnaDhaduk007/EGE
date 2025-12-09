import 'package:ege_main_app/customer/mobile/screens/face_recognition/face_recognition_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;

import 'package:get/get.dart';

class FingerprintEnableScreen extends StatefulWidget {
  const FingerprintEnableScreen({super.key});

  @override
  _FingerprintEnableScreenState createState() => _FingerprintEnableScreenState();
}

class _FingerprintEnableScreenState extends State<FingerprintEnableScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _dotController;
  late Animation<double> pulseAnimation;
  late Animation<double> rotationAnimation;

  @override
  void initState() {
    super.initState();

    // Pulse animation for the center circle
    _pulseController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));
    _pulseController.repeat(reverse: true);

    // Rotation animation for dots
    _dotController = AnimationController(
      duration: Duration(seconds: 8),
      vsync: this,
    );
    rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 2 * math.pi,
    ).animate(CurvedAnimation(
      parent: _dotController,
      curve: Curves.linear,
    ));
    _dotController.repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _dotController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: AppBar(
        backgroundColor:AppColors.backGroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: AppDimensions.paddingHorizontalXMedium,
            child: Column(
              children: [
                Column(
                  children: [
                    Spacing.height(20),
                    CommonText(
                      text: AppTexts.enableFingerprint,
                      fontSize: AppDimensions.fontXLarge,
                      fontWeight: FontWeight.bold,
                    ),
                    Spacing.height(8),
                    CommonText(
                      textAlign: TextAlign.center,
                      text: AppTexts.enableFingerprintAuth,
                      fontSize: AppDimensions.fontMedium,
                      color: AppColors.blueLightGray,
                    ),
                    Spacing.height(30),
                    getSvgImage("fingerprint_image.svg", height: 400, width: 424),
                    Spacing.height(30),
                    CommonButton(
                        width: double.infinity,
                        text: AppTexts.enableFingerprint,
                        onPressed: () {
                          Get.to(FaceRecognitionScreen());
                        }),
                    Spacing.height(16),
                    CommonText(
                      textAlign: TextAlign.center,
                      text: AppTexts.illDoThisLater,
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.bold,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // void _showSuccessDialog() {
  //   HapticFeedback.lightImpact();
  //   showDialog(
  //     context: context,
  //     barrierDismissible: false,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(14),
  //         ),
  //         title: Column(
  //           children: [
  //             Icon(
  //               Icons.check_circle,
  //               color: Color(0xFF34C759),
  //               size: 50,
  //             ),
  //             SizedBox(height: 16),
  //             Text(
  //               'Fingerprint Enabled',
  //               style: TextStyle(
  //                 fontSize: 20,
  //                 fontWeight: FontWeight.w600,
  //                 color: Color(0xFF1C1C1E),
  //               ),
  //             ),
  //           ],
  //         ),
  //         content: Text(
  //           'Your fingerprint authentication has been successfully enabled.',
  //           textAlign: TextAlign.center,
  //           style: TextStyle(
  //             fontSize: 16,
  //             color: Color(0xFF8E8E93),
  //           ),
  //         ),
  //         actions: [
  //           Container(
  //             width: double.infinity,
  //             height: 44,
  //             child: TextButton(
  //               onPressed: () {
  //                 Navigator.of(context).pop();
  //                 Navigator.of(context).pop();
  //               },
  //               child: Text(
  //                 'Done',
  //                 style: TextStyle(
  //                   fontSize: 17,
  //                   fontWeight: FontWeight.w600,
  //                   color: Color(0xFF007AFF),
  //                 ),
  //               ),
  //               style: TextButton.styleFrom(
  //                 backgroundColor: Color(0xFFF2F2F7),
  //                 shape: RoundedRectangleBorder(
  //                   borderRadius: BorderRadius.circular(8),
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }
}
