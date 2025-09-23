/// Language Section hide
// import 'package:ege_main_app/customer/controller/settings/settings_controller.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// /// add new N. 01/06
// class LanguageScreen extends StatefulWidget {
//   const LanguageScreen({super.key});
//
//   @override
//   State<LanguageScreen> createState() => _LanguageScreenState();
// }
//
// class _LanguageScreenState extends State<LanguageScreen> {
//   final SettingsController controller = Get.put(SettingsController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backGroundColor,
//       appBar: CommonAppBar(
//         title: "Language",
//         leading: InkWell(
//           onTap: () => Get.back(),
//           child: const Icon(Icons.arrow_back, color: AppColors.buttonColor),
//         ),
//         actions: [],
//       ),
//       body: Column(
//         children: [
//           Spacing.height(24),
//           Container(
//             margin: EdgeInsets.symmetric(horizontal: 20),
//             decoration: BoxDecoration(
//               border: Border.all(color: AppColors.lightGray),
//               borderRadius: BorderRadius.circular(30.r),
//             ),
//             child: TextField(
//               controller: controller.searchController,
//               focusNode: controller.searchFocusNode,
//               decoration: InputDecoration(
//                 hintText: 'Search Language',
//                 hintStyle: TextStyle(
//                   color: AppColors.blueGrey,
//                   fontSize: AppDimensions.fontMedium,
//                   fontWeight: FontWeight.w500,
//                 ),
//                 prefixIcon: Icon(Icons.search, color: AppColors.iconGrayColor),
//                 suffixIcon: Obx(() => controller.showClearButton.value
//                     ? IconButton(
//                         icon: Icon(Icons.close, color: AppColors.iconGrayColor, size: 20.r),
//                         onPressed: controller.clearSearch,
//                       )
//                     : const SizedBox()),
//                 border: InputBorder.none,
//                 contentPadding: EdgeInsets.symmetric(
//                   horizontal: AppDimensions.paddingMedium,
//                   vertical: AppDimensions.paddingMedium - 4,
//                 ),
//               ),
//               textInputAction: TextInputAction.search,
//             ),
//           ),
//           Spacing.height(10),
//           Expanded(
//             child: Obx(() => ListView.separated(
//                   padding: AppDimensions.paddingAllXMedium,
//                   itemCount: controller.filteredLanguages.length,
//                   separatorBuilder: (context, index) => Spacing.height(16),
//                   itemBuilder: (context, index) {
//                     final language = controller.filteredLanguages[index];
//                     return Obx(() {
//                       final isSelected = controller.selectedLanguage.value == language['name'];
//                       return InkWell(
//                         onTap: () => controller.selectLanguage(language['name']),
//                         child: Container(
//                           padding: AppDimensions.paddingAllMedium,
//                           decoration: BoxDecoration(
//                             color: AppColors.backGroundColor,
//                             borderRadius: BorderRadius.circular(16.r),
//                             border: Border.all(
//                               color: isSelected ? AppColors.darkOrange : AppColors.lightGray,
//                               width: 1.w,
//                             ),
//                           ),
//                           child: Row(
//                             children: [
//                               Container(
//                                 padding: EdgeInsets.all(12.r),
//                                 decoration: BoxDecoration(
//                                   color: AppColors.lightXXGray,
//                                   shape: BoxShape.circle,
//                                 ),
//                                 child: CommonText(
//                                   text: language['flag'],
//                                   color: AppColors.blueLightGray,
//                                   fontSize: AppDimensions.fontMedium,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                               Spacing.width(12),
//                               Expanded(
//                                 child: CommonText(
//                                   text: language['name'],
//                                   color: AppColors.buttonColor,
//                                   fontSize: AppDimensions.fontMedium,
//                                   fontWeight: FontWeight.w700,
//                                 ),
//                               ),
//                               if (isSelected)
//                                 Container(
//                                   width: 20.w,
//                                   height: 20.h,
//                                   decoration: BoxDecoration(
//                                     color: AppColors.darkOrange,
//                                     shape: BoxShape.circle,
//                                   ),
//                                   child: Icon(Icons.check, color: AppColors.backGroundColor, size: 14.r),
//                                 ),
//                             ],
//                           ),
//                         ),
//                       );
//                     });
//                   },
//                 )),
//           ),
//         ],
//       ),
//     );
//   }
// }
