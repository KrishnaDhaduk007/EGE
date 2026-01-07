import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// class CommonTabsFilterBar extends StatelessWidget {
//   final List<String> tabs;
//   final int selectedIndex;
//   final ValueChanged<int> onTap;
//
//   const CommonTabsFilterBar({
//     super.key,
//     required this.tabs,
//     required this.selectedIndex,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       child: Row(
//         children: List.generate(
//           tabs.length,
//               (index) {
//             bool isSelected = selectedIndex == index;
//             return GestureDetector(
//               onTap: () => onTap(index),
//               child: Container(
//                 margin: EdgeInsets.only(left: AppDimensions.paddingSmall),
//                 padding: EdgeInsets.symmetric(
//                   horizontal: AppDimensions.paddingMedium,
//                   vertical: AppDimensions.paddingSmall + 2,
//                 ),
//                 decoration: BoxDecoration(
//                   border: Border.all(
//                     color: isSelected ? AppColors.darkOrange : AppColors.lightGray,
//                   ),
//                   color: AppColors.backGroundColor,
//                   borderRadius: BorderRadius.circular(30.r),
//                 ),
//                 alignment: Alignment.center,
//                 child: CommonText(
//                   text:tabs[index],
//                   fontSize: AppDimensions.fontMedium,
//                   fontWeight: isSelected ? AppFontWeights.bold : AppFontWeights.medium,
//                   color: isSelected ? AppColors.darkOrange : AppColors.buttonColor,
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
class CommonTabsFilterBar extends StatelessWidget {
  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTap;
  final bool isMobile;

  const CommonTabsFilterBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTap,
    this.isMobile = false,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          tabs.length,
              (index) {
            bool isSelected = selectedIndex == index;
            return GestureDetector(
              onTap: () => onTap(index),
              child: Container(
                margin: EdgeInsets.only(left: isMobile ? 6.w : AppDimensions.paddingSmall),
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 8.w : AppDimensions.paddingMedium - 2.w,
                  vertical: isMobile ? 4.h : AppDimensions.paddingSmall - 2,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: isSelected ? AppColors.darkOrange : AppColors.lightGray,
                  ),
                  color: isSelected ? AppColors.darkOrange : AppColors.backGroundColor,
                  borderRadius: BorderRadius.circular(isMobile ? 20.r : 30.r),
                ),
                alignment: Alignment.center,
                child: CommonText(
                  text: tabs[index],
                  fontSize: isMobile ? AppDimensions.fontSmall - 2.sp : AppDimensions.fontSmall,
                  fontWeight: isSelected ? AppFontWeights.bold : AppFontWeights.medium,
                  color: isSelected ? AppColors.backGroundColor : AppColors.buttonColor,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
