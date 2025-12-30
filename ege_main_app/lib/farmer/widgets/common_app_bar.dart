// // import 'package:ege_main_app/customer/widgets/common_text.dart';
// // import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// // import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// // import 'package:ege_main_app/utils/colors.dart';
// // import 'package:ege_main_app/utils/constant.dart';
// // import 'package:ege_main_app/utils/images.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:get/get.dart';
// //
// // import '../screen/notifications/farmer_notifications_screen.dart';
// //
// // class FCommonAppBar extends StatelessWidget implements PreferredSizeWidget {
// //   final Color? textColor;
// //   final Color? iconColor;
// //   final Widget? leading;
// //   final List<Widget>? actions;
// //   final String? title;
// //   final Color? backgroundColor;
// //   final Color? shadowColor;
// //   final double? fontSize;
// //   const FCommonAppBar({
// //     super.key,
// //     this.textColor,
// //     this.iconColor,
// //     this.leading,
// //     this.actions,
// //     this.title,
// //     this.backgroundColor,
// //     this.shadowColor,
// //     this.fontSize,
// //   });
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return AppBar(
// //       // backgroundColor: AppColors.pinkMagenta ?? Colors.transparent,
// //       backgroundColor: backgroundColor ?? Colors.transparent,
// //       shadowColor: Colors.transparent,
// //       // shadowColor: shadowColor ?? Colors.transparent,
// //       elevation: 1,
// //       leading: leading ??
// //           IconButton(
// //             padding: EdgeInsets.only(left: 15.w),
// //             icon: getSvgImage(
// //               ImagePath.appLogoPinkMagenta,
// //               // ImagePath.appLogoGreen,
// //               height: 44,
// //               width: 44,
// //             ),
// //             onPressed: () {},
// //           ),
// //       titleSpacing: 2,
// //       title: CommonText(
// //         text: title ?? 'EGE',
// //         fontSize: fontSize ?? 16,
// //         fontWeight: AppFontWeights.bold,
// //         color: textColor ?? AppColors.backGroundColor,
// //       ),
// //       actions: actions ??
// //           // [
// //           //   getSvgImage('mail.svg', color: AppColors.backGroundColor),
// //           //   Spacing.width(12),
// //           //   InkWell(
// //           //     onTap: () {
// //           //       Get.to(FNotificationsScreen());
// //           //     },
// //           //     child: getSvgImage(
// //           //       'notification.svg',
// //           //       color: AppColors.backGroundColor,
// //           //       height: 20,
// //           //       width: 20,
// //           //     ),
// //           //   ),
// //           //   Spacing.width(12),
// //           //   InkWell(
// //           //     child: Stack(
// //           //       clipBehavior: Clip.none,
// //           //       children: [
// //           //         CircleAvatar(
// //           //           radius: 17.r,
// //           //           backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=3'),
// //           //         ),
// //           //         Positioned(
// //           //           bottom: -6,
// //           //           right: 0,
// //           //           left: 0,
// //           //           child: Container(
// //           //             padding: EdgeInsets.all(2.r),
// //           //             decoration: BoxDecoration(
// //           //               color: AppColors.pinkMagenta,
// //           //               shape: BoxShape.circle,
// //           //             ),
// //           //             child: Icon(
// //           //               Icons.star,
// //           //               size: 11,
// //           //               color: Colors.yellow,
// //           //             ),
// //           //           ),
// //           //         ),
// //           //       ],
// //           //     ),
// //           //     onTap: () {},
// //           //   ),
// //           //   Spacing.width(12),
// //           // ],
// //       [
// //         IconButton(
// //           icon: Icon(
// //             Icons.menu,
// //             color: iconColor ?? AppColors.backGroundColor,
// //           ),
// //           onPressed: () {
// //             // Get.to(SettingsScreen());
// //           },
// //         ),
// //       ],
// //     );
// //   }
// //
// //   @override
// //   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// // }
// //
// // class FCommonAppBar1 extends StatelessWidget {
// //   final Color? textColor;
// //   final Color? iconColor;
// //   final Widget? leading;
// //   final List<Widget>? actions;
// //   final String? title;
// //   final Color? backgroundColor;
// //   final double? fontSize;
// //   final EdgeInsetsGeometry? padding;
// //
// //   const FCommonAppBar1({
// //     super.key,
// //     this.textColor,
// //     this.iconColor,
// //     this.leading,
// //     this.actions,
// //     this.title,
// //     this.backgroundColor,
// //     this.fontSize,
// //     this.padding,
// //   });
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       // color: backgroundColor ?? AppColors.backGroundColor,
// //       // padding: padding ??
// //       //     EdgeInsets.only(
// //       //       top: MediaQuery.of(context).padding.top + 10.h,
// //       //       bottom: 10.h,
// //       //       left: 20.w,
// //       //       // left: 16.w,
// //       //       right: 16.w,
// //       //       // right: 16.w,
// //       //     ),
// //       child: Padding(
// //         padding: EdgeInsets.only(top: 00.0.h),
// //         child: Row(
// //           // mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //           children: [
// //             leading ??
// //                 InkWell(
// //                   child: getSvgImage(
// //                     ImagePath.appLogoPinkMagenta,
// //                     height: 44,
// //                     width: 44,
// //                   ),
// //                   onTap: () {},
// //                 ),
// //             Expanded(
// //               child: Center(
// //                 child: CommonText(
// //                   text: title ?? 'EGE',
// //                   fontSize: fontSize ?? 16,
// //                   fontWeight: AppFontWeights.bold,
// //                   color: textColor ?? AppColors.backGroundColor,
// //                 ),
// //               ),
// //             ),
// //             Row(
// //               mainAxisSize: MainAxisSize.min,
// //               children: actions ??
// //                   [
// //                     Icon(
// //                       Icons.menu,
// //                       color: iconColor ?? AppColors.backGroundColor,
// //                     ),
// //                   ],
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/utils/images.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// import '../screen/notifications/farmer_notifications_screen.dart';
// import '../screen/settings_menu/setting_edit_profile_screen.dart';
//
// // class FCommonAppBar extends StatelessWidget implements PreferredSizeWidget {
// //   final Color? textColor;
// //   final Color? iconColor;
// //   final Widget? leading;
// //   final List<Widget>? actions;
// //   final String? title;
// //   final Color? backgroundColor;
// //   final Color? shadowColor;
// //   final double? fontSize;
// //   final bool isAuth;
// //   final bool isWhiteLogo;
// //   final void Function()? profileOnTap;
// //
// //   const FCommonAppBar({
// //     super.key,
// //     this.textColor,
// //     this.iconColor,
// //     this.leading,
// //     this.actions,
// //     this.title,
// //     this.backgroundColor,
// //     this.shadowColor,
// //     this.fontSize,
// //     this.profileOnTap,
// //     this.isAuth = false,
// //     this.isWhiteLogo = false,
// //   });
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return AppBar(
// //       // backgroundColor: AppColors.pinkMagenta ?? Colors.transparent,
// //       backgroundColor: backgroundColor ?? Colors.transparent,
// //       shadowColor: Colors.transparent,
// //       // shadowColor: shadowColor ?? Colors.transparent,
// //       elevation: 1,
// //       leading: leading ??
// //           IconButton(
// //             padding: EdgeInsets.only(left: 15.w),
// //             icon: getSvgImage(
// //               isWhiteLogo? ImagePath.appLogoWhite :  ImagePath.appLogoPinkMagenta,
// //               // ImagePath.appLogoGreen,
// //               height: 44,
// //               width: 44,
// //             ),
// //             onPressed: () {},
// //           ),
// //       titleSpacing: 2,
// //       title: CommonText(
// //         text: title ?? 'EGE',
// //         fontSize: fontSize ?? 16,
// //         fontWeight: AppFontWeights.bold,
// //         color: textColor ?? AppColors.backGroundColor,
// //       ),
// //       actions: actions ??
// //           (isAuth == true
// //               ? [
// //                   IconButton(
// //                     icon: Icon(
// //                       Icons.menu,
// //                       color: iconColor ?? AppColors.backGroundColor,
// //                     ),
// //                     onPressed: () {
// //                       // Get.to(SettingsScreen());
// //                     },
// //                   ),
// //                 ]
// //               : [
// //                   getSvgImage('mail.svg', color: AppColors.backGroundColor),
// //                   Spacing.width(12),
// //                   InkWell(
// //                     onTap: () {
// //                       Get.to(FNotificationsScreen());
// //                     },
// //                     child: getSvgImage(
// //                       'notification.svg',
// //                       color: AppColors.backGroundColor,
// //                       height: 20,
// //                       width: 20,
// //                     ),
// //                   ),
// //                   Spacing.width(12),
// //                   InkWell(
// //                     child: Stack(
// //                       clipBehavior: Clip.none,
// //                       children: [
// //                         CircleAvatar(
// //                           radius: 17.r,
// //                           backgroundImage:
// //                               NetworkImage('https://i.pravatar.cc/150?img=3'),
// //                         ),
// //                         Positioned(
// //                           bottom: -6,
// //                           right: 0,
// //                           left: 0,
// //                           child: Container(
// //                             padding: EdgeInsets.all(2.r),
// //                             decoration: BoxDecoration(
// //                               color: AppColors.pinkMagenta,
// //                               shape: BoxShape.circle,
// //                             ),
// //                             child: Icon(
// //                               Icons.star,
// //                               size: 11,
// //                               color: Colors.yellow,
// //                             ),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                     onTap: profileOnTap ?? () {
// //
// //                       Get.to(() => SettingEditProfileScreen());
// //                     },
// //                   ),
// //                   Spacing.width(12),
// //                 ]),
// //     );
// //   }
// //
// //   @override
// //   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// // }
//
// // class FCommonAppBar extends StatelessWidget implements PreferredSizeWidget {
// //   final Color? textColor;
// //   final Color? iconColor;
// //   final Widget? leading;
// //   final List<Widget>? actions;
// //   final String? title;
// //   final Color? backgroundColor;
// //   final Color? shadowColor;
// //   final double? fontSize;
// //   final bool isAuth;
// //   final bool isWhiteLogo;
// //   final bool showGradient;
// //   final void Function()? profileOnTap;
// //
// //   const FCommonAppBar({
// //     super.key,
// //     this.textColor,
// //     this.iconColor,
// //     this.leading,
// //     this.actions,
// //     this.title,
// //     this.backgroundColor,
// //     this.shadowColor,
// //     this.fontSize,
// //     this.profileOnTap,
// //     this.isAuth = false,
// //     this.isWhiteLogo = false,
// //     this.showGradient = false,
// //   });
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final appBar = AppBar(
// //       backgroundColor: showGradient ? Colors.transparent : (backgroundColor ?? Colors.transparent),
// //       elevation: 0,
// //       automaticallyImplyLeading: false,
// //       leading: leading ??
// //           IconButton(
// //             padding: EdgeInsets.only(left: 15.w),
// //             icon: getSvgImage(
// //               isWhiteLogo ? ImagePath.appLogoWhite : ImagePath.appLogoPinkMagenta,
// //               height: 44,
// //               width: 44,
// //             ),
// //             onPressed: () {},
// //           ),
// //       titleSpacing: 2,
// //       title: CommonText(
// //         text: title ?? 'EGE',
// //         fontSize: fontSize ?? 16,
// //         fontWeight: AppFontWeights.bold,
// //         color: textColor ?? AppColors.backGroundColor,
// //       ),
// //       actions: actions ??
// //           (isAuth
// //               ? [
// //             IconButton(
// //               icon: Icon(Icons.menu, color: iconColor ?? AppColors.backGroundColor),
// //               onPressed: () {},
// //             ),
// //           ]
// //               : [
// //             getSvgImage('mail.svg', color: AppColors.backGroundColor),
// //             Spacing.width(12),
// //             InkWell(
// //               onTap: () => Get.to(FNotificationsScreen()),
// //               child: getSvgImage(
// //                 'notification.svg',
// //                 color: AppColors.backGroundColor,
// //                 height: 20,
// //                 width: 20,
// //               ),
// //             ),
// //             Spacing.width(12),
// //             InkWell(
// //               onTap: profileOnTap ?? () => Get.to(() => SettingEditProfileScreen()),
// //               child: Stack(
// //                 clipBehavior: Clip.none,
// //                 children: [
// //                   CircleAvatar(
// //                     radius: 17.r,
// //                     backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=3'),
// //                   ),
// //                   Positioned(
// //                     bottom: -6,
// //                     right: 0,
// //                     left: 0,
// //                     child: Container(
// //                       padding: EdgeInsets.all(2.r),
// //                       decoration: BoxDecoration(
// //                         color: AppColors.pinkMagenta,
// //                         shape: BoxShape.circle,
// //                       ),
// //                       child: Icon(Icons.star, size: 11, color: Colors.yellow),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             Spacing.width(12),
// //           ]),
// //     );
// //
// //     return showGradient
// //         ? PreferredSize(
// //       preferredSize: const Size.fromHeight(kToolbarHeight),
// //       child: Container(
// //         decoration: BoxDecoration(
// //           gradient: LinearGradient(
// //             colors: [
// //               Color(0xFFE54296),
// //               Color(0xFFEE85BB),
// //               AppColors.backGroundColor],
// //             begin: Alignment.topCenter,
// //             end: Alignment.bottomCenter,
// //           ),
// //         ),
// //         child: appBar,
// //       ),
// //     )
// //         : appBar;
// //   }
// //
// //   @override
// //   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// // }
// class FCommonAppBar extends StatelessWidget implements PreferredSizeWidget {
//   final Color? textColor;
//   final Color? iconColor;
//   final Widget? leading;
//   final List<Widget>? actions;
//   final String? title;
//   final Color? backgroundColor;
//   final Color? shadowColor;
//   final double? fontSize;
//   final bool isAuth;
//   final bool isWhiteLogo;
//   final bool showGradient;
//   final void Function()? profileOnTap;
//
//    FCommonAppBar({
//     super.key,
//     this.textColor,
//     this.iconColor,
//     this.leading,
//     this.actions,
//     this.title,
//     this.backgroundColor,
//     this.shadowColor,
//     this.fontSize,
//     this.profileOnTap,
//     this.isAuth = false,
//     this.isWhiteLogo = false,
//     this.showGradient = false,
//   });
//
//   final ProfileController profileController = ProfileController();
//
//   @override
//   Widget build(BuildContext context) {
//     final appBar = AppBar(
//       backgroundColor: showGradient ? Colors.transparent : (backgroundColor ?? Colors.transparent),
//       elevation: 0,
//       automaticallyImplyLeading: false,
//       leading: leading ??
//           InkWell(
//             onTap: () {},
//             borderRadius: BorderRadius.circular(8.r),
//             child: Padding(
//               padding: EdgeInsets.only(left: 0.w),
//               child: getSvgImage(
//                 isWhiteLogo ? ImagePath.egeLogoNew : ImagePath.egeLogoNew,
//                 // isWhiteLogo ? ImagePath.appLogoWhite : ImagePath.egeLogoNew,
//                 height: isWhiteLogo ? 60 : 55,
//                 width: isWhiteLogo ? 60 : 55,
//               ),
//             ),
//           ),
//       titleSpacing: 2,
//       title: CommonText(
//         text: title ?? '',
//         fontSize: fontSize ?? 16,
//         fontWeight: AppFontWeights.bold,
//         color: textColor ?? AppColors.backGroundColor,
//       ),
//       actions: actions ??
//           (isAuth
//               ? [
//             // IconButton(
//             //   icon: Icon(Icons.menu, color:showGradient ? AppColors.buttonColor :( iconColor ?? AppColors.backGroundColor)),
//             //   onPressed: () {},
//             // ),
//           ]
//               : [
//             getSvgImage('mail.svg', color:showGradient ? AppColors.buttonColor : AppColors.backGroundColor),
//             Spacing.width(12),
//             InkWell(
//               onTap: () => Get.to(FNotificationsScreen()),
//               child: getSvgImage(
//                 'notification.svg',
//                 color: showGradient ? AppColors.buttonColor : AppColors.backGroundColor,
//                 height: 20,
//                 width: 20,
//               ),
//             ),
//             Spacing.width(12),
//             InkWell(
//               onTap: profileOnTap ?? () => Get.to(() => SettingEditProfileScreen()),
//               child: Stack(
//                 clipBehavior: Clip.none,
//                 children: [
//                   Obx(() {
//                     // Decide the image provider (File, Network, or null)
//                     ImageProvider? imageProvider;
//
//                     if (profileController.profileImageFile.value != null) {
//                       imageProvider = FileImage(profileController.profileImageFile.value!);
//                     } else if (profileController.profileData.value?.profileImage != null &&
//                         profileController.profileData.value!.profileImage!.isNotEmpty) {
//                       imageProvider = NetworkImage(profileController.profileData.value!.profileImage!);
//                     }
//                     return CircleAvatar(
//                       radius: 17.r,
//                       backgroundColor: AppColors.gray,
//                       backgroundImage: imageProvider,
//                       child: imageProvider == null
//                           ? Icon(Icons.person, size: 18, color: AppColors.pinkMagenta) : null,
//                     );
//                   }),
//                   Positioned(
//                     bottom: -6,
//                     right: 0,
//                     left: 0,
//                     child: Container(
//                       padding: EdgeInsets.all(2.r),
//                       decoration: BoxDecoration(
//                         color: AppColors.pinkMagenta,
//                         shape: BoxShape.circle,
//                       ),
//                       child: Icon(Icons.star, size: 11, color: Colors.yellow),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             // InkWell(
//             //   onTap: profileOnTap ?? () => Get.to(() => SettingEditProfileScreen()),
//             //   child: Stack(
//             //     clipBehavior: Clip.none,
//             //     children: [
//             //       CircleAvatar(
//             //         radius: 17.r,
//             //         backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=3'),
//             //       ),
//             //       Positioned(
//             //         bottom: -6,
//             //         right: 0,
//             //         left: 0,
//             //         child: Container(
//             //           padding: EdgeInsets.all(2.r),
//             //           decoration: BoxDecoration(
//             //             color: AppColors.pinkMagenta,
//             //             shape: BoxShape.circle,
//             //           ),
//             //           child: Icon(Icons.star, size: 11, color: Colors.yellow),
//             //         ),
//             //       ),
//             //     ],
//             //   ),
//             // ),
//             Spacing.width(12),
//           ]),
//     );
//
//     return showGradient
//         ? PreferredSize(
//       preferredSize: const Size.fromHeight(kToolbarHeight),
//       child: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [
//               Color(0xFFE54296),
//               Color(0xFFEE85BB),
//               AppColors.backGroundColor],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: appBar,
//       ),
//     )
//         : appBar;
//   }
import 'dart:async';

import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/controller/notification/farmer_notification_controller.dart';
import 'package:ege_main_app/farmer/controller/setting/setting_controller.dart';
import 'package:ege_main_app/farmer/screen/setting_general/farmer_setting_general_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../screen/notifications/farmer_notifications_screen.dart';
import '../screen/settings_menu/setting_edit_profile_screen.dart';

class FCommonAppBar extends StatefulWidget implements PreferredSizeWidget {
  final Color? textColor;
  final Color? iconColor;
  final Widget? leading;
  final List<Widget>? actions;
  final String? title;
  final Color? backgroundColor;
  final Color? shadowColor;
  final double? fontSize;
  final bool isAuth;
  final bool isAuthSection;
  final bool isWhiteLogo;
  final bool showGradient;
  final void Function()? profileOnTap;

  const FCommonAppBar({
    super.key,
    this.textColor,
    this.iconColor,
    this.leading,
    this.actions,
    this.title,
    this.backgroundColor,
    this.shadowColor,
    this.fontSize,
    this.profileOnTap,
    this.isAuth = false,
    this.isAuthSection = false,
    this.isWhiteLogo = false,
    this.showGradient = false,
  });

  @override
  State<FCommonAppBar> createState() => _FCommonAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _FCommonAppBarState extends State<FCommonAppBar> {
  final ProfileController profileController = ProfileController();
  final FSettingController fSettingController = Get.put(FSettingController());
  final NotificationController notificationController = Get.put(NotificationController());
  
  Timer? _notificationTimer;

  @override
  void initState() {
    super.initState();

    if(!widget.isAuthSection){
      profileController.getProfileData();
      notificationController.getNotifications();
      _startPeriodicRefresh();
    }
  }

  void _startPeriodicRefresh() {
    _notificationTimer = Timer.periodic(Duration(seconds: 20), (timer) {
      notificationController.getNotifications();
    });
  }

  @override
  void dispose() {
    _notificationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appBar = AppBar(
      backgroundColor: widget.showGradient
          ? Colors.transparent
          : (widget.backgroundColor ?? Colors.transparent),
      elevation: 0,
      automaticallyImplyLeading: false,
      leading: widget.leading ??
          InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(8.r),
            child: Padding(
              padding: EdgeInsets.only(left: 0.w),
              child: getSvgImage(
                widget.isWhiteLogo ? ImagePath.egeLogoNewSvg : ImagePath.egeLogoNewSvg,
                height: widget.isWhiteLogo ? 60.h : 55.h,
                width: widget.isWhiteLogo ? 60.w : 55.w,
              ),
            ),
          ),
      titleSpacing: 2,
      title: CommonText(
        text: widget.title ?? '',
        fontSize: widget.fontSize ?? 16,
        fontWeight: AppFontWeights.bold,
        color: widget.textColor ?? AppColors.backGroundColor,
      ),
      actions: widget.actions ??
          (widget.isAuth
              ? []
              : [
            // getSvgImage('mail.svg',
            //     color: widget.showGradient
            //         ? AppColors.buttonColor
            //         : AppColors.backGroundColor),
            // Spacing.width(12),
            InkWell(
              onTap: () => Get.to(FarmerNotificationsScreen()),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  getSvgImage(
                    'notification.svg',
                    color: widget.showGradient ? AppColors.buttonColor : AppColors.backGroundColor, height: 24.h, width: 24.w,
                  ),
                  Obx(() {
                    return  (notificationController.unreadCount.value > 0) ?
                      Positioned(
                        top: -0.h,
                        right: 0.h,
                        child: StreamBuilder(
                          stream: notificationController.notifications.stream,
                          builder: (context, snapshot) {
                            final count = notificationController.unreadCount.value;
                            return Container(
                              padding: EdgeInsets.all(4.r),
                              constraints: BoxConstraints(minWidth: 12.w, minHeight: 12.h),
                              decoration: BoxDecoration(color: AppColors.primaryPink, shape: BoxShape.circle, border: Border.all(color: AppColors.backGroundColor, width: 1.3.w)),
                              alignment: Alignment.center,
                            );
                          },
                        ),
                      ) : SizedBox.shrink();
                  },)
                ],
              ),
            ),
            Spacing.width(12),
            InkWell(
              onTap: widget.profileOnTap ?? () => _showMenuDialog(context),
              // onTap: widget.profileOnTap ?? () => Get.to(() => SettingEditProfileScreen()),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Obx(() {
                  //   String? profileImageUrl = profileController.profileData.value?.profileImage;
                  //
                  //   if (profileController.profileImageFile.value != null) {
                  //     return CircleAvatar(
                  //       radius: 17.r,
                  //       backgroundColor: AppColors.gray,
                  //       backgroundImage: FileImage(profileController.profileImageFile.value!),
                  //     );
                  //   } else if (profileImageUrl != null &&
                  //       profileImageUrl.isNotEmpty) {
                  //     return CircleAvatar(
                  //       radius: 17.r,
                  //       backgroundColor: AppColors.gray,
                  //       backgroundImage: NetworkImage(profileImageUrl),
                  //     );
                  //   } else {
                  //     return CircleAvatar(
                  //       radius: 17.r,
                  //       backgroundColor: AppColors.gray,
                  //       child: Icon(
                  //         Icons.person,
                  //         size: 18,
                  //         color: AppColors.pinkMagenta,
                  //       ),
                  //     );
                  //   }
                  // }),
                  Obx(() {
                    String? profileImageUrl = profileController.profileData.value?.profileImage;

                    String initials = '';
                    final firstName = profileController.fFirstNameController.text.trim();
                    final lastName = profileController.fLastNameController.text.trim();
                    final email = profileController.fEmailController.text.trim();

                    if (firstName.isNotEmpty) initials += firstName[0].toUpperCase();
                    if (lastName.isNotEmpty) initials += lastName[0].toUpperCase();
                    if (initials.isEmpty && email.isNotEmpty) {
                      initials = email[0].toUpperCase();
                    }

                    if (profileController.profileImageFile.value != null) {
                      return CircleAvatar(
                        radius: 17.r,
                        backgroundColor: AppColors.gray,
                        backgroundImage: FileImage(profileController.profileImageFile.value!),
                      );
                    } else if (profileImageUrl != null && profileImageUrl.isNotEmpty) {
                      return CircleAvatar(
                        radius: 17.r,
                        backgroundColor: AppColors.gray,
                        backgroundImage: NetworkImage(profileImageUrl),
                      );
                    } else {
                      return CircleAvatar(
                        radius: 17.r,
                        backgroundColor: AppColors.gray,
                        child: Text(
                          initials,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.pinkMagenta,
                          ),
                        ),
                      );
                    }
                  }),
                  Positioned(
                    bottom: -6,
                    right: 0,
                    left: 0,
                    child: Container(
                      padding: EdgeInsets.all(2.r),
                      decoration: BoxDecoration(
                        color: AppColors.pinkMagenta,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.star,
                          size: 11, color: Colors.yellow),
                    ),
                  ),
                ],
              ),
            ),
            Spacing.width(12),
          ]),
    );

    return widget.showGradient
        ? PreferredSize(
      preferredSize: const Size.fromHeight(kToolbarHeight),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(0xFFE54296),
              const Color(0xFFEE85BB),
              AppColors.backGroundColor
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: appBar,
      ),
    )
        : appBar;
  }

  RxBool rxValue = false.obs;
  void _showMenuDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          alignment: Alignment.topRight,
          insetPadding: EdgeInsets.only(left: 80.w, right: 20.w, top: 50.h),
          backgroundColor: Colors.transparent,
          child: Container(
            // width: MediaQuery.of(context).size.width * 0.8,
            decoration: BoxDecoration(
              color: AppColors.backGroundColor,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.back();
                    Get.to(() => SettingEditProfileScreen());
                  },
                  child: Container(
                    padding: EdgeInsets.all(14.r),
                    decoration: BoxDecoration(
                      color: AppColors.backGroundColor,//Color(0xffF9FAFB),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12.r),
                        topRight: Radius.circular(12.r),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.account_circle_outlined,
                          color: AppColors.buttonColor,
                        ),
                        Spacing.width(10),
                        CommonText(
                          text: 'My Profile',
                          fontSize: AppDimensions.fontMedium,
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding:EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    children: [
                      _buildDialogItem(
                        icon: Icons.store_outlined,
                        title: 'Manage Store',
                        onTap: () {
                          Get.back();
                          Get.to(() => FarmerSettingGeneralScreen());
                          // Navigator.pop(context);
                        },
                      ),
                      // _buildDialogItem(
                      //   icon: Icons.dark_mode_outlined,
                      //   title: 'Dark Mode',
                      //   onTap: () {
                      //     // Handle dark mode toggle
                      //   },
                      //   trailing: Obx(() => FlutterSwitch(
                      //         value: rxValue.value,
                      //         onToggle: (val) => rxValue.value = val,
                      //         activeColor: AppColors.darkOrange,
                      //         inactiveColor: AppColors.lightGray,
                      //         toggleColor: AppColors.backGroundColor,
                      //         width: 44.0.w,
                      //         height: 24.0.h,
                      //         toggleSize: 24.0,
                      //         borderRadius: 30.0,
                      //         padding: 2.0,
                      //         showOnOff: false,
                      //       )),
                      // ),
                      _buildDialogItem(
                        icon: Icons.logout,
                        title: 'Log Out',
                        onTap: () {
                          Navigator.pop(context);
                          fSettingController.logoutUser();
                          // _showLogoutConfirmation(context);
                        },
                        titleColor: Colors.red,
                      ),
                      const Divider(height: 20),
                      _buildDialogItem(
                        icon: Icons.privacy_tip_outlined,
                        title: 'Privacy Policy',
                        onTap: () {
                          launchURL(ApiConstant.privacyUrl);
                        },
                      ),
                      _buildDialogItem(
                        icon: Icons.info_outline,
                        title: 'About',
                        onTap: () {
                          launchURL(ApiConstant.aboutUrl);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

Widget _buildDialogItem({
  required IconData icon,
  required String title,
  required VoidCallback onTap,
  Color? titleColor,
  Widget? trailing,
}) {
  return InkWell(
    onTap: onTap,
    child: Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: titleColor ?? AppColors.slateGray,
          ),
          Spacing.width(12),
          Expanded(
            child: CommonText(
              text: title,
              fontSize: AppDimensions.fontMedium,
              color: titleColor ?? AppColors.slateGray,
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    ),
  );
}