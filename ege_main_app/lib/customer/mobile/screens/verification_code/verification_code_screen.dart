// import 'package:ege_main_app/screens/enable_fingerprint/enable_fingerprint_screen.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/widgets/common_button_widget.dart';
// import 'package:ege_main_app/widgets/common_text.dart';
// import 'package:ege_main_app/widgets/spacing_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class ActivateAccountScreen extends StatefulWidget {
//   const ActivateAccountScreen({super.key});
//
//   @override
//   _ActivateAccountScreenState createState() => _ActivateAccountScreenState();
// }
//
// class _ActivateAccountScreenState extends State<ActivateAccountScreen> {
//   List<String> verificationCode = ['', '', '', '', ''];
//   List<FocusNode> focusNodes = List.generate(5, (index) => FocusNode());
//
//   @override
//   void dispose() {
//     for (var node in focusNodes) {
//       node.dispose();
//     }
//     super.dispose();
//   }
//
//   void _onCodeChanged(String value, int index) {
//     setState(() {
//       verificationCode[index] = value;
//     });
//
//     if (value.isNotEmpty && index < 4) {
//       focusNodes[index + 1].requestFocus();
//     }
//   }
//
//   void _onBackspace(int index) {
//     if (verificationCode[index].isEmpty && index > 0) {
//       focusNodes[index - 1].requestFocus();
//       setState(() {
//         verificationCode[index - 1] = '';
//       });
//     }
//   }
//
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
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Spacing.height(20),
//             CommonText(
//               text: 'Activate Account!',
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//             ),
//             Spacing.height(10),
//             CommonText(
//               text: 'Enter the verification code sent to',
//               fontSize: 14,
//               color: AppColors.blueLightGray,
//             ),
//             CommonText(
//               text: '*******dyne@mail.com',
//               fontSize: 14,
//               color: AppColors.buttonColor,
//             ),
//
//             Spacing.height(40),
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingSmall),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: List.generate(5, (index) {
//                   return Container(
//                     width: 60,
//                     height: 60,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(
//                         color: verificationCode[index].isNotEmpty ? Colors.black : Colors.grey[300]!,
//                         width: 2,
//                       ),
//                     ),
//                     child: Center(
//                       child: TextField(
//                         focusNode: focusNodes[index],
//                         textAlign: TextAlign.center,
//                         keyboardType: TextInputType.number,
//                         maxLength: 1,
//                         style: TextStyle(
//                           fontSize: 24,
//                           fontWeight: FontWeight.w500,
//                         ),
//                         decoration: InputDecoration(
//                           border: InputBorder.none,
//                           counterText: '',
//                         ),
//                         onChanged: (value) => _onCodeChanged(value, index),
//                         onTap: () {
//                           if (verificationCode[index].isNotEmpty) {
//                             setState(() {
//                               verificationCode[index] = '';
//                             });
//                           }
//                         },
//                       ),
//                     ),
//                   );
//                 }),
//               ),
//             ),
//
//             Spacing.height(30),
//
//             GestureDetector(
//               onTap: () {
//                 // Handle send new code
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(content: Text('New code sent!')),
//                 );
//               },
//               child: CommonText(
//                 text: 'Send a new code',
//                 fontWeight: FontWeight.w700,
//                 color: AppColors.darkOrange,
//               ),
//             ),
//
//             Spacer(),
//
//             // Confirm Button
//             SizedBox(
//               width: double.infinity,
//               height: 56,
//               child: ElevatedButton(
//                 // onPressed: verificationCode.every((code) => code.isNotEmpty)
//                 //     ? () {
//                 //         // Handle confirmation
//                 //         String fullCode = verificationCode.join();
//                 //         print('Verification code: $fullCode');
//                 //         ScaffoldMessenger.of(context).showSnackBar(
//                 //           SnackBar(content: Text('Account activated!')),
//                 //         )
//                 //       }
//                 //     : null,
//                 onPressed: () {
//                   Get.to(FingerprintEnableScreen());
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Color(0xFF1A1B2E),
//                   disabledBackgroundColor: Colors.grey[300],
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(28),
//                   ),
//                   elevation: 0,
//                 ),
//                 child: Text(
//                   'Confirm',
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//
//             // CommonButton(
//             //   width: double.infinity,
//             //   text: 'Confirm',
//             //   backgroundColor: AppColors.buttonColor,
//             //   // onPressed: verificationCode.every((code) => code.isNotEmpty)
//             //   //     ? () {
//             //   //         // Handle confirmation
//             //   //         String fullCode = verificationCode.join();
//             //   //         print('Verification code: $fullCode');
//             //   //         ScaffoldMessenger.of(context).showSnackBar(
//             //   //           SnackBar(content: Text('Account activated!')),
//             //   //         );
//             //   //       }
//             //   //     : null,
//             // ),
//
//             SizedBox(height: 40),
//           ],
//         ),
//       ),
//     );
//   }
// }
