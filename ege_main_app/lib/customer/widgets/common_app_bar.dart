// import 'package:ege_main_app/customer/mobile/screens/cart%20_checklist/customer_mobile_cart_checklist_screen.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:flutter/material.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
//
// import '../controller/cart/cart_controller.dart';
//
// class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
//
//   final CartController cartController = Get.put(CartController());
//
//   final String? title;
//   final int? cartCount;
//   final int? notificationCount;
//   final Widget? leading;
//   final List<Widget>? actions;
//   final void Function()? cartOnTap;
//   final Color? backgroundColor;
//
//   /// add new N.
//   final bool forceMaterialTransparency;
//   final Color? iconColor;
//   final Color? textColor;
//
//    CommonAppBar({
//     super.key,
//     this.title,
//     this.cartCount = 0,
//     this.notificationCount = 0,
//     this.leading,
//     this.actions,
//
//     /// add new N.
//     this.forceMaterialTransparency = false,
//     this.iconColor,
//     this.textColor,
//     this.cartOnTap,
//     this.backgroundColor,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       /// add new N.
//       forceMaterialTransparency: forceMaterialTransparency,
//       backgroundColor: backgroundColor ?? AppColors.backGroundColor,
//       foregroundColor: backgroundColor ?? AppColors.backGroundColor,
//       surfaceTintColor: backgroundColor ?? AppColors.backGroundColor,
//       elevation: 0,
//       leading: leading,
//       // leadingWidth: 60.w,
//       centerTitle: true,
//       title: CommonText(
//         text: title ?? '',
//         fontSize: AppDimensions.fontXMedium,
//
//         /// add new N.
//         color: textColor ?? AppColors.buttonColor,
//         fontWeight: AppFontWeights.bold,
//       ),
//       actions: actions ??
//           [
//             /// add new N.
//             // InkWell(
//             //   onTap: cartOnTap ??
//             //       () {
//             //         Get.to(() => CartChecklistScreen());
//             //       },
//             //   child: getSvgImage('bag_image.svg', color: iconColor ?? AppColors.buttonColor),
//             // ),
//             InkWell(
//               onTap: cartOnTap ?? () {
//                 Get.to(() => CartChecklistScreen());
//               },
//               child: Stack(
//                 clipBehavior: Clip.none,
//                 children: [
//                   getSvgImage(
//                     'bag_image.svg',
//                     color: iconColor ?? AppColors.buttonColor,
//                   ),
//                   Positioned(
//                     top: -4,
//                     right: -4,
//                     child: Obx(() {
//                       final count = cartController.getCartList.length;
//                       if (count == 0) return SizedBox.shrink();
//
//                       return Container(
//                         padding: EdgeInsets.all(4.r),
//                         constraints: BoxConstraints(
//                           minWidth: 15.w,
//                           minHeight: 15.h,
//                         ),
//                         decoration: BoxDecoration(
//                           color: AppColors.alertRed,
//                           shape: BoxShape.circle,
//                         ),
//                         alignment: Alignment.center,
//                         child: Text(
//                           '$count',
//                           style: TextStyle(
//                             color: AppColors.backGroundColor,
//                             fontSize:AppDimensions.fontSmall,
//                             fontWeight: AppFontWeights.bold,
//                           ),
//                         ),
//                       );
//                     }),
//                   ),
//                 ],
//               ),
//             ),
//             Spacing.width(12),
//             getSvgImage('notification.svg', color: iconColor ?? AppColors.buttonColor),
//             Spacing.width(16),
//           ],
//     );
//   }
//
//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }
import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/cart%20_checklist/customer_mobile_cart_checklist_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/notification/notification_screen.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/controller/notification/farmer_notification_controller.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final CartController cartController = Get.put(CartController());
  final NotificationController notificationController = Get.put(NotificationController());

  final String? title;
  final int? cartCount;
  final int? notificationCount;
  final Widget? leading;
  final List<Widget>? actions;
  final void Function()? cartOnTap;
  final Color? backgroundColor;
  final bool forceMaterialTransparency;
  final Color? iconColor;
  final Color? textColor;
  final bool showGradient;

  CommonAppBar({
    super.key,
    this.title,
    this.cartCount = 0,
    this.notificationCount = 0,
    this.leading,
    this.actions,
    this.forceMaterialTransparency = false,
    this.iconColor,
    this.textColor,
    this.cartOnTap,
    this.backgroundColor,
    this.showGradient = false,
  });

  @override
  Widget build(BuildContext context) {
    final appBar = AppBar(
      forceMaterialTransparency: forceMaterialTransparency,
      backgroundColor: showGradient ? Colors.transparent : (backgroundColor ?? AppColors.backGroundColor),
      foregroundColor: backgroundColor ?? AppColors.backGroundColor,
      surfaceTintColor: backgroundColor ?? AppColors.backGroundColor,
      elevation: 0,
      leading: leading,
      centerTitle: true,
      title: CommonText(
        text: title ?? '',
        fontSize: AppDimensions.fontXMedium,
        color: textColor ?? AppColors.buttonColor,
        fontWeight: AppFontWeights.bold,
      ),
      actions: actions ??
          [
            InkWell(
              onTap: cartOnTap ??
                  () {
                    Get.to(() => CartChecklistScreen());
                  },
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  getSvgImage(ImagePath.bagImageSvg, color: iconColor ?? AppColors.buttonColor),
                  Positioned(
                    top: -6,
                    right: -6,
                    child: Obx(() {
                      final count = cartController.getCartList.length;
                      if (count == 0) return SizedBox.shrink();
                      return Container(
                        padding: EdgeInsets.all(4.r),
                        constraints: BoxConstraints(minWidth: 15.w, minHeight: 15.h),
                        decoration: BoxDecoration(color: AppColors.alertRed, shape: BoxShape.circle, border: Border.all(color: AppColors.backGroundColor, width: 1.2.w)),
                        alignment: Alignment.center,
                        child: Text(
                          '$count',
                          style: TextStyle(
                            color: AppColors.backGroundColor,
                            fontSize: AppDimensions.fontSmall - 4.sp,
                            fontWeight: AppFontWeights.bold,
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
            Spacing.width(12),
            InkWell(
                onTap: () {
                  Get.to(() => NotificationScreen());
                },
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    getSvgImage(ImagePath.notificationSvg, color: iconColor ?? AppColors.buttonColor),
                    Positioned(
                      top: -6,
                      right: -4,
                      child: Obx(() {
                        final count = notificationController.unreadCount.value;
                        if (count == 0) return SizedBox.shrink();
                        return Container(
                          padding: EdgeInsets.all(4.r),
                          constraints: BoxConstraints(minWidth: 15.w, minHeight: 15.h),
                          decoration: BoxDecoration(color: AppColors.alertRed, shape: BoxShape.circle, border: Border.all(color: AppColors.backGroundColor, width: 1.2.w)),
                          alignment: Alignment.center,
                          child: Text(
                            '$count',
                            style: TextStyle(
                              color: AppColors.backGroundColor,
                              fontSize: AppDimensions.fontSmall - 4.sp,
                              fontWeight: AppFontWeights.bold,
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                )),
            Spacing.width(16),
          ],
    );

    return showGradient
        ? PreferredSize(
            preferredSize: Size.fromHeight(kToolbarHeight),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFE54296),
                    Color(0xFFEE85BB),
                    AppColors.backGroundColor,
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

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
