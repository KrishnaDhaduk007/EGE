import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/controller/notification/farmer_notification_controller.dart';
import 'package:ege_main_app/farmer/models/notification/f_notification_model.dart';
import 'package:ege_main_app/farmer/screen/home/farmer_home_screen.dart';
import 'package:ege_main_app/farmer/screen/settings_menu/settings_menu_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:timeago/timeago.dart' as timeago;

class FarmerNotificationsScreen extends StatefulWidget {
  const FarmerNotificationsScreen({super.key});

  @override
  FarmerNotificationsScreenState createState() => FarmerNotificationsScreenState();
}

class FarmerNotificationsScreenState extends State<FarmerNotificationsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final NotificationController _notificationController = Get.put(NotificationController());

  @override
  void initState() {
    super.initState();
    _notificationController.getNotifications();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: _appBar(),
      body: _notificationsListView(),
      // TabBarView(
      //   controller: _tabController,
      //   children: [
      //     _notificationsListView(),
      //     _notificationsListView(filterType: "transaction"),
      //     _notificationsListView(filterType: "update"),
      //   ],
      // ),
    );
  }

  AppBar _appBar() {
    return AppBar(
      backgroundColor: AppColors.backGroundColor,
      elevation: 0,
      leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: AppColors.blackColor, size: 20.sp),
          onPressed: () {
            Get.back();
          }),
      title: Text(AppTexts.notifications, style: TextStyle(color: AppColors.buttonColor, fontSize: AppDimensions.fontXMedium + 2, fontWeight: AppFontWeights.bold)),
      actions: [
        IconButton(
            icon: Icon(Icons.settings_outlined, color: AppColors.blackColor, size: 24.sp),
            onPressed: () {
              Get.to(() => FarmerSettingsMenuScreen());
            }),
        Spacing.width(10),
      ],
      // bottom: PreferredSize(
      //   preferredSize: Size.fromHeight(48),
      //   child: Container(
      //     color: AppColors.backGroundColor,
      //     child: Obx(() {
      //       final notifications = _notificationController.notifications;
      //       final allCount = notifications.length;
      //       final transactionCount = notifications.where((n) => n.type == "transaction").length;
      //       final updatedCount = notifications.where((n) => n.type == "update").length;
      //
      //       return TabBar(
      //         controller: _tabController,
      //         indicatorColor: AppColors.pinkMagenta,
      //         indicatorWeight: 3,
      //         labelColor: AppColors.pinkMagenta,
      //         unselectedLabelColor: Colors.grey,
      //         labelStyle: const TextStyle(fontWeight: FontWeight.w600),
      //         isScrollable: true,
      //         tabAlignment: TabAlignment.start,
      //         tabs: [
      //           _notificationHeaderBar("All", allCount),
      //           _notificationHeaderBar("Transactions", transactionCount),
      //           _notificationHeaderBar("Updated", updatedCount),
      //         ],
      //       );
      //     }),
      //   ),
      // ),
    );
  }

  Widget _notificationHeaderBar(String title, int count) {
    return Tab(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CommonText(
            text: title,
            fontSize: AppDimensions.fontMedium,
            color: AppColors.pinkMagenta,
            fontWeight: AppFontWeights.semiBold,
          ),
          if (count > 0) ...[
            Spacing.width(8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.softPinkBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              child: CommonText(
                text: count.toString(),
                color: AppColors.pinkMagenta,
                fontSize: 10,
                fontWeight: AppFontWeights.semiBold,
              ),
            )
          ],
        ],
      ),
    );
  }

  Widget _notificationsListView({String? filterType}) {
    return Obx(() {
      print("${_notificationController.isLoading.value}");
      // if (_notificationController.isLoading.value) {
      //   return const Center(child: CommonLoader());
      // }

      final notifications = filterType == null ? _notificationController.notifications : _notificationController.notifications.where((n) => n.type == filterType).toList();

      if (notifications.isEmpty) {
        return Center(
            child: CommonText(
          text: "No notifications",
          fontSize: AppDimensions.fontMedium,
          color: AppColors.slateGray,
          fontWeight: AppFontWeights.medium,
        ));
      }

      return ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (_, index) => index == 0 && notifications.length > 1 ? _buildStockAlert() : const SizedBox.shrink(),
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return _orderNotificationCard(
            notification: notification,
            name: "${notification.user.firstName} ${notification.user.lastName}",
            items: notification.message,
            amount: "00",
            time: timeago.format(DateTime.parse(notification.timestamp)),
            avatarColor: AppColors.pinkMagenta,
            avatarImage: notification.user.profileImage,
          );
        },
      );
    });
  }

  Widget _orderNotificationCard({
    required NotificationModel notification,
    required String name,
    required String items,
    required String amount,
    required String time,
    required Color avatarColor,
    required String avatarImage,
  }) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        border: Border(bottom: BorderSide(color: AppColors.borderColor, width: 1.0.w)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(children: [
            _avatarView(
              avatarImage: avatarImage,
              firstName: name.split(" ").first,
              lastName: name.split(" ").length > 1 ? name.split(" ").last : "",
              backgroundColor: avatarColor,
            ),
            Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                    width: 20.w,
                    height: 20.h,
                    decoration: BoxDecoration(
                      color: AppColors.pinkMagenta,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.backGroundColor, width: 2.w),
                    ),
                    child: Icon(
                      Icons.shopping_cart,
                      size: 10.sp,
                      color: AppColors.backGroundColor,
                    ))),
          ]),
          Spacing.width(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontFamily: 'GeneralSans',
                      fontSize: AppDimensions.fontXMedium - 2.sp,
                      color: AppColors.buttonColor,
                    ),
                    children: [
                      TextSpan(
                          text: "$name ",
                          style: TextStyle(
                            fontWeight: AppFontWeights.bold,
                            color: AppColors.buttonColor,
                          )),
                      TextSpan(
                        text: items,
                        style: TextStyle(
                          fontWeight: AppFontWeights.medium,
                          color: AppColors.slateGray,
                        ),
                      ),
                      // TextSpan(
                      //   text: ' totalling ',
                      //   style: TextStyle(
                      //     fontWeight: AppFontWeights.bold,
                      //     color: AppColors.buttonColor,
                      //   ),
                      // ),
                      // TextSpan(
                      //   text: "₹$amount",
                      //   style: TextStyle(
                      //     fontWeight: AppFontWeights.extraBold,
                      //     color: AppColors.mediumOrange,
                      //   ),
                      // ),
                    ],
                  ),
                ),
                Spacing.height(6),
                CommonText(
                  text: time,
                  color: AppColors.slateGray,
                  fontSize: AppDimensions.fontSmall,
                ),
                Spacing.height(12),
                Row(
                  children: [
                   if (notification.metadata?.status != "rejected") ...[
                    Expanded(
                      flex: 1,
                      child: SizedBox(
                        height: 32.h,
                        child: OutlinedButton(
                          onPressed: (_notificationController.rejectingRestockId.value == notification.metadata?.restockRequestId)
                              ? null
                              : () {
                            if (notification.metadata?.restockRequestId != null) {
                              _notificationController.rejectRestockRequest(notification.metadata!.restockRequestId!, farmerMessage: "Restock request rejected");
                            } else {
                              Constant().showCommonSnackBar(message: "Restock ID not found", isError: true);
                            }
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            side: BorderSide(color: AppColors.pinkMagenta, width: 1.w),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 8.w),
                          ),
                          child: (_notificationController.rejectingRestockId.value == notification.metadata?.restockRequestId)
                              ? SizedBox(width: 14.w, height: 14.w, child: CommonLoader(color: AppColors.buttonColor))
                              : CommonText(text: "Cancel", fontSize: AppDimensions.fontSmall, fontWeight: AppFontWeights.medium, color: AppColors.pinkMagenta),
                        ),
                      ),
                    ),
                   ],
                    Spacing.width(8),
                    Expanded(
                      flex: 1,
                      child: Obx(() => SizedBox(
                            height: 32.h,
                            child: ElevatedButton(
                              onPressed: (notification.metadata?.status != "pending" || _notificationController.approvingRestockId.value == notification.metadata?.restockRequestId)
                                  ? null
                                  : () {
                                      if (notification.metadata?.restockRequestId != null) {
                                        _notificationController.approveRestockRequest(notification.metadata!.restockRequestId!, farmerMessage: "Restock accepted, will deliver soon.");
                                      } else {
                                        Constant().showCommonSnackBar(message: "Restock ID not found", isError: true);
                                      }
                                    },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: notification.metadata?.status != "pending" ? AppColors.blueGrey : AppColors.pinkMagenta,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                padding: EdgeInsets.symmetric(horizontal: 8.w),
                              ),
                              child: (_notificationController.approvingRestockId.value == notification.metadata?.restockRequestId)
                                  ? SizedBox(width: 14.w, height: 14.w, child: CommonLoader(color: AppColors.backGroundColor))
                                  : CommonText(
                                      text: notification.metadata?.status == "rejected"
                                          ? "Rejected"
                                          : notification.metadata?.status != "pending"
                                              ? "Accepted"
                                              : "Accept",
                                      fontSize: AppDimensions.fontSmall,
                                      fontWeight: AppFontWeights.medium,
                                      color: notification.metadata?.status != "pending" ? AppColors.buttonColor : AppColors.backGroundColor),
                            ),
                          )),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _avatarView({
    required String avatarImage,
    required String firstName,
    required String lastName,
    required Color backgroundColor,
  }) {
    final initials = "${firstName.isNotEmpty ? firstName[0].toUpperCase() : ''}${lastName.isNotEmpty ? lastName[0].toUpperCase() : ''}";

    return CircleAvatar(
      radius: 25.r,
      backgroundColor: backgroundColor,
      child: ClipOval(
          child: Image.network(avatarImage,
              fit: BoxFit.cover,
              width: 50.w,
              height: 50.h,
              loadingBuilder: (_, child, loadingProgress) => loadingProgress == null
                  ? child
                  : Center(
                      child: CircularProgressIndicator(strokeWidth: 2.w, color: AppColors.backGroundColor),
                    ),
              errorBuilder: (_, __, ___) => Center(
                      child: CommonText(
                    text: initials,
                    fontSize: AppDimensions.fontLarge,
                    color: AppColors.backGroundColor,
                    fontWeight: AppFontWeights.bold,
                  )))),
    );
  }

  String _getMonthName(int month) {
    const months = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
    return months[month - 1];
  }

  Widget _buildStockAlert() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        border: Border(
          bottom: BorderSide(color: AppColors.borderColor, width: 1.0),
        ),
      ),
      child: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 25.r,
                backgroundColor: AppColors.pinkMagenta,
                child: getSvgImage(ImagePath.bagHappySvg, height: 25.h, width: 25.w),
                // child: Icon(Icons.restaurant, color: AppColors.backGroundColor, size: 20),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  radius: 10,
                  backgroundColor: AppColors.darkOrange,
                  child: Icon(Icons.warning, size: 12, color: AppColors.backGroundColor),
                ),
              ),
            ],
          ),
          Spacing.width(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(
                  text: AppTexts.theStockOfSomeVegetablesHasRunLowCheck,
                  fontSize: AppDimensions.fontMedium,
                  color: AppColors.buttonColor,
                  fontWeight: AppFontWeights.medium,
                ),
                Spacing.height(12),
                CommonButton(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                  text: AppTexts.exploreProducts,
                  backgroundColor: Colors.transparent,
                  textColor: AppColors.pinkMagenta,
                  fontSize: 12,
                  height: 45,
                  borderColor: AppColors.pinkMagenta,
                  onPressed: () {
                    Get.to(() => const FarmerHomeScreen());
                  },
                ),
                Spacing.height(8),
                CommonText(
                  text: '${_getMonthName(DateTime.now().month)} ${DateTime.now().day}',
                  color: AppColors.closeColor,
                  fontSize: AppDimensions.fontSmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum NotificationType { order, stock }
