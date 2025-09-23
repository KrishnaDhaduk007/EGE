// // import 'package:ege_main_app/customer/widgets/common_text.dart';
// // import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// // import 'package:ege_main_app/farmer/controller/setting/setting_controller.dart';
// // import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
// // import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
// // import 'package:ege_main_app/utils/colors.dart';
// // import 'package:ege_main_app/utils/constant.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:flutter_switch/flutter_switch.dart';
// // import 'package:get/get.dart';
// // import '../../background_container_screen.dart';
// //
// // class SettingPushNotificationsScreen extends StatefulWidget {
// //   const SettingPushNotificationsScreen({super.key});
// //
// //   @override
// //   State<SettingPushNotificationsScreen> createState() => _SettingPushNotificationsScreenState();
// // }
// //
// // class _SettingPushNotificationsScreenState extends State<SettingPushNotificationsScreen> {
// //   final FSettingController fSettingController = Get.put(FSettingController());
// //   String? currentSection;
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: AppColors.gray,
// //       appBar: FCommonAppBar(
// //         shadowColor: AppColors.borderColor,
// //         backgroundColor: AppColors.pinkMagenta,//backGroundColor,
// //         leading: Builder(
// //           builder: (context) => IconButton(
// //             icon: Icon(
// //               Icons.menu,
// //               color: AppColors.backGroundColor,//buttonColor,
// //             ),
// //             onPressed: () {
// //               Scaffold.of(context).openDrawer();
// //             },
// //           ),
// //         ),
// //         title: '',
// //         // actions: [
// //         //   getSvgImage('mail.svg', color: AppColors.buttonColor),
// //         //   Spacing.width(12),
// //         //   InkWell(
// //         //     onTap: () {
// //         //       Get.to(FNotificationsScreen());
// //         //     },
// //         //     child: getSvgImage(
// //         //       'notification.svg',
// //         //       color: AppColors.buttonColor,
// //         //       height: 20,
// //         //       width: 20,
// //         //     ),
// //         //   ),
// //         //   Spacing.width(12),
// //         //   InkWell(
// //         //     child: getAssetImage("avatar.png", height: 35, width: 35),
// //         //     onTap: () {},
// //         //   ),
// //         //   Spacing.width(12),
// //         // ],
// //       ),
// //       drawer: const CommonDrawer(),
// //       body: BackgroundContainer(
// //         child: SingleChildScrollView(
// //           child: Padding(
// //             padding: AppDimensions.paddingAllXMedium,
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Container(
// //                   width: double.infinity,
// //                   decoration: BoxDecoration(
// //                     color: AppColors.backGroundColor,
// //                     borderRadius: BorderRadiusDirectional.circular(12),
// //                   ),
// //                   child: Padding(
// //                     padding: EdgeInsets.all(16.r),
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         Column(
// //                           crossAxisAlignment: CrossAxisAlignment.start,
// //                           children: fSettingController.toggleItems.map((item) {
// //                             final isNewSection = currentSection != item['section'];
// //                             currentSection = item['section'];
// //
// //                             return Column(
// //                               crossAxisAlignment: CrossAxisAlignment.start,
// //                               children: [
// //                                 if (isNewSection) ...[
// //                                   // Spacing.height(32),
// //                                   CommonText(
// //                                     text: item['section']!,
// //                                     fontSize: AppDimensions.fontLarge,
// //                                     fontWeight: AppFontWeights.bold,
// //                                   ),
// //                                   Spacing.height(24),
// //                                 ],
// //                                 _buildToggleItem(
// //                                   item['title']!,
// //                                   item['description']!,
// //                                   item['key']!,
// //                                 ),
// //                                 Spacing.height(20),
// //                               ],
// //                             );
// //                           }).toList(),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildToggleItem(String title, String description, String toggleKey) {
// //     return Padding(
// //       padding: EdgeInsets.only(bottom: 10.h),
// //       child: Row(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           // Texts
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 CommonText(
// //                   text: title,
// //                   fontSize: AppDimensions.fontMedium,
// //                   fontWeight: AppFontWeights.semiBold,
// //                 ),
// //                 Spacing.height(5),
// //                 CommonText(
// //                   text: description,
// //                   fontSize: AppDimensions.fontSmall,
// //                   fontWeight: AppFontWeights.medium,
// //                   color: AppColors.slateGray,
// //                 ),
// //               ],
// //             ),
// //           ),
// //           Spacing.width(16),
// //           // Transform.scale(
// //           //   scale: 0.8,
// //           //   child: Switch(
// //           //     value: fSettingController.toggleStates[toggleKey] ?? false,
// //           //     onChanged: (value) {
// //           //       setState(() {
// //           //         fSettingController.toggleStates[toggleKey] = value;
// //           //       });
// //           //     },
// //           //     activeColor: Colors.white,
// //           //     activeTrackColor: Colors.green,
// //           //     inactiveThumbColor: Colors.white,
// //           //     inactiveTrackColor: Colors.grey[300],
// //           //     materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
// //           //   ),
// //           // ),
// //           FlutterSwitch(
// //             value: fSettingController.toggleStates[toggleKey] ?? false,
// //             onToggle: (value) {
// //               setState(() {
// //                 fSettingController.toggleStates[toggleKey] = value;
// //               });
// //             },
// //             activeColor: AppColors.pinkMagenta,
// //             inactiveColor: AppColors.lightGray,
// //             toggleColor: AppColors.backGroundColor,
// //             width: 44.0.w,
// //             height: 24.0.h,
// //             toggleSize: 24.0,
// //             borderRadius: 30.0,
// //             padding: 2.0,
// //             showOnOff: false,
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/farmer/controller/setting/setting_controller.dart';
// import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_switch/flutter_switch.dart';
// import 'package:get/get.dart';
// import '../../background_container_screen.dart';
//
// class SettingPushNotificationsScreen extends StatefulWidget {
//   const SettingPushNotificationsScreen({super.key});
//
//   @override
//   State<SettingPushNotificationsScreen> createState() => _SettingPushNotificationsScreenState();
// }
//
// class _SettingPushNotificationsScreenState extends State<SettingPushNotificationsScreen> {
//   final FSettingController fSettingController = Get.put(FSettingController());
//   String? currentSection;
//
//   @override
//   void initState() {
//     super.initState();
//     fSettingController.getNotificationSettings();
//   }
//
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
//       ),
//       drawer: const CommonDrawer(),
//       body: BackgroundContainer(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: AppDimensions.paddingAllXMedium,
//             child: GetBuilder<FSettingController>(
//               builder: (controller) {
//                 return Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Container(
//                       width: double.infinity,
//                       decoration: BoxDecoration(
//                         color: AppColors.backGroundColor,
//                         borderRadius: BorderRadiusDirectional.circular(12),
//                       ),
//                       child: Padding(
//                         padding: EdgeInsets.all(16.r),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: fSettingController.toggleItems.map((item) {
//                                 final isNewSection = currentSection != item['section'];
//                                 currentSection = item['section'];
//
//                                 return Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     if (isNewSection) ...[
//                                       CommonText(
//                                         text: item['section']!,
//                                         fontSize: AppDimensions.fontLarge,
//                                         fontWeight: AppFontWeights.bold,
//                                       ),
//                                       Spacing.height(24),
//                                     ],
//                                     _buildToggleItem(
//                                       item['title']!,
//                                       item['description']!,
//                                       item['key']!,
//                                     ),
//                                     Spacing.height(20),
//                                   ],
//                                 );
//                               }).toList(),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 );
//               },
//             ),
//
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildToggleItem(String title, String description, String toggleKey) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: 10.h),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Texts
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CommonText(
//                   text: title,
//                   fontSize: AppDimensions.fontMedium,
//                   fontWeight: AppFontWeights.semiBold,
//                 ),
//                 Spacing.height(5),
//                 CommonText(
//                   text: description,
//                   fontSize: AppDimensions.fontSmall,
//                   fontWeight: AppFontWeights.medium,
//                   color: AppColors.slateGray,
//                 ),
//               ],
//             ),
//           ),
//           Spacing.width(16),
//           FlutterSwitch(
//             value: fSettingController.toggleStates[toggleKey] ?? false,
//             // onToggle: (value) {
//             //   setState(() {
//             //     fSettingController.toggleStates[toggleKey] = value;
//             //   });
//             // },
//             onToggle: (value) {
//               fSettingController.toggleStates[toggleKey] = value;
//               fSettingController.updateNotificationSettings();
//               fSettingController.update();
//             },
//             activeColor: AppColors.pinkMagenta,
//             inactiveColor: AppColors.lightGray,
//             toggleColor: AppColors.backGroundColor,
//             width: 44.0.w,
//             height: 24.0.h,
//             toggleSize: 24.0,
//             borderRadius: 30.0,
//             padding: 2.0,
//             showOnOff: false,
//           ),
//         ],
//       ),
//     );
//   }
// }
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/farmer/controller/setting/setting_controller.dart';
// import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_switch/flutter_switch.dart';
// import 'package:get/get.dart';
// import '../../background_container_screen.dart';
//
// class SettingPushNotificationsScreen extends StatefulWidget {
//   const SettingPushNotificationsScreen({super.key});
//
//   @override
//   State<SettingPushNotificationsScreen> createState() => _SettingPushNotificationsScreenState();
// }
//
// class _SettingPushNotificationsScreenState extends State<SettingPushNotificationsScreen> {
//   final FSettingController fSettingController = Get.put(FSettingController());
//   String? currentSection;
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
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: AppColors.backGroundColor,
//                     borderRadius: BorderRadiusDirectional.circular(12),
//                   ),
//                   child: Padding(
//                     padding: EdgeInsets.all(16.r),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: fSettingController.toggleItems.map((item) {
//                             final isNewSection = currentSection != item['section'];
//                             currentSection = item['section'];
//
//                             return Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 if (isNewSection) ...[
//                                   // Spacing.height(32),
//                                   CommonText(
//                                     text: item['section']!,
//                                     fontSize: AppDimensions.fontLarge,
//                                     fontWeight: AppFontWeights.bold,
//                                   ),
//                                   Spacing.height(24),
//                                 ],
//                                 _buildToggleItem(
//                                   item['title']!,
//                                   item['description']!,
//                                   item['key']!,
//                                 ),
//                                 Spacing.height(20),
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
//   Widget _buildToggleItem(String title, String description, String toggleKey) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: 10.h),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Texts
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CommonText(
//                   text: title,
//                   fontSize: AppDimensions.fontMedium,
//                   fontWeight: AppFontWeights.semiBold,
//                 ),
//                 Spacing.height(5),
//                 CommonText(
//                   text: description,
//                   fontSize: AppDimensions.fontSmall,
//                   fontWeight: AppFontWeights.medium,
//                   color: AppColors.slateGray,
//                 ),
//               ],
//             ),
//           ),
//           Spacing.width(16),
//           // Transform.scale(
//           //   scale: 0.8,
//           //   child: Switch(
//           //     value: fSettingController.toggleStates[toggleKey] ?? false,
//           //     onChanged: (value) {
//           //       setState(() {
//           //         fSettingController.toggleStates[toggleKey] = value;
//           //       });
//           //     },
//           //     activeColor: Colors.white,
//           //     activeTrackColor: Colors.green,
//           //     inactiveThumbColor: Colors.white,
//           //     inactiveTrackColor: Colors.grey[300],
//           //     materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
//           //   ),
//           // ),
//           FlutterSwitch(
//             value: fSettingController.toggleStates[toggleKey] ?? false,
//             onToggle: (value) {
//               setState(() {
//                 fSettingController.toggleStates[toggleKey] = value;
//               });
//             },
//             activeColor: AppColors.pinkMagenta,
//             inactiveColor: AppColors.lightGray,
//             toggleColor: AppColors.backGroundColor,
//             width: 44.0.w,
//             height: 24.0.h,
//             toggleSize: 24.0,
//             borderRadius: 30.0,
//             padding: 2.0,
//             showOnOff: false,
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/controller/setting/setting_controller.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';
import '../../background_container_screen.dart';

class SettingPushNotificationsScreen extends StatefulWidget {
  const SettingPushNotificationsScreen({super.key});

  @override
  State<SettingPushNotificationsScreen> createState() => _SettingPushNotificationsScreenState();
}

class _SettingPushNotificationsScreenState extends State<SettingPushNotificationsScreen> {
  final FSettingController fSettingController = Get.put(FSettingController());
  String? currentSection;

  @override
  void initState() {
    super.initState();
    initData();
  }

  initData() {
    fSettingController.getNotificationSettings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray,
      appBar: FCommonAppBar(
        shadowColor: AppColors.borderColor,
        backgroundColor: AppColors.pinkMagenta,//backGroundColor,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(
              Icons.menu,
              color: AppColors.backGroundColor,//buttonColor,
            ),
            onPressed: () {
              Get.back();
              // Scaffold.of(context).openDrawer();
            },
          ),
        ),
        title: '',
      ),
      drawer: const CommonDrawer(),
      body: BackgroundContainer(
        child: RefreshIndicator(
          onRefresh: () async {
            initData();
          },
          child: SingleChildScrollView(
            child: Padding(
              padding: AppDimensions.paddingAllXMedium,
              child: GetBuilder<FSettingController>(
                builder: (controller) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.backGroundColor,
                          borderRadius: BorderRadiusDirectional.circular(12.r),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(16.r),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: fSettingController.toggleItems.map((item) {
                                  final isNewSection = currentSection != item['section'];
                                  currentSection = item['section'];
                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      if (isNewSection) ...[
                                        CommonText(
                                          text: item['section']!,
                                          fontSize: AppDimensions.fontLarge,
                                          fontWeight: AppFontWeights.bold,
                                        ),
                                        Spacing.height(24),
                                      ],
                                      _buildToggleItem(
                                        item['title']!,
                                        item['description']!,
                                        item['key']!,
                                      ),
                                      Spacing.height(20),
                                    ],
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildToggleItem(String title, String description, String toggleKey) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Texts
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(
                  text: title,
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.semiBold,
                ),
                Spacing.height(5),
                CommonText(
                  text: description,
                  fontSize: AppDimensions.fontSmall,
                  fontWeight: AppFontWeights.medium,
                  color: AppColors.slateGray,
                ),
              ],
            ),
          ),
          Spacing.width(16),
          FlutterSwitch(
            value: fSettingController.toggleStates[toggleKey] ?? false,
            onToggle: (value) {
              fSettingController.toggleStates[toggleKey] = value;
              fSettingController.updateNotificationSettings();
              fSettingController.update();
            },
            activeColor: AppColors.pinkMagenta,
            inactiveColor: AppColors.lightGray,
            toggleColor: AppColors.backGroundColor,
            width: 44.0.w,
            height: 24.0.h,
            toggleSize: 24.0,
            borderRadius: 30.0,
            padding: 2.0,
            showOnOff: false,
          ),
        ],
      ),
    );
  }
}
