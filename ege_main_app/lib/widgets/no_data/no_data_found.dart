import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';

/// Added 16/09

class NoDataFound extends StatelessWidget {
  final String message;

  const NoDataFound({super.key, required this.message,});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CommonText(
        text: message,
        fontSize: AppDimensions.fontMedium,
        color: AppColors.slateGray,
        fontWeight: AppFontWeights.medium,
        textAlign: TextAlign.center,
      ),
    );
  }
}


















// class NoDataFound extends StatelessWidget {
//   final String message;
//   final String? icon;
//   final double? iconSize;
//
//   const NoDataFound({
//     super.key,
//     required this.message,
//     this.icon,
//     this.iconSize = 80,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           if (icon != null) ...[
//             getSvgImage(icon!, height: iconSize, width: iconSize),
//             SizedBox(height: 16),
//           ],
//           CommonText(
//             text: message,
//             fontSize: AppDimensions.fontMedium,
//             color: AppColors.slateGray,
//             fontWeight: AppFontWeights.medium,
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }
// }
