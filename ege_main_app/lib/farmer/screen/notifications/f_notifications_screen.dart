// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/farmer/controller/notification/f_notification_controller.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class FNotificationsScreen extends StatefulWidget {
//   const FNotificationsScreen({super.key});
//
//   @override
//   _FNotificationsScreenState createState() => _FNotificationsScreenState();
// }
//
// class _FNotificationsScreenState extends State<FNotificationsScreen> with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//   final NotificationController _notificationController = Get.put(NotificationController());
//
//   @override
//   void initState() {
//     super.initState();
//     _notificationController.getNotifications();
//
//     _tabController = TabController(length: 3, vsync: this);
//   }
//
//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       appBar: AppBar(
//         // backgroundColor: AppColors.pinkMagenta,
//         backgroundColor: AppColors.backGroundColor,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back_ios, color: AppColors.blackColor, size: 20),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'Notifications',
//           style: TextStyle(
//             color: AppColors.blackColor,
//             // color: AppColors.backGroundColor,//Colors.black,
//             fontSize: 18,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//         actions: [
//           IconButton(
//             // icon: Icon(Icons.settings_outlined, color: AppColors.backGroundColor, size: 24),
//             icon: Icon(Icons.settings_outlined, color: AppColors.blackColor, size: 24),
//             onPressed: () {},
//           ),
//         ],
//         bottom: PreferredSize(
//           preferredSize: Size.fromHeight(48),
//           child: Container(
//             color: AppColors.backGroundColor,
//             child: TabBar(
//               controller: _tabController,
//               indicatorColor: AppColors.pinkMagenta,//Colors.green,
//               indicatorWeight: 3,
//               labelColor: AppColors.pinkMagenta,
//               unselectedLabelColor: Colors.grey,
//               labelStyle: TextStyle(fontWeight: FontWeight.w600),
//               isScrollable: true,
//               tabAlignment: TabAlignment.start,
//               tabs: [
//                 Tab(
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       CommonText(
//                         text: 'All',
//                         fontSize: AppDimensions.fontMedium,
//                         color: AppColors.pinkMagenta,
//                         fontWeight: AppFontWeights.semiBold,
//                       ),
//                       Spacing.width(8),
//                       Container(
//                         padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                         decoration: BoxDecoration(
//                           color: AppColors.softPinkBackground,//mediumGreen,
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: CommonText(
//                           text: '2',
//                           color: AppColors.pinkMagenta,
//                           fontSize: 10,
//                           fontWeight: AppFontWeights.semiBold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Tab(
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       CommonText(
//                         text: 'Transactions',
//                         fontSize: AppDimensions.fontMedium,
//                         color: AppColors.pinkMagenta,
//                         fontWeight: AppFontWeights.semiBold,
//                       ),
//                       Spacing.width(8),
//                       Container(
//                         padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                         decoration: BoxDecoration(
//                           color: AppColors.softPinkBackground,//mediumGreen,
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: CommonText(
//                           text: '2',
//                           color: AppColors.pinkMagenta,
//                           fontSize: 10,
//                           fontWeight: AppFontWeights.semiBold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 CommonText(
//                   text: 'Updated',
//                   fontSize: AppDimensions.fontMedium,
//                   color: AppColors.pinkMagenta,
//                   fontWeight: AppFontWeights.semiBold,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//       body: TabBarView(
//         controller: _tabController,
//         children: [
//           _buildAllNotifications(),
//           _buildTransactions(),
//           _buildUpdated(),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTransactions() {
//     return Center(
//       child: Text(
//         'Transactions',
//         style: TextStyle(fontSize: 18, color: Colors.grey),
//       ),
//     );
//   }
//
//   Widget _buildUpdated() {
//     return Center(
//       child: Text(
//         'Updated',
//         style: TextStyle(fontSize: 18, color: Colors.grey),
//       ),
//     );
//   }
//
//   Widget _buildOrderNotification({
//     required String name,
//     required String items,
//     required String amount,
//     required String time,
//     required Color avatarColor,
//     required String avatarImage,
//   }) {
//     return Container(
//       padding: EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Color(0xffF9FAFB),
//         border: Border(
//           bottom: BorderSide(
//             color: AppColors.borderColor,
//             width: 1.0,
//           ),
//         ),
//       ),
//       child: Row(
//         children: [
//           Stack(
//             children: [
//               CircleAvatar(
//                 radius: 25.r,
//                 backgroundColor: avatarColor,
//                 child: CommonText(
//                   text: avatarImage,
//                   color: AppColors.backGroundColor,
//                   fontSize: 18.sp,
//                   fontWeight: AppFontWeights.semiBold,
//                 ),
//               ),
//               Positioned(
//                 bottom: 0,
//                 right: 0,
//                 child: Container(
//                   width: 20.w,
//                   height: 20.h,
//                   decoration: BoxDecoration(
//                     color: AppColors.pinkMagenta,
//                     shape: BoxShape.circle,
//                     border: Border.all(color: AppColors.backGroundColor, width: 2),
//                   ),
//                   child: Icon(
//                     Icons.shopping_cart,
//                     size: 12,
//                     color:AppColors.backGroundColor,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           Spacing.width(12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 RichText(
//                   text: TextSpan(
//                     style: TextStyle(
//                       fontFamily: 'GeneralSans',
//                       fontSize: 14.sp,
//                       color: Colors.black,
//                     ),
//                     children: [
//                       TextSpan(
//                         text: name,
//                         style: TextStyle(
//                           fontWeight: FontWeight.w600,
//                           fontFamily: 'GeneralSans',
//                         ),
//                       ),
//                       TextSpan(
//                         text: ' placed a new order for ',
//                         style: TextStyle(
//                           color: AppColors.slateGray,
//                           fontFamily: 'GeneralSans',
//                         ),
//                       ),
//                       TextSpan(
//                         text: items,
//                         style: TextStyle(
//                           fontWeight: FontWeight.w600,
//                           fontFamily: 'GeneralSans',
//                         ),
//                       ),
//                       TextSpan(
//                         text: ' totalling ',
//                         style: TextStyle(
//                           color: AppColors.slateGray,
//                           fontFamily: 'GeneralSans',
//                         ),
//                       ),
//                       TextSpan(
//                         text: amount,
//                         style: TextStyle(
//                           fontFamily: 'GeneralSans',
//                           fontWeight: FontWeight.w600,
//                           color: AppColors.mediumOrange,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 4),
//                 CommonText(
//                   text: time,
//                   color: AppColors.closeColor,
//                   fontSize: AppDimensions.fontSmall,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildStockAlert() {
//     return Container(
//       padding: EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: AppColors.backGroundColor,
//         border: Border(
//           bottom: BorderSide(
//             color: AppColors.borderColor,
//             width: 1.0,
//           ),
//         ),
//       ),
//       child: Row(
//         children: [
//           Stack(
//             children: [
//               CircleAvatar(
//                 radius: 25.r,
//                 backgroundColor: AppColors.pinkMagenta,//Colors.green,
//                 child: Icon(
//                   Icons.restaurant,
//                   color: AppColors.backGroundColor,
//                   size: 20,
//                 ),
//               ),
//               Positioned(
//                 bottom: 0,
//                 right: 0,
//                 child: Container(
//                   width: 20.w,
//                   height: 20.h,
//                   decoration: BoxDecoration(
//                     color: AppColors.darkOrange,
//                     shape: BoxShape.circle,
//                     border: Border.all(color: AppColors.backGroundColor, width: 2),
//                   ),
//                   child: Icon(
//                     Icons.warning,
//                     size: 12,
//                     color:AppColors.backGroundColor,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           Spacing.width(16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CommonText(
//                   text: 'The stock of some vegetables has run low. Check the stock now.',
//                   fontSize: AppDimensions.fontMedium,
//                   color: AppColors.buttonColor,
//                   fontWeight: AppFontWeights.medium,
//                 ),
//                 Spacing.height(12),
//                 CommonButton(
//                   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
//                   text: 'Explore products',
//                   backgroundColor: Colors.transparent,
//                   textColor: AppColors.pinkMagenta,
//                   fontSize: 12,
//                   height: 45,
//                   borderColor: AppColors.pinkMagenta,
//                   onPressed: () {},
//                 ),
//                 Spacing.height(8),
//                 CommonText(
//                   text: 'April 25',
//                   color: AppColors.closeColor,
//                   fontSize: AppDimensions.fontSmall,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // final List<NotificationData> notifications = [
//   //   NotificationData(
//   //     name: 'James Eusobio',
//   //     items: 'Onion, Carrots',
//   //     amount: '£199.00',
//   //     time: '23 mins ago',
//   //     avatarColor: Colors.orange,
//   //     avatarImage: 'J',
//   //     type: NotificationType.order,
//   //   ),
//   //   NotificationData(
//   //     name: 'Darcel Ballentine',
//   //     items: 'Sweet Corn',
//   //     amount: '£210.98',
//   //     time: '30 mins ago',
//   //     avatarColor: Colors.purple,
//   //     avatarImage: 'D',
//   //     type: NotificationType.order,
//   //   ),
//   //   NotificationData(
//   //     name: 'Stock Alert',
//   //     items: 'The stock of some vegetables has run low. Check the stock now.',
//   //     amount: '',
//   //     time: 'April 25',
//   //     avatarColor: AppColors.pinkMagenta,//Colors.green,
//   //     avatarImage: '',
//   //     type: NotificationType.stock,
//   //   ),
//   //   NotificationData(
//   //     name: 'Chieko Cute',
//   //     items: 'Onion, Carrots and others',
//   //     amount: '£510.98',
//   //     time: 'April 23',
//   //     avatarColor: Colors.brown,
//   //     avatarImage: 'C',
//   //     type: NotificationType.order,
//   //   ),
//   // ];
//
//   Widget _buildAllNotifications() {
//
//     // if (_notificationController.isLoading.value) {
//     //   return Center(child: CircularProgressIndicator());
//     // }
//
//     if (_notificationController.notifications.isEmpty) {
//       return Center(
//         child: Text('No notifications', style: TextStyle(color: Colors.grey)),
//       );
//     }
//
//     return Obx(() {
//       return ListView.separated(
//         // padding: EdgeInsets.all(16),
//         itemCount: _notificationController.notifications.length,
//         separatorBuilder: (context, index) => SizedBox(height: 00),
//         itemBuilder: (context, index) {
//           final notification = _notificationController.notifications[index];
//
//           print("notification===$notification");
//
//           if (notification.type == NotificationType.stock) {
//             return _buildStockAlert();
//           } else {
//             return _buildOrderNotification(
//               name: notification.id,
//               items: notification.message,
//               amount: "90",
//               time: notification.timestamp,
//               avatarColor: Colors.brown,
//               avatarImage: "C",
//               // name: notification.name,
//               // items: notification.items,
//               // amount: notification.amount,
//               // time: notification.time,
//               // avatarColor: notification.avatarColor,
//               // avatarImage: notification.avatarImage,
//             );
//           }
//         },
//       );
//     },);
//   }
// }
//
// // class NotificationData {
// //   final String name;
// //   final String items;
// //   final String amount;
// //   final String time;
// //   final Color avatarColor;
// //   final String avatarImage;
// //   final NotificationType type;
// //
// //   NotificationData({
// //     required this.name,
// //     required this.items,
// //     required this.amount,
// //     required this.time,
// //     required this.avatarColor,
// //     required this.avatarImage,
// //     required this.type,
// //   });
// // }
//
// enum NotificationType { order, stock }
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/controller/notification/f_notification_controller.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:timeago/timeago.dart' as timeago;

class FNotificationsScreen extends StatefulWidget {
  const FNotificationsScreen({super.key});

  @override
  _FNotificationsScreenState createState() => _FNotificationsScreenState();
}

class _FNotificationsScreenState extends State<FNotificationsScreen> with SingleTickerProviderStateMixin {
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
      body: TabBarView(
        controller: _tabController,
        children: [
          _notificationsListView(),
          _notificationsListView(filterType: "transaction"),
          _notificationsListView(filterType: "update"),
        ],
      ),
    );
  }

  AppBar _appBar() {
    return AppBar(
      backgroundColor: AppColors.backGroundColor,
      elevation: 0,
      leading: IconButton(
        icon: Icon(Icons.arrow_back_ios, color: AppColors.blackColor, size: 20.sp),
        onPressed: () => Navigator.pop(context)
      ),
      title: Text(
        'Notifications',
        style: TextStyle(
          color: AppColors.buttonColor,
          fontSize: AppDimensions.fontXMedium + 2,
          fontWeight: AppFontWeights.bold,
        )
      ),
      actions: [
        IconButton(
          icon: Icon(Icons.settings_outlined, color: AppColors.blackColor, size: 24.sp),
          onPressed: () {},
        ),
        Spacing.width(10),
      ],
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(48),
        child: Container(
          color: AppColors.backGroundColor,
          child: Obx(() {
            final notifications = _notificationController.notifications;
            final allCount = notifications.length;
            final transactionCount = notifications.where((n) => n.type == "transaction").length;
            final updatedCount = notifications.where((n) => n.type == "update").length;

            return TabBar(
              controller: _tabController,
              indicatorColor: AppColors.pinkMagenta,
              indicatorWeight: 3,
              labelColor: AppColors.pinkMagenta,
              unselectedLabelColor: Colors.grey,
              labelStyle: const TextStyle(fontWeight: FontWeight.w600),
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              tabs: [
                _notificationHeaderBar("All", allCount),
                _notificationHeaderBar("Transactions", transactionCount),
                _notificationHeaderBar("Updated", updatedCount),
              ],
            );
          }),
        ),
      ),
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
      if (_notificationController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      final notifications = filterType == null ? _notificationController.notifications : _notificationController.notifications.where((n) => n.type == filterType).toList();

      if (notifications.isEmpty) {
        return Center(child: CommonText(text: "No notifications", fontSize: AppDimensions.fontMedium, color: AppColors.slateGray, fontWeight: AppFontWeights.medium,));
      }

      return ListView.separated(
        itemCount: notifications.length,
        // separatorBuilder: (_, __) => _buildStockAlert(),
        separatorBuilder: (_, __) => SizedBox(height: 0.h),
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return notification.type == "stock" ? _buildStockAlert() : _orderNotificationCard(
            name: "${notification.user.firstName} ${notification.user.lastName}",
            items: notification.message,
            amount: "00", // TODO: replace with actual API value
            time: timeago.format(DateTime.parse(notification.timestamp)),
            avatarColor: AppColors.pinkMagenta,
            avatarImage: notification.user.profileImage,
          );
        },
      );
    });
  }

  Widget _orderNotificationCard({
    required String name, required String items,
    required String amount, required String time,
    required Color avatarColor, required String avatarImage,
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
            _avatarView(avatarImage: avatarImage,
              firstName: name.split(" ").first,
              lastName: name.split(" ").length > 1 ? name.split(" ").last : "", backgroundColor: avatarColor,
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child:  Container(
                width: 20.w,
                height: 20.h,
                decoration: BoxDecoration(
                  color: AppColors.pinkMagenta,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.backGroundColor, width: 2.w),
                ),
                child: Icon(Icons.shopping_cart, size: 10.sp, color:AppColors.backGroundColor,
                )
              )
            ),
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
                      fontSize: AppDimensions.fontXMedium,
                      color: AppColors.buttonColor,
                    ),
                    children: [
                      TextSpan(
                        text: "$name ",
                        style: TextStyle(
                          fontWeight: AppFontWeights.bold,
                          color: AppColors.buttonColor,
                        )
                      ),
                      TextSpan(
                        text: items,
                        style: TextStyle(
                          fontWeight: AppFontWeights.medium,
                          color: AppColors.slateGray,
                        ),
                      ),
                      TextSpan(
                        text: ' totalling ',
                        style: TextStyle(
                          fontWeight: AppFontWeights.bold,
                          color: AppColors.buttonColor,
                        ),
                      ),
                      TextSpan(
                        text: "₹$amount",
                        style: TextStyle(
                          fontWeight: AppFontWeights.extraBold,
                          color: AppColors.mediumOrange,
                        ),
                      ),
                    ],
                  ),
                ),
                Spacing.height(6),
                CommonText(
                  text: time,
                  color: AppColors.slateGray,
                  fontSize: AppDimensions.fontSmall,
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
        child: Image.network(
          avatarImage,
          fit: BoxFit.cover,
          width: 50.w,
          height: 50.h,
          loadingBuilder: (_, child, loadingProgress) =>
          loadingProgress == null
              ? child : Center(child: CircularProgressIndicator(strokeWidth: 2.w, color: AppColors.backGroundColor),
          ),
          errorBuilder: (_, __, ___) => Center(
            child: CommonText(
              text: initials,
              fontSize: AppDimensions.fontLarge,
              color: AppColors.backGroundColor,
              fontWeight: AppFontWeights.bold,
            )
          )
        )
      ),
    );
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
                child: Icon(Icons.restaurant,
                    color: AppColors.backGroundColor, size: 20),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  radius: 10,
                  backgroundColor: AppColors.darkOrange,
                  child: Icon(Icons.warning,
                      size: 12, color: AppColors.backGroundColor),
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
                  text:
                  'The stock of some vegetables has run low. Check the stock now.',
                  fontSize: AppDimensions.fontMedium,
                  color: AppColors.buttonColor,
                  fontWeight: AppFontWeights.medium,
                ),
                Spacing.height(12),
                CommonButton(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                  text: 'Explore products',
                  backgroundColor: Colors.transparent,
                  textColor: AppColors.pinkMagenta,
                  fontSize: 12,
                  height: 45,
                  borderColor: AppColors.pinkMagenta,
                  onPressed: () {},
                ),
                Spacing.height(8),
                CommonText(
                  text: 'April 25',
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
