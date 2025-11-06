// /// add new N.
// import 'package:ege_main_app/customer/mobile/screens/profile/carbon_Impact_screen.dart';
// import 'package:ege_main_app/customer/mobile/screens/profile/delivery_edit_profile_screen.dart';
// import 'package:ege_main_app/customer/mobile/screens/profile/transaction_screen.dart';
// import 'package:ege_main_app/customer/mobile/screens/settings/settings_screen.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class MobileProfileScreen extends StatelessWidget {
//   const MobileProfileScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.buttonColor,
//       appBar: CommonAppBar(
//         forceMaterialTransparency: true,
//         iconColor: AppColors.backGroundColor,
//         leading: InkWell(
//             onTap: () {
//               Get.back();
//             },
//             child: Icon(Icons.arrow_back, color: AppColors.backGroundColor)),
//       ),
//       body: Column(
//         children: [
//           SizedBox(
//             width: double.infinity,
//             child: Column(
//               children: [
//                 Spacing.height(20),
//                 Container(
//                   height: 80.h,
//                   width: 80.w,
//                   decoration: BoxDecoration(
//                       color: AppColors.backGroundColor,
//                       shape: BoxShape.circle,
//                       image: DecorationImage(
//                           image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSg5rJ9bo6bWmO5V55oahnFe3fH8B38cp6guQ&s"))),
//                 ),
//                 Spacing.height(16),
//                 CommonText(
//                   text: 'Jackson Carter',
//                   color: AppColors.backGroundColor,
//                   fontSize: AppDimensions.fontXMedium,
//                   fontWeight: FontWeight.w700,
//                 ),
//                 Spacing.height(8),
//                 CommonButton(
//                   text: 'Premium Member',
//                   fontSize: AppDimensions.fontSmall - 2,
//                   backgroundColor: AppColors.darkOrange,
//                   textColor: AppColors.backGroundColor,
//                   height: 24.h,
//                   width: 130.w,
//                   icon: getSvgImage("diamond.svg", color: AppColors.backGroundColor, height: 15.h, width: 14.w),
//                   padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingSmall, vertical: AppDimensions.paddingSmall - 4),
//                   onPressed: () {},
//                 ),
//                 Spacing.height(32),
//               ],
//             ),
//           ),
//           Expanded(
//             child: Container(
//               decoration: BoxDecoration(
//                 color: AppColors.backGroundColor,
//               ),
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Spacing.height(24),
//                     CommonText(
//                       text: 'Quick View',
//                       color: AppColors.buttonColor,
//                       fontSize: AppDimensions.fontXMedium,
//                       fontWeight: FontWeight.w700,
//                     ),
//                     Spacing.height(24),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         _buildQuickAction("wallet.svg", 'Payment'),
//                         _buildQuickAction("box.svg", 'Last Order'),
//                         _buildQuickAction("truck-delivery.svg", 'Track Order'),
//                         _buildQuickAction("star.svg", 'Review'),
//                       ],
//                     ),
//                     Spacing.height(32),
//                     Expanded(
//                       child: SingleChildScrollView(
//                         child: Column(
//                           children: [
//                             _buildMenuItem(
//                               image: "wallet_gray.svg",
//                               title: 'Transaction',
//                               onTap: () {
//                                 Get.to(TransactionScreen());
//                               },
//                             ),
//                             _buildMenuItem(
//                               image: "low_carbon.svg",
//                               title: 'Carbon Impact',
//                               onTap: () {
//                                 Get.to(CarbonImpactScreen());
//                               },
//                             ),
//                             _buildMenuItem(
//                               image: "setting.svg",
//                               title: 'Settings',
//                               onTap: () {
//                                 Get.to(CSettingsScreen());
//                               },
//                             ),
//                             _buildMenuItem(
//                               image: "question-circle-outlined.svg",
//                               title: 'Get Help',
//                               isLast: true,
//                               onTap: () {},
//                             ),
//                             CommonButton(
//                               text: 'Edit',
//                               fontSize: AppDimensions.fontSmall - 2,
//                               backgroundColor: AppColors.darkOrange,
//                               textColor: AppColors.backGroundColor,
//                               // height: 24.h,
//                               width: 130.w,
//                               icon: getSvgImage(
//                                 "diamond.svg",
//                                 color: AppColors.backGroundColor,
//                                 height: 15.h,
//                                 width: 14.w,
//                               ),
//                               padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingSmall, vertical: AppDimensions.paddingSmall - 8),
//                               onPressed: () {
//                                 Get.to(MobileEditProfileScreen());
//                               },
//                             ),
//                             Spacing.height(32),
//
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildQuickAction(String image, String label) {
//     return Column(
//       children: [
//         Container(
//             padding: EdgeInsets.all(18.r),
//             decoration: BoxDecoration(color: AppColors.lightXXGray, shape: BoxShape.circle),
//             child: getSvgImage(image)),
//         Spacing.height(12),
//         CommonText(
//           text: label,
//           color: AppColors.buttonColor,
//           fontSize: AppDimensions.fontSmall,
//           fontWeight: FontWeight.w500,
//         ),
//       ],
//     );
//   }
//
//   Widget _buildMenuItem({
//     required String image,
//     required String title,
//     VoidCallback? onTap,
//     bool isLast = false,
//   }) {
//     return Column(children: [
//       InkWell(
//           onTap: onTap,
//           child: Row(children: [
//             getSvgImage(image, height: 24.h, width: 24.w),
//             Spacing.width(16),
//             Expanded(
//                 child: CommonText(
//               text: title,
//               color: AppColors.buttonColor,
//               fontSize: AppDimensions.fontMedium,
//               fontWeight: FontWeight.w500,
//             )),
//             Icon(
//               Icons.arrow_forward_ios,
//               size: 20.r,
//               color: AppColors.blueLightGray,
//             )
//           ])),
//       Spacing.height(16),
//       if (!isLast) Divider(height: 1.5.h, thickness: 0.8, color: AppColors.lightXGray),
//       Spacing.height(16),
//     ]);
//   }
// }
