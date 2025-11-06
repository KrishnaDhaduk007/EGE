// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// /// Added 01/09
// class PerformanceCard extends StatelessWidget {
//   final String title;
//   final String value;
//   final String? subtitle;
//   final double change;
//   final Color changeColor;
//   final String image;
//   final bool isKg;
//   final bool isChange;
//
//   const PerformanceCard({
//     super.key,
//     required this.title,
//     required this.value,
//     this.subtitle,
//     required this.change,
//     required this.changeColor,
//     required this.image,
//     this.isKg = false,
//     this.isChange = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: isChange ? EdgeInsets.all(12.r) : EdgeInsets.only(left: 12.r,right: 12.r,top:12.r),
//       decoration: BoxDecoration(
//         color: AppColors.backGroundColor,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             blurRadius: 10.r,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               getSvgImage(image, height: 17.h, width: 17.w, color: AppColors.pinkMagenta),
//               Spacing.width(5),
//               CommonText(
//                 text: title,
//                 fontSize: AppDimensions.fontSmall - 2,
//                 fontWeight: AppFontWeights.semiBold,
//               ),
//             ],
//           ),
//           Spacing.height(5),
//           Divider(color: AppColors.borderColor),
//           Spacing.height(10),
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               CommonText(
//                 text: isKg ? value : value,
//                 fontSize: AppDimensions.fontXLarge,
//                 fontWeight: AppFontWeights.bold,
//               ),
//               if (subtitle != null && subtitle!.isNotEmpty) ...[
//                 Spacing.width(4),
//                 Padding(
//                   padding: EdgeInsets.only(bottom: 4.h),
//                   child: CommonText(
//                     text: subtitle!,
//                     fontSize: AppDimensions.fontMedium,
//                     fontWeight: AppFontWeights.medium,
//                   ),
//                 ),
//               ],
//             ],
//           ),
//           Spacing.height(10),
//           isChange ? Row(
//             children: [
//               CommonText(
//                 text: "$change",
//                 fontSize: AppDimensions.fontSmall - 1,
//                 fontWeight: AppFontWeights.bold,
//                 color: changeColor,
//               ),
//               Spacing.width(3),
//               CommonText(
//                 text: "from last week",
//                 fontSize: AppDimensions.fontSmall - 2,
//                 fontWeight: AppFontWeights.medium,
//                 color: AppColors.slateGray,
//               ),
//             ],
//           ) : SizedBox.shrink(),
//         ],
//       ),
//     );
//   }
// }
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
/// Added 01/09
class PerformanceCard extends StatelessWidget {
  final String title;
  final String value;
  final String? subtitle;
  final double change;
  final Color changeColor;
  final String image;
  final bool isKg;
  final bool isChange;

  const PerformanceCard({
    super.key,
    required this.title,
    required this.value,
    this.subtitle,
    required this.change,
    required this.changeColor,
    required this.image,
    this.isKg = false,
    this.isChange = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: isChange ? EdgeInsets.all(12.r) : EdgeInsets.only(left: 12.r,right: 12.r,top:12.r),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              getSvgImage(image, height: 17.h, width: 17.w, color: AppColors.pinkMagenta),
              Spacing.width(5),
              CommonText(
                text: title,
                fontSize: AppDimensions.fontSmall - 2,
                fontWeight: AppFontWeights.semiBold,
              ),
            ],
          ),
          Spacing.height(5),
          Divider(color: AppColors.borderColor),
          Spacing.height(6),
          CommonText(
            text: isKg ? value : value,
            fontSize: AppDimensions.fontXLarge,
            fontWeight: AppFontWeights.bold,
          ),
          Spacing.height(10),
        ],
      ),
    );
  }
}
