import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/settings/settings_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/cart%20_checklist/customer_mobile_cart_checklist_screen.dart';
import 'package:ege_main_app/customer/widgets/common_pagination_widget.dart';
import 'package:ege_main_app/farmer/controller/notification/farmer_notification_controller.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../utils/storage.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> with SingleTickerProviderStateMixin {
  final SettingsController controller = Get.put(SettingsController());
  final CartController cartController = Get.put(CartController());
  final NotificationController notificationController = Get.put(NotificationController());

  @override
  void initState() {
    super.initState();
    final storedToken = GetStorageData().getStorage(GetStorageData.authToken);
    if(storedToken != null){
      initData();
    }

  }

  initData() {
    cartController.getCartData();
    notificationController.getNotifications();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        title: AppTexts.notification,
        leading: InkWell(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        actions: [
          InkWell(
            onTap: () {
              Get.to(() => CartChecklistScreen());
            },
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                getSvgImage(ImagePath.bagImageSvg, color: AppColors.buttonColor, height: 22.h),
                Positioned(
                  top: -12.h,
                  right: -6.h,
                  child: Obx(() {
                    final count = cartController.getCartList.length;
                    if (count == 0) return SizedBox.shrink();
                    return Container(
                      padding: EdgeInsets.all(4.r),
                      constraints: BoxConstraints(minWidth: 15.w, minHeight: 15.h),
                      decoration: BoxDecoration(color: AppColors.alertRed, shape: BoxShape.circle, border: Border.all(color: AppColors.backGroundColor, width: 1.3.w)),
                      alignment: Alignment.center,
                      child: Text(
                        '$count',
                        style: TextStyle(
                          color: AppColors.backGroundColor,
                          fontSize: AppDimensions.fontSmall - 2.sp,
                          fontWeight: AppFontWeights.bold,
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          Spacing.width(24),
        ],
      ),
      body: Obx(() {
        if (notificationController.isLoading.value) {
          return Center(child: CommonLoader());
        }

        return notificationController.notifications.isEmpty
            ? NoDataFound(message: AppTexts.noNotificationsYet)
            : Column(
                children: [
                  Spacing.height(10),
                  Expanded(
                    child: SingleChildScrollView(
                      physics: AlwaysScrollableScrollPhysics(),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ListView.builder(
                              itemCount: notificationController.notifications.length,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                final notification = notificationController.notifications[index];
                                return Padding(
                                  padding: EdgeInsets.only(bottom: 14.0.h),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        height: 45.h,
                                        width: 45.w,
                                        decoration: BoxDecoration(
                                          color: notification.isRead ? AppColors.lightXXGray : AppColors.buttonColor.withOpacity(0.1),
                                          shape: BoxShape.circle,
                                          image: DecorationImage(image: NetworkImage(notification.user.profileImage), fit: BoxFit.cover),
                                        ),
                                      ),
                                      Spacing.width(14),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            CommonText(
                                              text: notification.message,
                                              color: AppColors.buttonColor,
                                              fontSize: AppDimensions.fontMedium,
                                              fontWeight: AppFontWeights.semiBold,
                                              // overflow: TextOverflow.ellipsis,
                                              // maxLines: 2,
                                            ),
                                            Spacing.height(4),
                                            CommonText(
                                              text: formatTimestamp(notification.timestamp),
                                              color: AppColors.blueLightGray,
                                              fontSize: AppDimensions.fontSmall,
                                              fontWeight: AppFontWeights.extraBold
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                            Spacing.height(32),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Obx(() {
                     return CommonPaginationWidget(
                        currentPage: notificationController.currentPage.value,
                        totalPages: notificationController.totalPages.value,
                        totalCount: notificationController.totalCount.value,
                        hasPrevPage: notificationController.hasPrevPage.value,
                        hasNextPage: notificationController.hasNextPage.value,
                        itemCountLabel: AppTexts.notificationsCap,
                        onPreviousPage: notificationController.hasPrevPage.value ? () => notificationController.getNotifications(page: notificationController.currentPage.value - 1) : null,
                        onNextPage: notificationController.hasNextPage.value ? () => notificationController.getNotifications(page: notificationController.currentPage.value + 1) : null,
                      );
          }),
                ],
              );
      }),
    );
  }
}
