/// Language Section hide

// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/farmer/controller/setting/setting_controller.dart';
// import 'package:ege_main_app/farmer/screen/notifications/farmer_notifications_screen.dart';
// import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
// import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// import '../../background_container_screen.dart';
//
// class SettingLanguagesScreen extends StatefulWidget {
//   const SettingLanguagesScreen({super.key});
//
//   @override
//   State<SettingLanguagesScreen> createState() => _SettingLanguagesScreenState();
// }
//
// class _SettingLanguagesScreenState extends State<SettingLanguagesScreen> {
//   final FSettingController fSettingController = Get.put(FSettingController());
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.gray,
//       appBar: FCommonAppBar(
//         shadowColor: AppColors.borderColor,
//         backgroundColor: AppColors.pinkMagenta,//backGroundColor,
//         leading: Builder(
//           builder: (context) => IconButton(
//             icon: Icon(
//               Icons.menu,
//               color: AppColors.backGroundColor,//buttonColor,
//             ),
//             onPressed: () {
//               Scaffold.of(context).openDrawer();
//             },
//           ),
//         ),
//         title: '',
//         // actions: [
//         //   getSvgImage('mail.svg', color: AppColors.buttonColor),
//         //   Spacing.width(12),
//         //   InkWell(
//         //     onTap: () {
//         //       Get.to(FNotificationsScreen());
//         //     },
//         //     child: getSvgImage(
//         //       'notification.svg',
//         //       color: AppColors.buttonColor,
//         //       height: 20,
//         //       width: 20,
//         //     ),
//         //   ),
//         //   Spacing.width(12),
//         //   InkWell(
//         //     child: getAssetImage("avatar.png", height: 35, width: 35),
//         //     onTap: () {},
//         //   ),
//         //   Spacing.width(12),
//         // ],
//       ),
//       drawer: const CommonDrawer(),
//       body: BackgroundContainer(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: AppDimensions.paddingAllXMedium,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   decoration: BoxDecoration(
//                     color: AppColors.backGroundColor,
//                     borderRadius: BorderRadiusDirectional.circular(12),
//                   ),
//                   child: Padding(
//                     padding: EdgeInsets.all(16.r),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         CommonText(
//                           text: 'Languages',
//                           fontSize: AppDimensions.fontLarge,
//                           fontWeight: FontWeight.bold,
//                         ),
//                         Spacing.height(5),
//                         CommonText(
//                           text: 'Tempor velit at at est mi ut morbi viverra.',
//                           fontSize: AppDimensions.fontMedium,
//                           color: AppColors.slateGray,
//                           fontWeight: AppFontWeights.medium,
//                         ),
//                         Spacing.height(32),
//                         FCustomTextField(
//                           controller: fSettingController.searchController,
//                           hintText: 'Search languages...',
//                           fillColor: AppColors.gray,
//                           prefixIcon: Icons.search,
//                           fillColorCheck: true,
//                           focusedPrefixIconColor: AppColors.buttonColor,
//                           focusedBorderColor: Colors.transparent,
//                           keyboardType: TextInputType.name,
//                         ),
//                         Spacing.height(32),
//                         Column(
//                           children: fSettingController.languages.map((language) {
//                             return Column(
//                               children: [
//                                 _buildLanguageItem(
//                                   language['name'],
//                                   language['flag'],
//                                   language['isSelected'],
//                                 ),
//                                 if (language != fSettingController.languages.last) Spacing.height(20),
//                               ],
//                             );
//                           }).toList(),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildLanguageItem(String languageName, String flag, bool isSelected) {
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           fSettingController.selectedLanguage = languageName;
//           // Update selection status
//           for (var lang in fSettingController.languages) {
//             lang['isSelected'] = lang['name'] == languageName;
//           }
//         });
//       },
//       child: Padding(
//         padding: EdgeInsets.only(bottom: 15.h),
//         child: Row(
//           children: [
//             // Flag
//             Center(
//               child: Text(
//                 flag,
//                 style: const TextStyle(fontSize: 16),
//               ),
//             ),
//             Spacing.width(16),
//
//             // Language Name
//             Expanded(
//               child: CommonText(
//                 text: languageName,
//                 fontSize: AppDimensions.fontMedium,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//
//             // Selection Indicator
//             if (isSelected)
//               Container(
//                 width: 20.w,
//                 height: 20.h,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: AppColors.pinkMagenta),
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(
//                   Icons.check,
//                   color: AppColors.pinkMagenta,
//                   size: 15.sp,
//                 ),
//               )
//             else
//               SizedBox(),
//           ],
//         ),
//       ),
//     );
//   }
// }
