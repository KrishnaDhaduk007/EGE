// // import 'package:ege_main_app/customer/widgets/common_text.dart';
// // import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// // import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// // import 'package:ege_main_app/farmer/background_container_screen.dart';
// // import 'package:ege_main_app/farmer/controller/home/farmer_home_controller.dart';
// // import 'package:ege_main_app/farmer/screen/notifications/farmer_notifications_screen.dart';
// // import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
// // import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
// // import 'package:ege_main_app/utils/colors.dart';
// // import 'package:ege_main_app/utils/constant.dart';
// // import 'package:fl_chart/fl_chart.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:get/get.dart';
// //
// // import '../../../widgets/bottom_scroll_behavior/bottom_scroll_behavior_widget.dart';
// // import '../settings_menu/setting_edit_profile_screen.dart';
// //
// // class FHomeScreen extends StatefulWidget {
// //   const FHomeScreen({super.key});
// //
// //   @override
// //   State<FHomeScreen> createState() => _FHomeScreenState();
// // }
// //
// // class _FHomeScreenState extends State<FHomeScreen> {
// //   final FHomeController fHomeController = Get.put(FHomeController());
// //
// //   @override
// //   void initState() {
// //     /// N. 30/06
// //     fHomeController.getDashboardData();
// //     super.initState();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: AppColors.gray,
// //       appBar: FCommonAppBar(
// //         shadowColor: AppColors.transparent,
// //         backgroundColor: AppColors.pinkMagenta,
// //         // leading: IconButton(
// //         //   icon: Icon(
// //         //     Icons.menu,
// //         //     color: AppColors.buttonColor,
// //         //   ),
// //         //   onPressed: () {
// //         //     // Get.to(SettingsScreen());
// //         //   },
// //         // ),
// //         leading: Builder(
// //           builder: (context) => IconButton(
// //             icon: Icon(
// //               Icons.menu,
// //               color: AppColors.backGroundColor,
// //             ),
// //             onPressed: () {
// //               Scaffold.of(context).openDrawer();
// //             },
// //           ),
// //         ),
// //         title: '',
// //         // actions: [
// //         //   getSvgImage('mail.svg', color: AppColors.backGroundColor),
// //         //   Spacing.width(12),
// //         //   InkWell(
// //         //     onTap: () {
// //         //       Get.to(FNotificationsScreen());
// //         //     },
// //         //     child: getSvgImage(
// //         //       'notification.svg',
// //         //       color: AppColors.backGroundColor,
// //         //       height: 20,
// //         //       width: 20,
// //         //     ),
// //         //   ),
// //         //   Spacing.width(12),
// //         //   InkWell(
// //         //       onTap: () {
// //         //         Future.microtask(() {
// //         //           Get.to(SettingEditProfileScreen());
// //         //         });
// //         //       },
// //         //       child: _profileWithStarBadge(),
// //         //       // child: getAssetImage("avatar.png", height: 35, width: 35),
// //         //   ),
// //         //   Spacing.width(12),
// //         // ],
// //       ),
// //       drawer: const CommonDrawer(),
// //       body: BackgroundContainer(
// //         child: ScrollConfiguration(
// //           behavior: BottomOnlyBlackGlowBehavior(),
// //           child: SingleChildScrollView(
// //             child: Padding(
// //               padding: AppDimensions.paddingAllXMedium,
// //               child: SafeArea(
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     // FCommonAppBar1(
// //                     //   // backgroundColor: AppColors.pinkMagenta,
// //                     //   leading: Builder(
// //                     //     builder: (context) => InkWell(
// //                     //       child: Icon(Icons.menu, color: AppColors.backGroundColor),
// //                     //       onTap: () {
// //                     //         Scaffold.of(context).openDrawer();
// //                     //       },
// //                     //     ),
// //                     //   ),
// //                     //
// //                     //   actions: [
// //                     //     getSvgImage('mail.svg', color: AppColors.backGroundColor),
// //                     //     Spacing.width(12),
// //                     //     InkWell(
// //                     //       onTap: () {
// //                     //         Get.to(FNotificationsScreen());
// //                     //       },
// //                     //       child: getSvgImage('notification.svg',
// //                     //           color: AppColors.backGroundColor),
// //                     //     ),
// //                     //     Spacing.width(12),
// //                     //     InkWell(
// //                     //       onTap: () {
// //                     //         Get.to(SettingEditProfileScreen());
// //                     //       },
// //                     //       child: _profileWithStarBadge(),
// //                     //     ),
// //                     //   ],
// //                     // ),
// //                     // Spacing.height(24),
// //                     CommonText(
// //                       text: 'Hi, Admin!',
// //                       fontSize: AppDimensions.fontLarge,
// //                       fontWeight: FontWeight.bold,
// //                       color: AppColors.backGroundColor,
// //                     ),
// //                     CommonText(
// //                       text: 'Let’s check your store today',
// //                       fontSize: AppDimensions.fontMedium,
// //                       fontWeight: AppFontWeights.normal,
// //                       color: AppColors.backGroundColor,
// //                       // color: AppColors.slateGray,
// //                     ),
// //                     Spacing.height(20),
// //
// //                     /// N. 30/06 Remove GridView
// //                     // GridView.builder(
// //                     //   itemCount: 4,
// //                     //   shrinkWrap: true,
// //                     //   physics: NeverScrollableScrollPhysics(),
// //                     //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
// //                     //     crossAxisCount: 2,
// //                     //     crossAxisSpacing: 16.w,
// //                     //     mainAxisSpacing: 16.h,
// //                     //     childAspectRatio: 1.1.h,
// //                     //   ),
// //                     //   itemBuilder: (context, index) {
// //                     //     final stat = fHomeController.statsData[index];
// //                     //     return _buildStatCard(
// //                     //       title: stat['title'],
// //                     //       value: stat['value'],
// //                     //       subtitle: stat['subtitle'],
// //                     //       change: stat['change'],
// //                     //       changeColor: stat['changeColor'],
// //                     //       image: stat['icon'],
// //                     //     );
// //                     //   },
// //                     // ),
// //                     /// N. 30/06
// //                     Obx(() {
// //                       final dashboard = fHomeController.dashboardData.value;
// //
// //                       return Row(
// //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                         children: [
// //                           Expanded(
// //                             child: _buildStatCard(
// //                               title: "New Net Income",
// //                               value: dashboard?.newNetIncome == 0
// //                                   ? "4,245.00"
// //                                   : dashboard?.newNetIncome.toString() ??
// //                                       "4,245.00",
// //                               subtitle: "",
// //                               change: "- 0,5%",
// //                               changeColor: AppColors.primaryPink,
// //                               image: "dollar_circle_image.svg",
// //                             ),
// //                           ),
// //                           Spacing.width(15),
// //                           Expanded(
// //                             child: _buildStatCard(
// //                               title: "Total Order",
// //                               value: fHomeController
// //                                           .dashboardData.value?.totalOrders ==
// //                                       0
// //                                   ? "256"
// //                                   : fHomeController.dashboardData.value?.totalOrders
// //                                           .toString() ??
// //                                       "256",
// //                               subtitle: "",
// //                               change: "+ 1,0%",
// //                               changeColor: AppColors.pinkMagenta,
// //                               image: "shopping_image.svg",
// //                             ),
// //                           ),
// //                         ],
// //                       );
// //                     }),
// //                     Spacing.height(15),
// //                     Row(
// //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                       children: [
// //                         Expanded(
// //                           child: _buildStatCard(
// //                             title: "Average Sales",
// //                             value:
// //                                 fHomeController.dashboardData.value?.avgSales == 0
// //                                     ? "221.00"
// //                                     : fHomeController.dashboardData.value?.avgSales
// //                                             .toString() ??
// //                                         "221.00",
// //                             subtitle: "",
// //                             change: "+ 1,0%",
// //                             changeColor: AppColors.pinkMagenta,
// //                             image: "tag_image.svg",
// //                           ),
// //                         ),
// //                         Spacing.width(15),
// //                         Expanded(
// //                           child: _buildStatCard(
// //                               title: "Total Goods Sales",
// //                               value: fHomeController
// //                                           .dashboardData.value?.totalGoodSales ==
// //                                       0
// //                                   ? "128"
// //                                   : fHomeController
// //                                           .dashboardData.value?.totalGoodSales
// //                                           .toString() ??
// //                                       "128",
// //                               subtitle: "(in kg)",
// //                               change: "- 25%",
// //                               changeColor: AppColors.primaryPink,
// //                               image: "eye_image.svg",
// //                               isKg: true),
// //                         ),
// //                       ],
// //                     ),
// //                     Spacing.height(32),
// //                     Container(
// //                       padding: AppDimensions.paddingAllMedium,
// //                       decoration: BoxDecoration(
// //                         color: AppColors.backGroundColor,
// //                         borderRadius: BorderRadius.circular(12.r),
// //                       ),
// //                       child: Column(
// //                         children: [
// //                           Row(
// //                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                             children: [
// //                               CommonText(
// //                                 text: 'Top Selling of The Week',
// //                                 fontSize: 18,
// //                                 fontWeight: AppFontWeights.bold,
// //                               ),
// //                               Icon(Icons.more_horiz, color: AppColors.closeColor),
// //                             ],
// //                           ),
// //                           Spacing.height(20),
// //                           (fHomeController.dashboardData.value?.topSellingProducts
// //                                       .isEmpty ??
// //                                   true)
// //                               ? _buildTopSellingItem(
// //                                   rank: '#',
// //                                   name: 'Sweet Corn',
// //                                   quantity: '5000KG',
// //                                   date: 'April 29, 2022',
// //                                   image: '',
// //                                   isLast: false,
// //                                 )
// //                               : Column(
// //                                   children: List.generate(
// //                                     fHomeController.dashboardData.value
// //                                             ?.topSellingProducts.length ??
// //                                         0,
// //                                     (index) {
// //                                       return _buildTopSellingItem(
// //                                         rank: '#',
// //                                         name: 'Sweet Corn',
// //                                         quantity: '5000KG',
// //                                         date: 'April 29, 2022',
// //                                         image: '',
// //                                         isLast: index == 3 - 1,
// //                                       );
// //                                     },
// //                                   ),
// //                                 ),
// //                         ],
// //                       ),
// //                     ),
// //                     Spacing.height(32),
// //                     Container(
// //                       padding: EdgeInsets.all(16.r),
// //                       decoration: BoxDecoration(
// //                         color: Colors.white,
// //                         borderRadius: BorderRadius.circular(16),
// //                       ),
// //                       child: Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           Row(
// //                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                             children: [
// //                               Column(
// //                                 crossAxisAlignment: CrossAxisAlignment.start,
// //                                 children: [
// //                                   CommonText(
// //                                     text: 'Overall sales',
// //                                     fontSize: AppDimensions.fontSmall - 1,
// //                                     color: AppColors.slateGray,
// //                                   ),
// //                                   Spacing.height(3),
// //                                   Row(
// //                                     children: [
// //                                       CommonText(
// //                                         text: '£56,345.98',
// //                                         fontSize: AppDimensions.fontLarge - 1,
// //                                         fontWeight: AppFontWeights.bold,
// //                                       ),
// //                                       Spacing.width(4),
// //                                       Container(
// //                                         padding: EdgeInsets.symmetric(
// //                                           horizontal: 7.w,
// //                                           vertical: 3.h,
// //                                         ),
// //                                         decoration: BoxDecoration(
// //                                           color: AppColors.pinkMagenta,
// //                                           borderRadius: BorderRadius.circular(12),
// //                                         ),
// //                                         child: Row(
// //                                           children: [
// //                                             getSvgImage("chat_image.svg"),
// //                                             Spacing.width(2),
// //                                             CommonText(
// //                                               text: '23,5%',
// //                                               color: Colors.white,
// //                                               fontSize: AppDimensions.fontSmall - 3,
// //                                               fontWeight: AppFontWeights.medium,
// //                                             ),
// //                                           ],
// //                                         ),
// //                                       ),
// //                                     ],
// //                                   ),
// //                                 ],
// //                               ),
// //                               Container(
// //                                 padding: EdgeInsets.symmetric(
// //                                   horizontal: 7.w,
// //                                   vertical: 7.h,
// //                                 ),
// //                                 decoration: BoxDecoration(
// //                                   border: Border.all(color: AppColors.borderColor),
// //                                   borderRadius: BorderRadius.circular(8),
// //                                 ),
// //                                 child: Row(
// //                                   children: [
// //                                     CommonText(
// //                                       text: 'Last 7 month',
// //                                       fontSize: AppDimensions.fontSmall - 2,
// //                                       color: AppColors.buttonColor,
// //                                       fontWeight: AppFontWeights.medium,
// //                                     ),
// //                                     Spacing.width(4),
// //                                     Icon(Icons.calendar_month,
// //                                         size: 14.sp, color: AppColors.slateGray),
// //                                   ],
// //                                 ),
// //                               ),
// //                             ],
// //                           ),
// //                           Spacing.height(24),
// //                           SizedBox(
// //                             height: 200.h,
// //                             child: LineChart(
// //                               LineChartData(
// //                                 gridData: FlGridData(show: false),
// //                                 titlesData: FlTitlesData(
// //                                   leftTitles: AxisTitles(
// //                                     sideTitles: SideTitles(
// //                                       showTitles: true,
// //                                       reservedSize: 40,
// //                                       getTitlesWidget: (value, meta) {
// //                                         return Text(
// //                                           '${value.toInt()}k',
// //                                           style: TextStyle(
// //                                             color: Colors.grey[600],
// //                                             fontSize: 12,
// //                                           ),
// //                                         );
// //                                       },
// //                                     ),
// //                                   ),
// //                                   bottomTitles: AxisTitles(
// //                                     sideTitles: SideTitles(
// //                                       showTitles: true,
// //                                       getTitlesWidget: (value, meta) {
// //                                         const months = [
// //                                           'Jan',
// //                                           'Feb',
// //                                           'Mar',
// //                                           'Apr',
// //                                           'May',
// //                                           'Jun',
// //                                           'Jul'
// //                                         ];
// //                                         if (value.toInt() < months.length) {
// //                                           return Text(
// //                                             months[value.toInt()],
// //                                             style: TextStyle(
// //                                               color: Colors.grey[600],
// //                                               fontSize: 12,
// //                                             ),
// //                                           );
// //                                         }
// //                                         return const Text('');
// //                                       },
// //                                     ),
// //                                   ),
// //                                   rightTitles: AxisTitles(
// //                                       sideTitles: SideTitles(showTitles: false)),
// //                                   topTitles: AxisTitles(
// //                                       sideTitles: SideTitles(showTitles: false)),
// //                                 ),
// //                                 borderData: FlBorderData(show: false),
// //                                 lineBarsData: [
// //                                   LineChartBarData(
// //                                     spots: const [
// //                                       FlSpot(0, 45),
// //                                       FlSpot(1, 47),
// //                                       FlSpot(2, 46),
// //                                       FlSpot(3, 52),
// //                                       FlSpot(4, 50),
// //                                       FlSpot(5, 53),
// //                                       FlSpot(6, 52),
// //                                     ],
// //                                     isCurved: true,
// //                                     color: AppColors.pinkMagenta,
// //                                     barWidth: 3,
// //                                     dotData: FlDotData(show: false),
// //                                   ),
// //                                   LineChartBarData(
// //                                     spots: const [
// //                                       FlSpot(0, 48),
// //                                       FlSpot(1, 45),
// //                                       FlSpot(2, 49),
// //                                       FlSpot(3, 47),
// //                                       FlSpot(4, 51),
// //                                       FlSpot(5, 49),
// //                                       FlSpot(6, 50),
// //                                     ],
// //                                     isCurved: true,
// //                                     color: AppColors.goldenYellow,
// //                                     barWidth: 3,
// //                                     dotData: FlDotData(show: false),
// //                                   ),
// //                                 ],
// //                               ),
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     )
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _profileWithStarBadge() {
// //     return Stack(
// //       clipBehavior: Clip.none,
// //       children: [
// //         CircleAvatar(
// //           radius: 17.r,
// //           backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=3'),
// //         ),
// //         Positioned(
// //           bottom: -6,
// //           right: 0,
// //           left: 0,
// //           child: Container(
// //             padding: EdgeInsets.all(2.r),
// //             decoration: BoxDecoration(
// //               color: AppColors.pinkMagenta,
// //               shape: BoxShape.circle,
// //             ),
// //             child: Icon(
// //               Icons.star,
// //               size: 11,
// //               color: Colors.yellow,
// //             ),
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// //
// //   Widget _buildStatCard({
// //     required String title,
// //     required String value,
// //     String? subtitle,
// //     required String change,
// //     required Color changeColor,
// //     required String image,
// //     bool isKg = false,
// //   }) {
// //     return Container(
// //       padding: EdgeInsets.all(12.r),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(12),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.grey.withOpacity(0.1),
// //             blurRadius: 10.r,
// //             offset: const Offset(0, 2),
// //           ),
// //         ],
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Row(
// //             children: [
// //               getSvgImage(image,
// //                   height: 17.h, width: 17.w, color: AppColors.pinkMagenta),
// //               Spacing.width(5),
// //               CommonText(
// //                 text: title,
// //                 fontSize: AppDimensions.fontSmall - 2,
// //                 fontWeight: AppFontWeights.semiBold,
// //               ),
// //             ],
// //           ),
// //           Spacing.height(5),
// //           Divider(color: AppColors.borderColor),
// //           Spacing.height(10),
// //           Row(
// //             crossAxisAlignment: CrossAxisAlignment.end,
// //             children: [
// //               CommonText(
// //                 text: isKg ? value : "£${value}",
// //                 fontSize: AppDimensions.fontXLarge,
// //                 fontWeight: AppFontWeights.bold,
// //               ),
// //               if (subtitle != null && subtitle.isNotEmpty) ...[
// //                 Spacing.width(4),
// //                 Padding(
// //                   padding: EdgeInsets.only(bottom: 4.h),
// //                   child: CommonText(
// //                     text: subtitle,
// //                     fontSize: AppDimensions.fontMedium,
// //                     fontWeight: AppFontWeights.medium,
// //                   ),
// //                 ),
// //               ],
// //             ],
// //           ),
// //           Spacing.height(10),
// //           Row(
// //             children: [
// //               CommonText(
// //                 text: change,
// //                 fontSize: AppDimensions.fontSmall - 1,
// //                 fontWeight: AppFontWeights.bold,
// //                 color: changeColor,
// //               ),
// //               Spacing.width(3),
// //               CommonText(
// //                 text: "from last week",
// //                 fontSize: AppDimensions.fontSmall - 2,
// //                 fontWeight: AppFontWeights.medium,
// //                 color: AppColors.slateGray,
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   Widget _buildTopSellingItem({
// //     required String rank,
// //     required String name,
// //     required String quantity,
// //     required String date,
// //     required String image,
// //     bool isLast = false,
// //   }) {
// //     return Column(
// //       children: [
// //         Row(
// //           children: [
// //             Container(
// //               height: 56.h,
// //               width: 56.w,
// //               decoration: BoxDecoration(
// //                 borderRadius: BorderRadius.circular(8.r),
// //                 color: Colors.grey[200],
// //               ),
// //               child: ClipRRect(
// //                 borderRadius: BorderRadius.circular(8.r),
// //                 child: Image.network(
// //                   "https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=300&h=200&fit=crop",
// //                   fit: BoxFit.cover,
// //                   errorBuilder: (context, error, stackTrace) {
// //                     return Container(
// //                       color: Colors.grey[300],
// //                       child:Icon(Icons.error,color: Colors.red,),
// //                     );
// //                   },
// //                 ),
// //               ),
// //             ),
// //             Spacing.width(16),
// //             Expanded(
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   CommonText(
// //                     text: '$rank $name',
// //                     fontSize: AppDimensions.fontXMedium,
// //                     fontWeight: AppFontWeights.semiBold,
// //                   ),
// //                   Spacing.height(8),
// //                   Row(
// //                     children: [
// //                       CommonText(
// //                         text: quantity,
// //                         fontSize: AppDimensions.fontSmall,
// //                         color: AppColors.mediumOrange,
// //                         fontWeight: AppFontWeights.semiBold,
// //                       ),
// //                       Spacing.width(10),
// //                       CircleAvatar(
// //                         backgroundColor: AppColors.borderColor,
// //                         radius: 3.r,
// //                       ),
// //                       Spacing.width(10),
// //                       CommonText(
// //                         text: date,
// //                         fontSize: AppDimensions.fontSmall,
// //                         color: AppColors.slateGray,
// //                         fontWeight: AppFontWeights.medium,
// //                       ),
// //                     ],
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //         if (!isLast) ...[
// //           Spacing.height(10),
// //           Divider(color: Colors.grey[300]),
// //           Spacing.height(10),
// //         ] else ...[
// //           Spacing.height(00),
// //         ],
// //       ],
// //     );
// //   }
// // }
// //
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/farmer/background_container_screen.dart';
// import 'package:ege_main_app/farmer/controller/home/farmer_home_controller.dart';
// import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import '../../../widgets/bottom_scroll_behavior/bottom_scroll_behavior_widget.dart';
//
// class FHomeScreen extends StatefulWidget {
//   const FHomeScreen({super.key});
//
//   @override
//   State<FHomeScreen> createState() => _FHomeScreenState();
// }
//
// class _FHomeScreenState extends State<FHomeScreen> {
//   final FHomeController fHomeController = Get.put(FHomeController());
//
//   @override
//   void initState() {
//     /// N. 30/06
//     fHomeController.getDashboardData();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.gray,
//       appBar: FCommonAppBar(
//         shadowColor: AppColors.transparent,
//         backgroundColor: AppColors.pinkMagenta,
//         leading: Builder(
//           builder: (context) => IconButton(
//             icon: Icon(
//               Icons.menu,
//               color: AppColors.backGroundColor,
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
//             child: SafeArea(
//                 child:Obx(() {
//
//                   if (fHomeController.isLoading.value) {
//                     return const DashboardShimmer();
//                   }
//                   return  Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       CommonText(
//                         text: 'Hi, Admin!',
//                         fontSize: AppDimensions.fontLarge,
//                         fontWeight: FontWeight.bold,
//                         color: AppColors.backGroundColor,
//                       ),
//                       CommonText(
//                         text: 'Let’s check your store today',
//                         fontSize: AppDimensions.fontMedium,
//                         fontWeight: AppFontWeights.normal,
//                         color: AppColors.backGroundColor,
//                         // color: AppColors.slateGray,
//                       ),
//                       Spacing.height(20),
//                       Obx(() {
//                         final dashboard = fHomeController.dashboardData.value;
//
//                         return Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Expanded(
//                               child: _buildStatCard(
//                                 title: "New Net Income",
//                                 value: dashboard?.newNetIncome == 0
//                                     ? "4,245.00"
//                                     : dashboard?.newNetIncome.toString() ??
//                                     "4,245.00",
//                                 subtitle: "",
//                                 change: "- 0,5%",
//                                 changeColor: AppColors.primaryPink,
//                                 image: "dollar_circle_image.svg",
//                               ),
//                             ),
//                             Spacing.width(15),
//                             Expanded(
//                               child: _buildStatCard(
//                                 title: "Total Order",
//                                 value: fHomeController.dashboardData.value?.totalOrders == 0 ? "256"
//                                     : fHomeController.dashboardData.value?.totalOrders.toString() ?? "256",
//                                 subtitle: "",
//                                 change: "+ 1,0%",
//                                 changeColor: AppColors.pinkMagenta,
//                                 image: "shopping_image.svg",
//                               ),
//                             ),
//                           ],
//                         );
//                       }),
//                       Spacing.height(15),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Expanded(
//                             child: _buildStatCard(
//                               title: "Average Sales",
//                               value: fHomeController.dashboardData.value?.avgSales == 0 ? "221.00" : fHomeController.dashboardData.value?.avgSales.toString() ?? "221.00",
//                               subtitle: "",
//                               change: "+ 1,0%",
//                               changeColor: AppColors.pinkMagenta,
//                               image: "tag_image.svg",
//                             ),
//                           ),
//                           Spacing.width(15),
//                           Expanded(
//                             child: _buildStatCard(
//                                 title: "Total Goods Sales",
//                                 value: fHomeController.dashboardData.value?.totalGoodSales == 0 ? "128" : fHomeController.dashboardData.value?.totalGoodSales.toString() ?? "128",
//                                 subtitle: "(in kg)",
//                                 change: "- 25%",
//                                 changeColor: AppColors.primaryPink,
//                                 image: "eye_image.svg",
//                                 isKg: true),
//                           ),
//                         ],
//                       ),
//                       Spacing.height(32),
//                       Container(
//                         padding: AppDimensions.paddingAllMedium,
//                         decoration: BoxDecoration(
//                           color: AppColors.backGroundColor,
//                           borderRadius: BorderRadius.circular(12.r),
//                         ),
//                         child: Column(
//                           children: [
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 CommonText(
//                                   text: 'Top Selling of The Week',
//                                   fontSize: 18,
//                                   fontWeight: AppFontWeights.bold,
//                                 ),
//                                 Icon(Icons.more_horiz, color: AppColors.closeColor),
//                               ],
//                             ),
//                             Spacing.height(20),
//                             (fHomeController.dashboardData.value?.topSellingProducts.isEmpty ?? true) ?
//                             // _buildTopSellingItem(rank: '#', name: 'Sweet Corn', quantity: '5000KG', date: 'April 29, 2022', image: '', isLast: false,)
//                             Center(
//                               child: Padding(
//                                 padding: EdgeInsets.symmetric(vertical: 20.h),
//                                 child: CommonText(
//                                   text: "No top selling products found",
//                                   fontSize: AppDimensions.fontMedium,
//                                   color: AppColors.slateGray,
//                                   fontWeight: AppFontWeights.medium,
//                                 ),
//                               ),
//                             )
//                                 : Column(
//                               children: List.generate(
//                                 fHomeController.dashboardData.value?.topSellingProducts.length ?? 0,
//                                     (index) {
//                                   final product = fHomeController.dashboardData.value!.topSellingProducts[index];
//                                   return _buildTopSellingItem(
//                                     rank: '#${index + 1}',
//                                     name: product.name,
//                                     quantity: '${product.totalQuantity} KG',
//                                     date: product.lastSoldDate,
//                                     image: product.images.isNotEmpty ? product.images.first : '',
//                                     isLast: index == (fHomeController.dashboardData.value!.topSellingProducts.length - 1),
//                                   );
//                                 },
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Spacing.height(32),
//                       Container(
//                         padding: EdgeInsets.all(16.r),
//                         decoration: BoxDecoration(
//                           color: AppColors.backGroundColor,
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     CommonText(
//                                       text: 'Overall sales',
//                                       fontSize: AppDimensions.fontSmall - 1,
//                                       color: AppColors.slateGray,
//                                     ),
//                                     Spacing.height(3),
//                                     Row(
//                                       children: [
//                                         CommonText(
//                                           text: '£56,345.98',
//                                           fontSize: AppDimensions.fontLarge - 1,
//                                           fontWeight: AppFontWeights.bold,
//                                         ),
//                                         Spacing.width(4),
//                                         Container(
//                                           padding: EdgeInsets.symmetric(
//                                             horizontal: 7.w,
//                                             vertical: 3.h,
//                                           ),
//                                           decoration: BoxDecoration(
//                                             color: AppColors.pinkMagenta,
//                                             borderRadius: BorderRadius.circular(12),
//                                           ),
//                                           child: Row(
//                                             children: [
//                                               getSvgImage("chat_image.svg"),
//                                               Spacing.width(2),
//                                               CommonText(
//                                                 text: '23,5%',
//                                                 color: AppColors.backGroundColor,
//                                                 fontSize: AppDimensions.fontSmall - 3,
//                                                 fontWeight: AppFontWeights.medium,
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                                 Container(
//                                   padding: EdgeInsets.symmetric(
//                                     horizontal: 7.w,
//                                     vertical: 7.h,
//                                   ),
//                                   decoration: BoxDecoration(
//                                     border: Border.all(color: AppColors.borderColor),
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   child: Row(
//                                     children: [
//                                       CommonText(
//                                         text: 'Last 7 month',
//                                         fontSize: AppDimensions.fontSmall - 2,
//                                         color: AppColors.buttonColor,
//                                         fontWeight: AppFontWeights.medium,
//                                       ),
//                                       Spacing.width(4),
//                                       Icon(Icons.calendar_month,
//                                           size: 14.sp, color: AppColors.slateGray),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Spacing.height(24),
//                             SizedBox(
//                               height: 200.h,
//                               child: LineChart(
//                                 LineChartData(
//                                   gridData: FlGridData(show: false),
//                                   titlesData: FlTitlesData(
//                                     leftTitles: AxisTitles(
//                                       sideTitles: SideTitles(
//                                         showTitles: true,
//                                         reservedSize: 40,
//                                         getTitlesWidget: (value, meta) {
//                                           return Text(
//                                             '${value.toInt()}k',
//                                             style: TextStyle(
//                                               color: Colors.grey[600],
//                                               fontSize: 12,
//                                             ),
//                                           );
//                                         },
//                                       ),
//                                     ),
//                                     bottomTitles: AxisTitles(
//                                       sideTitles: SideTitles(
//                                         showTitles: true,
//                                         getTitlesWidget: (value, meta) {
//                                           const months = [
//                                             'Jan',
//                                             'Feb',
//                                             'Mar',
//                                             'Apr',
//                                             'May',
//                                             'Jun',
//                                             'Jul'
//                                           ];
//                                           if (value.toInt() < months.length) {
//                                             return Text(
//                                               months[value.toInt()],
//                                               style: TextStyle(
//                                                 color: Colors.grey[600],
//                                                 fontSize: 12,
//                                               ),
//                                             );
//                                           }
//                                           return const Text('');
//                                         },
//                                       ),
//                                     ),
//                                     rightTitles: AxisTitles(
//                                         sideTitles: SideTitles(showTitles: false)),
//                                     topTitles: AxisTitles(
//                                         sideTitles: SideTitles(showTitles: false)),
//                                   ),
//                                   borderData: FlBorderData(show: false),
//                                   lineBarsData: [
//                                     LineChartBarData(
//                                       spots: const [
//                                         FlSpot(0, 45),
//                                         FlSpot(1, 47),
//                                         FlSpot(2, 46),
//                                         FlSpot(3, 52),
//                                         FlSpot(4, 50),
//                                         FlSpot(5, 53),
//                                         FlSpot(6, 52),
//                                       ],
//                                       isCurved: true,
//                                       color: AppColors.pinkMagenta,
//                                       barWidth: 3,
//                                       dotData: FlDotData(show: false),
//                                     ),
//                                     LineChartBarData(
//                                       spots: const [
//                                         FlSpot(0, 48),
//                                         FlSpot(1, 45),
//                                         FlSpot(2, 49),
//                                         FlSpot(3, 47),
//                                         FlSpot(4, 51),
//                                         FlSpot(5, 49),
//                                         FlSpot(6, 50),
//                                       ],
//                                       isCurved: true,
//                                       color: AppColors.goldenYellow,
//                                       barWidth: 3,
//                                       dotData: FlDotData(show: false),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       )
//                     ],
//                   );
//                 },)
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildStatCard({
//     required String title,
//     required String value,
//     String? subtitle,
//     required String change,
//     required Color changeColor,
//     required String image,
//     bool isKg = false,
//   }) {
//     return Container(
//       padding: EdgeInsets.all(12.r),
//       decoration: BoxDecoration(
//         color: AppColors.backGroundColor,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             blurRadius: 10.r,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               getSvgImage(image,
//                   height: 17.h, width: 17.w, color: AppColors.pinkMagenta),
//               Spacing.width(5),
//               CommonText(
//                 text: title,
//                 fontSize: AppDimensions.fontSmall - 2,
//                 fontWeight: AppFontWeights.semiBold,
//               ),
//             ],
//           ),
//           Spacing.height(5),
//           Divider(color: AppColors.borderColor),
//           Spacing.height(10),
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               CommonText(
//                 text: isKg ? value : "£${value}",
//                 fontSize: AppDimensions.fontXLarge,
//                 fontWeight: AppFontWeights.bold,
//               ),
//               if (subtitle != null && subtitle.isNotEmpty) ...[
//                 Spacing.width(4),
//                 Padding(
//                   padding: EdgeInsets.only(bottom: 4.h),
//                   child: CommonText(
//                     text: subtitle,
//                     fontSize: AppDimensions.fontMedium,
//                     fontWeight: AppFontWeights.medium,
//                   ),
//                 ),
//               ],
//             ],
//           ),
//           Spacing.height(10),
//           Row(
//             children: [
//               CommonText(
//                 text: change,
//                 fontSize: AppDimensions.fontSmall - 1,
//                 fontWeight: AppFontWeights.bold,
//                 color: changeColor,
//               ),
//               Spacing.width(3),
//               CommonText(
//                 text: "from last week",
//                 fontSize: AppDimensions.fontSmall - 2,
//                 fontWeight: AppFontWeights.medium,
//                 color: AppColors.slateGray,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTopSellingItem({
//     required String rank,
//     required String name,
//     required String quantity,
//     required String date,
//     required String image,
//     bool isLast = false,
//   }) {
//     return Column(
//       children: [
//         Row(
//           children: [
//             Container(
//               height: 56.h,
//               width: 56.w,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(8.r),
//                 color: Colors.grey[200],
//               ),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(8.r),
//                 child: Image.network(
//                   image.isNotEmpty ? image :
//                   "https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=300&h=200&fit=crop",
//                   fit: BoxFit.cover,
//                   errorBuilder: (context, error, stackTrace) {
//                     return Container(
//                       color: Colors.grey[300],
//                       child:Icon(Icons.error,color: Colors.red,),
//                     );
//                   },
//                 ),
//               ),
//             ),
//             Spacing.width(16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   CommonText(
//                     text: '$rank $name',
//                     fontSize: AppDimensions.fontXMedium,
//                     fontWeight: AppFontWeights.semiBold,
//                   ),
//                   Spacing.height(8),
//                   Row(
//                     children: [
//                       CommonText(
//                         text: quantity,
//                         fontSize: AppDimensions.fontSmall,
//                         color: AppColors.mediumOrange,
//                         fontWeight: AppFontWeights.semiBold,
//                       ),
//                       Spacing.width(10),
//                       CircleAvatar(
//                         backgroundColor: AppColors.borderColor,
//                         radius: 3.r,
//                       ),
//                       Spacing.width(10),
//                       CommonText(
//                         text: date,
//                         fontSize: AppDimensions.fontSmall,
//                         color: AppColors.slateGray,
//                         fontWeight: AppFontWeights.medium,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//         if (!isLast) ...[
//           Spacing.height(10),
//           Divider(color: Colors.grey[300]),
//           Spacing.height(10),
//         ] else ...[
//           Spacing.height(00),
//         ],
//       ],
//     );
//   }
// }
//
// class DashboardShimmer extends StatefulWidget {
//   const DashboardShimmer({Key? key}) : super(key: key);
//
//   @override
//   State<DashboardShimmer> createState() => _DashboardShimmerState();
// }
//
// class _DashboardShimmerState extends State<DashboardShimmer> with SingleTickerProviderStateMixin {
//   late AnimationController _animationController;
//   late Animation<double> _animation;
//
//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       duration: const Duration(milliseconds: 1500),
//       vsync: this,
//     );
//     _animation = Tween<double>(begin: -1, end: 1).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
//     );
//     _animationController.repeat();
//   }
//
//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _animation,
//       builder: (context, child) {
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Header shimmer
//             _buildShimmerContainer(
//               width: 150.w,
//               height: 24.h,
//               borderRadius: 4.r,
//             ),
//             Spacing.height(8),
//             _buildShimmerContainer(
//               width: 200.w,
//               height: 18.h,
//               borderRadius: 4.r,
//             ),
//             Spacing.height(20),
//
//             // Stats cards shimmer
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(child: _buildStatCardShimmer()),
//                 Spacing.width(15),
//                 Expanded(child: _buildStatCardShimmer()),
//               ],
//             ),
//             Spacing.height(15),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(child: _buildStatCardShimmer()),
//                 Spacing.width(15),
//                 Expanded(child: _buildStatCardShimmer()),
//               ],
//             ),
//             Spacing.height(32),
//
//             // Top selling shimmer
//             _buildTopSellingShimmer(),
//             Spacing.height(32),
//
//             // Chart shimmer
//             _buildChartShimmer(),
//           ],
//         );
//       },
//     );
//   }
//
//   Widget _buildShimmerContainer({
//     required double width,
//     required double height,
//     double? borderRadius,
//   }) {
//     return Container(
//       width: width,
//       height: height,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
//         gradient: LinearGradient(
//           begin: Alignment.centerLeft,
//           end: Alignment.centerRight,
//           stops: [
//             (_animation.value - 1).clamp(0.0, 1.0),
//             _animation.value.clamp(0.0, 1.0),
//             (_animation.value + 1).clamp(0.0, 1.0),
//           ],
//           colors: [
//             Colors.grey[300]!,
//             Colors.grey[100]!,
//             Colors.grey[300]!,
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildStatCardShimmer() {
//     return Container(
//       padding: EdgeInsets.all(12.r),
//       decoration: BoxDecoration(
//         color: AppColors.backGroundColor,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             blurRadius: 10.r,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               _buildShimmerContainer(
//                 width: 17.w,
//                 height: 17.h,
//                 borderRadius: 4.r,
//               ),
//               Spacing.width(5),
//               _buildShimmerContainer(
//                 width: 80.w,
//                 height: 12.h,
//                 borderRadius: 4.r,
//               ),
//             ],
//           ),
//           Spacing.height(5),
//           Divider(color: AppColors.borderColor),
//           Spacing.height(10),
//           _buildShimmerContainer(
//             width: 100.w,
//             height: 28.h,
//             borderRadius: 4.r,
//           ),
//           Spacing.height(10),
//           Row(
//             children: [
//               _buildShimmerContainer(
//                 width: 40.w,
//                 height: 12.h,
//                 borderRadius: 4.r,
//               ),
//               Spacing.width(8),
//               _buildShimmerContainer(
//                 width: 80.w,
//                 height: 12.h,
//                 borderRadius: 4.r,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTopSellingShimmer() {
//     return Container(
//       padding: AppDimensions.paddingAllMedium,
//       decoration: BoxDecoration(
//         color: AppColors.backGroundColor,
//         borderRadius: BorderRadius.circular(12.r),
//       ),
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               _buildShimmerContainer(
//                 width: 160.w,
//                 height: 18.h,
//                 borderRadius: 4.r,
//               ),
//               _buildShimmerContainer(
//                 width: 24.w,
//                 height: 24.h,
//                 borderRadius: 12.r,
//               ),
//             ],
//           ),
//           Spacing.height(20),
//           ...List.generate(3, (index) => _buildTopSellingItemShimmer(index < 2)),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTopSellingItemShimmer(bool showDivider) {
//     return Column(
//       children: [
//         Row(
//           children: [
//             _buildShimmerContainer(
//               width: 56.w,
//               height: 56.h,
//               borderRadius: 8.r,
//             ),
//             Spacing.width(16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _buildShimmerContainer(
//                     width: 120.w,
//                     height: 16.h,
//                     borderRadius: 4.r,
//                   ),
//                   Spacing.height(8),
//                   Row(
//                     children: [
//                       _buildShimmerContainer(
//                         width: 60.w,
//                         height: 12.h,
//                         borderRadius: 4.r,
//                       ),
//                       Spacing.width(20),
//                       _buildShimmerContainer(
//                         width: 80.w,
//                         height: 12.h,
//                         borderRadius: 4.r,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//         if (showDivider) ...[
//           Spacing.height(10),
//           Divider(color: Colors.grey[300]),
//           Spacing.height(10),
//         ] else ...[
//           Spacing.height(10),
//         ],
//       ],
//     );
//   }
//
//   Widget _buildChartShimmer() {
//     return Container(
//       padding: EdgeInsets.all(16.r),
//       decoration: BoxDecoration(
//         color: AppColors.backGroundColor,
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _buildShimmerContainer(
//                     width: 80.w,
//                     height: 12.h,
//                     borderRadius: 4.r,
//                   ),
//                   Spacing.height(8),
//                   Row(
//                     children: [
//                       _buildShimmerContainer(
//                         width: 100.w,
//                         height: 20.h,
//                         borderRadius: 4.r,
//                       ),
//                       Spacing.width(8),
//                       _buildShimmerContainer(
//                         width: 50.w,
//                         height: 20.h,
//                         borderRadius: 12.r,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//               _buildShimmerContainer(
//                 width: 100.w,
//                 height: 30.h,
//                 borderRadius: 8.r,
//               ),
//             ],
//           ),
//           Spacing.height(24),
//           _buildShimmerContainer(
//             width: double.infinity,
//             height: 200.h,
//             borderRadius: 8.r,
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// Widget _profileWithStarBadge() {
//   return Stack(
//     clipBehavior: Clip.none,
//     children: [
//       CircleAvatar(
//         radius: 17.r,
//         backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=3'),
//       ),
//       Positioned(
//         bottom: -6,
//         right: 0,
//         left: 0,
//         child: Container(
//           padding: EdgeInsets.all(2.r),
//           decoration: BoxDecoration(
//             color: AppColors.pinkMagenta,
//             shape: BoxShape.circle,
//           ),
//           child: Icon(
//             Icons.star,
//             size: 11,
//             color: Colors.yellow,
//           ),
//         ),
//       ),
//     ],
//   );
// }
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/farmer/background_container_screen.dart';
// import 'package:ege_main_app/farmer/controller/home/farmer_home_controller.dart';
// import 'package:ege_main_app/farmer/screen/notifications/farmer_notifications_screen.dart';
// import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// import '../../../widgets/bottom_scroll_behavior/bottom_scroll_behavior_widget.dart';
// import '../settings_menu/setting_edit_profile_screen.dart';
//
// class FHomeScreen extends StatefulWidget {
//   const FHomeScreen({super.key});
//
//   @override
//   State<FHomeScreen> createState() => _FHomeScreenState();
// }
//
// class _FHomeScreenState extends State<FHomeScreen> {
//   final FHomeController fHomeController = Get.put(FHomeController());
//
//   @override
//   void initState() {
//     /// N. 30/06
//     fHomeController.getDashboardData();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.gray,
//       appBar: FCommonAppBar(
//         shadowColor: AppColors.transparent,
//         backgroundColor: AppColors.pinkMagenta,
//         // leading: IconButton(
//         //   icon: Icon(
//         //     Icons.menu,
//         //     color: AppColors.buttonColor,
//         //   ),
//         //   onPressed: () {
//         //     // Get.to(SettingsScreen());
//         //   },
//         // ),
//         leading: Builder(
//           builder: (context) => IconButton(
//             icon: Icon(
//               Icons.menu,
//               color: AppColors.backGroundColor,
//             ),
//             onPressed: () {
//               Scaffold.of(context).openDrawer();
//             },
//           ),
//         ),
//         title: '',
//         // actions: [
//         //   getSvgImage('mail.svg', color: AppColors.backGroundColor),
//         //   Spacing.width(12),
//         //   InkWell(
//         //     onTap: () {
//         //       Get.to(FNotificationsScreen());
//         //     },
//         //     child: getSvgImage(
//         //       'notification.svg',
//         //       color: AppColors.backGroundColor,
//         //       height: 20,
//         //       width: 20,
//         //     ),
//         //   ),
//         //   Spacing.width(12),
//         //   InkWell(
//         //       onTap: () {
//         //         Future.microtask(() {
//         //           Get.to(SettingEditProfileScreen());
//         //         });
//         //       },
//         //       child: _profileWithStarBadge(),
//         //       // child: getAssetImage("avatar.png", height: 35, width: 35),
//         //   ),
//         //   Spacing.width(12),
//         // ],
//       ),
//       drawer: const CommonDrawer(),
//       body: BackgroundContainer(
//         child: ScrollConfiguration(
//           behavior: BottomOnlyBlackGlowBehavior(),
//           child: SingleChildScrollView(
//             child: Padding(
//               padding: AppDimensions.paddingAllXMedium,
//               child: SafeArea(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // FCommonAppBar1(
//                     //   // backgroundColor: AppColors.pinkMagenta,
//                     //   leading: Builder(
//                     //     builder: (context) => InkWell(
//                     //       child: Icon(Icons.menu, color: AppColors.backGroundColor),
//                     //       onTap: () {
//                     //         Scaffold.of(context).openDrawer();
//                     //       },
//                     //     ),
//                     //   ),
//                     //
//                     //   actions: [
//                     //     getSvgImage('mail.svg', color: AppColors.backGroundColor),
//                     //     Spacing.width(12),
//                     //     InkWell(
//                     //       onTap: () {
//                     //         Get.to(FNotificationsScreen());
//                     //       },
//                     //       child: getSvgImage('notification.svg',
//                     //           color: AppColors.backGroundColor),
//                     //     ),
//                     //     Spacing.width(12),
//                     //     InkWell(
//                     //       onTap: () {
//                     //         Get.to(SettingEditProfileScreen());
//                     //       },
//                     //       child: _profileWithStarBadge(),
//                     //     ),
//                     //   ],
//                     // ),
//                     // Spacing.height(24),
//                     CommonText(
//                       text: 'Hi, Admin!',
//                       fontSize: AppDimensions.fontLarge,
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.backGroundColor,
//                     ),
//                     CommonText(
//                       text: 'Let’s check your store today',
//                       fontSize: AppDimensions.fontMedium,
//                       fontWeight: AppFontWeights.normal,
//                       color: AppColors.backGroundColor,
//                       // color: AppColors.slateGray,
//                     ),
//                     Spacing.height(20),
//
//                     /// N. 30/06 Remove GridView
//                     // GridView.builder(
//                     //   itemCount: 4,
//                     //   shrinkWrap: true,
//                     //   physics: NeverScrollableScrollPhysics(),
//                     //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                     //     crossAxisCount: 2,
//                     //     crossAxisSpacing: 16.w,
//                     //     mainAxisSpacing: 16.h,
//                     //     childAspectRatio: 1.1.h,
//                     //   ),
//                     //   itemBuilder: (context, index) {
//                     //     final stat = fHomeController.statsData[index];
//                     //     return _buildStatCard(
//                     //       title: stat['title'],
//                     //       value: stat['value'],
//                     //       subtitle: stat['subtitle'],
//                     //       change: stat['change'],
//                     //       changeColor: stat['changeColor'],
//                     //       image: stat['icon'],
//                     //     );
//                     //   },
//                     // ),
//                     /// N. 30/06
//                     Obx(() {
//                       final dashboard = fHomeController.dashboardData.value;
//
//                       return Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Expanded(
//                             child: _buildStatCard(
//                               title: "New Net Income",
//                               value: dashboard?.newNetIncome == 0
//                                   ? "4,245.00"
//                                   : dashboard?.newNetIncome.toString() ??
//                                       "4,245.00",
//                               subtitle: "",
//                               change: "- 0,5%",
//                               changeColor: AppColors.primaryPink,
//                               image: "dollar_circle_image.svg",
//                             ),
//                           ),
//                           Spacing.width(15),
//                           Expanded(
//                             child: _buildStatCard(
//                               title: "Total Order",
//                               value: fHomeController
//                                           .dashboardData.value?.totalOrders ==
//                                       0
//                                   ? "256"
//                                   : fHomeController.dashboardData.value?.totalOrders
//                                           .toString() ??
//                                       "256",
//                               subtitle: "",
//                               change: "+ 1,0%",
//                               changeColor: AppColors.pinkMagenta,
//                               image: "shopping_image.svg",
//                             ),
//                           ),
//                         ],
//                       );
//                     }),
//                     Spacing.height(15),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Expanded(
//                           child: _buildStatCard(
//                             title: "Average Sales",
//                             value:
//                                 fHomeController.dashboardData.value?.avgSales == 0
//                                     ? "221.00"
//                                     : fHomeController.dashboardData.value?.avgSales
//                                             .toString() ??
//                                         "221.00",
//                             subtitle: "",
//                             change: "+ 1,0%",
//                             changeColor: AppColors.pinkMagenta,
//                             image: "tag_image.svg",
//                           ),
//                         ),
//                         Spacing.width(15),
//                         Expanded(
//                           child: _buildStatCard(
//                               title: "Total Goods Sales",
//                               value: fHomeController
//                                           .dashboardData.value?.totalGoodSales ==
//                                       0
//                                   ? "128"
//                                   : fHomeController
//                                           .dashboardData.value?.totalGoodSales
//                                           .toString() ??
//                                       "128",
//                               subtitle: "(in kg)",
//                               change: "- 25%",
//                               changeColor: AppColors.primaryPink,
//                               image: "eye_image.svg",
//                               isKg: true),
//                         ),
//                       ],
//                     ),
//                     Spacing.height(32),
//                     Container(
//                       padding: AppDimensions.paddingAllMedium,
//                       decoration: BoxDecoration(
//                         color: AppColors.backGroundColor,
//                         borderRadius: BorderRadius.circular(12.r),
//                       ),
//                       child: Column(
//                         children: [
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               CommonText(
//                                 text: 'Top Selling of The Week',
//                                 fontSize: 18,
//                                 fontWeight: AppFontWeights.bold,
//                               ),
//                               Icon(Icons.more_horiz, color: AppColors.closeColor),
//                             ],
//                           ),
//                           Spacing.height(20),
//                           (fHomeController.dashboardData.value?.topSellingProducts
//                                       .isEmpty ??
//                                   true)
//                               ? _buildTopSellingItem(
//                                   rank: '#',
//                                   name: 'Sweet Corn',
//                                   quantity: '5000KG',
//                                   date: 'April 29, 2022',
//                                   image: '',
//                                   isLast: false,
//                                 )
//                               : Column(
//                                   children: List.generate(
//                                     fHomeController.dashboardData.value
//                                             ?.topSellingProducts.length ??
//                                         0,
//                                     (index) {
//                                       return _buildTopSellingItem(
//                                         rank: '#',
//                                         name: 'Sweet Corn',
//                                         quantity: '5000KG',
//                                         date: 'April 29, 2022',
//                                         image: '',
//                                         isLast: index == 3 - 1,
//                                       );
//                                     },
//                                   ),
//                                 ),
//                         ],
//                       ),
//                     ),
//                     Spacing.height(32),
//                     Container(
//                       padding: EdgeInsets.all(16.r),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(16),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   CommonText(
//                                     text: 'Overall sales',
//                                     fontSize: AppDimensions.fontSmall - 1,
//                                     color: AppColors.slateGray,
//                                   ),
//                                   Spacing.height(3),
//                                   Row(
//                                     children: [
//                                       CommonText(
//                                         text: '£56,345.98',
//                                         fontSize: AppDimensions.fontLarge - 1,
//                                         fontWeight: AppFontWeights.bold,
//                                       ),
//                                       Spacing.width(4),
//                                       Container(
//                                         padding: EdgeInsets.symmetric(
//                                           horizontal: 7.w,
//                                           vertical: 3.h,
//                                         ),
//                                         decoration: BoxDecoration(
//                                           color: AppColors.pinkMagenta,
//                                           borderRadius: BorderRadius.circular(12),
//                                         ),
//                                         child: Row(
//                                           children: [
//                                             getSvgImage("chat_image.svg"),
//                                             Spacing.width(2),
//                                             CommonText(
//                                               text: '23,5%',
//                                               color: Colors.white,
//                                               fontSize: AppDimensions.fontSmall - 3,
//                                               fontWeight: AppFontWeights.medium,
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                                Container(
//                                  key: _rangeAnchorKey,
//                                  padding: EdgeInsets.symmetric(
//                                    horizontal: 7.w,
//                                    vertical: 7.h,
//                                  ),
//                                 decoration: BoxDecoration(
//                                   border: Border.all(color: AppColors.borderColor),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Row(
// {{ ... }}
//                                   children: [
//                                     CommonText(
//                                       text: 'Last 7 month',
//                                       fontSize: AppDimensions.fontSmall - 2,
//                                       color: AppColors.buttonColor,
//                                       fontWeight: AppFontWeights.medium,
//                                     ),
//                                     Spacing.width(4),
//                                     Icon(Icons.calendar_month,
//                                         size: 14.sp, color: AppColors.slateGray),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Spacing.height(24),
//                           SizedBox(
//                             height: 200.h,
//                             child: LineChart(
//                               LineChartData(
//                                 gridData: FlGridData(show: false),
//                                 titlesData: FlTitlesData(
//                                   leftTitles: AxisTitles(
//                                     sideTitles: SideTitles(
//                                       showTitles: true,
//                                       reservedSize: 40,
//                                       getTitlesWidget: (value, meta) {
//                                         return Text(
//                                           '${value.toInt()}k',
//                                           style: TextStyle(
//                                             color: Colors.grey[600],
//                                             fontSize: 12,
//                                           ),
//                                         );
//                                       },
//                                     ),
//                                   ),
//                                   bottomTitles: AxisTitles(
//                                     sideTitles: SideTitles(
//                                       showTitles: true,
//                                       getTitlesWidget: (value, meta) {
//                                         const months = [
//                                           'Jan',
//                                           'Feb',
//                                           'Mar',
//                                           'Apr',
//                                           'May',
//                                           'Jun',
//                                           'Jul'
//                                         ];
//                                         if (value.toInt() < months.length) {
//                                           return Text(
//                                             months[value.toInt()],
//                                             style: TextStyle(
//                                               color: Colors.grey[600],
//                                               fontSize: 12,
//                                             ),
//                                           );
//                                         }
//                                         return const Text('');
//                                       },
//                                     ),
//                                   ),
//                                   rightTitles: AxisTitles(
//                                       sideTitles: SideTitles(showTitles: false)),
//                                   topTitles: AxisTitles(
//                                       sideTitles: SideTitles(showTitles: false)),
//                                 ),
//                                 borderData: FlBorderData(show: false),
//                                 lineBarsData: [
//                                   LineChartBarData(
//                                     spots: const [
//                                       FlSpot(0, 45),
//                                       FlSpot(1, 47),
//                                       FlSpot(2, 46),
//                                       FlSpot(3, 52),
//                                       FlSpot(4, 50),
//                                       FlSpot(5, 53),
//                                       FlSpot(6, 52),
//                                     ],
//                                     isCurved: true,
//                                     color: AppColors.pinkMagenta,
//                                     barWidth: 3,
//                                     dotData: FlDotData(show: false),
//                                   ),
//                                   LineChartBarData(
//                                     spots: const [
//                                       FlSpot(0, 48),
//                                       FlSpot(1, 45),
//                                       FlSpot(2, 49),
//                                       FlSpot(3, 47),
//                                       FlSpot(4, 51),
//                                       FlSpot(5, 49),
//                                       FlSpot(6, 50),
//                                     ],
//                                     isCurved: true,
//                                     color: AppColors.goldenYellow,
//                                     barWidth: 3,
//                                     dotData: FlDotData(show: false),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _profileWithStarBadge() {
//     return Stack(
//       clipBehavior: Clip.none,
//       children: [
//         CircleAvatar(
//           radius: 17.r,
//           backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=3'),
//         ),
//         Positioned(
//           bottom: -6,
//           right: 0,
//           left: 0,
//           child: Container(
//             padding: EdgeInsets.all(2.r),
//             decoration: BoxDecoration(
//               color: AppColors.pinkMagenta,
//               shape: BoxShape.circle,
//             ),
//             child: Icon(
//               Icons.star,
//               size: 11,
//               color: Colors.yellow,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildStatCard({
//     required String title,
//     required String value,
//     String? subtitle,
//     required String change,
//     required Color changeColor,
//     required String image,
//     bool isKg = false,
//   }) {
//     return Container(
//       padding: EdgeInsets.all(12.r),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             blurRadius: 10.r,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               getSvgImage(image,
//                   height: 17.h, width: 17.w, color: AppColors.pinkMagenta),
//               Spacing.width(5),
//               CommonText(
//                 text: title,
//                 fontSize: AppDimensions.fontSmall - 2,
//                 fontWeight: AppFontWeights.semiBold,
//               ),
//             ],
//           ),
//           Spacing.height(5),
//           Divider(color: AppColors.borderColor),
//           Spacing.height(10),
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               CommonText(
//                 text: isKg ? value : "£${value}",
//                 fontSize: AppDimensions.fontXLarge,
//                 fontWeight: AppFontWeights.bold,
//               ),
//               if (subtitle != null && subtitle.isNotEmpty) ...[
//                 Spacing.width(4),
//                 Padding(
//                   padding: EdgeInsets.only(bottom: 4.h),
//                   child: CommonText(
//                     text: subtitle,
//                     fontSize: AppDimensions.fontMedium,
//                     fontWeight: AppFontWeights.medium,
//                   ),
//                 ),
//               ],
//             ],
//           ),
//           Spacing.height(10),
//           Row(
//             children: [
//               CommonText(
//                 text: change,
//                 fontSize: AppDimensions.fontSmall - 1,
//                 fontWeight: AppFontWeights.bold,
//                 color: changeColor,
//               ),
//               Spacing.width(3),
//               CommonText(
//                 text: "from last week",
//                 fontSize: AppDimensions.fontSmall - 2,
//                 fontWeight: AppFontWeights.medium,
//                 color: AppColors.slateGray,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTopSellingItem({
//     required String rank,
//     required String name,
//     required String quantity,
//     required String date,
//     required String image,
//     bool isLast = false,
//   }) {
//     return Column(
//       children: [
//         Row(
//           children: [
//             Container(
//               height: 56.h,
//               width: 56.w,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(8.r),
//                 color: Colors.grey[200],
//               ),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(8.r),
//                 child: Image.network(
//                   "https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=300&h=200&fit=crop",
//                   fit: BoxFit.cover,
//                   errorBuilder: (context, error, stackTrace) {
//                     return Container(
//                       color: Colors.grey[300],
//                       child:Icon(Icons.error,color: Colors.red,),
//                     );
//                   },
//                 ),
//               ),
//             ),
//             Spacing.width(16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   CommonText(
//                     text: '$rank $name',
//                     fontSize: AppDimensions.fontXMedium,
//                     fontWeight: AppFontWeights.semiBold,
//                   ),
//                   Spacing.height(8),
//                   Row(
//                     children: [
//                       CommonText(
//                         text: quantity,
//                         fontSize: AppDimensions.fontSmall,
//                         color: AppColors.mediumOrange,
//                         fontWeight: AppFontWeights.semiBold,
//                       ),
//                       Spacing.width(10),
//                       CircleAvatar(
//                         backgroundColor: AppColors.borderColor,
//                         radius: 3.r,
//                       ),
//                       Spacing.width(10),
//                       CommonText(
//                         text: date,
//                         fontSize: AppDimensions.fontSmall,
//                         color: AppColors.slateGray,
//                         fontWeight: AppFontWeights.medium,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//         if (!isLast) ...[
//           Spacing.height(10),
//           Divider(color: Colors.grey[300]),
//           Spacing.height(10),
//         ] else ...[
//           Spacing.height(00),
//         ],
//       ],
//     );
//   }
// }
//
import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/background_container_screen.dart';
import 'package:ege_main_app/farmer/controller/home/farmer_home_controller.dart';
import 'package:ege_main_app/farmer/controller/notification/farmer_notification_controller.dart';
import 'package:ege_main_app/farmer/screen/orders/farmer_orders_screen.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../utils/storage.dart';
import '../login/login_screen.dart';

class FarmerHomeScreen extends StatefulWidget {
  const FarmerHomeScreen({super.key});

  @override
  State<FarmerHomeScreen> createState() => _FarmerHomeScreenState();
}

class _FarmerHomeScreenState extends State<FarmerHomeScreen> {
  final FHomeController fHomeController = Get.put(FHomeController());
  final ProfileController profileController = ProfileController();
  final GlobalKey _rangeAnchorKey = GlobalKey();
  final NotificationController _notificationController = Get.put(NotificationController());


  Future<void> _openRangeMenu([TapDownDetails? details]) async {
    final OverlayState? overlayState = Overlay.maybeOf(context) ?? Navigator.of(context).overlay;
    final RenderBox overlay = overlayState!.context.findRenderObject() as RenderBox;

    RelativeRect position;
    final BuildContext? anchorCtx = _rangeAnchorKey.currentContext;
    if (anchorCtx != null && anchorCtx.findRenderObject() is RenderBox) {
      final RenderBox box = anchorCtx.findRenderObject() as RenderBox;
      final Offset topLeft = box.localToGlobal(Offset.zero);
      final Size size = box.size;
      position = RelativeRect.fromLTRB(topLeft.dx, topLeft.dy + size.height, overlay.size.width - (topLeft.dx + size.width), overlay.size.height - (topLeft.dy + size.height),);
    } else {
      final dx = details?.globalPosition.dx ?? 0;
      final dy = details?.globalPosition.dy ?? 0;
      position = RelativeRect.fromLTRB(dx, dy, overlay.size.width - dx, overlay.size.height - dy,);
    }

    final selected = await showMenu<String>(
      context: context,
      position: position,
      items: fHomeController.rangeLabels.map((label) => PopupMenuItem<String>(value: label, child: Text(label))).toList(),
    );
    if (selected != null) {
      fHomeController.getDashboardData(rangeLabel: selected);
    }
  }

  @override
  void initState() {
    /// N. 30/06
    super.initState();
    // Delay API calls until after build phase to prevent setState during build error
    SchedulerBinding.instance.addPostFrameCallback((_) {
      initData();
      final storedToken = GetStorageData().getStorage(GetStorageData.authToken);
      if(storedToken == null){
        Get.offAll(LoginScreen());
      }
    });
  }

  initData() {
    fHomeController.getDashboardData();
    _notificationController.getNotifications();
    profileController.getProfileData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray,
      appBar: FCommonAppBar(
        shadowColor: AppColors.transparent,
        backgroundColor: AppColors.pinkMagenta,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(
              Icons.menu,
              color: AppColors.backGroundColor,
            ),
            onPressed: () {

              Scaffold.of(context).openDrawer();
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
              child: SafeArea(child: Obx(
                () {
                  if (fHomeController.isLoading.value) {
                    return const DashboardShimmer();
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonText(
                        text: profileController.profileData.value?.firstName.isNotEmpty == true
                            ? 'Hi, ${profileController.profileData.value!.firstName}!'
                            : 'Hi',
                        // text: 'Hi, ${profileController.profileData.value?.firstName}!',
                        // text: 'Hi, Farmer!',
                        fontSize: AppDimensions.fontLarge,
                        fontWeight: FontWeight.bold,
                        color: AppColors.backGroundColor,
                      ),
                      CommonText(
                        text: 'Let’s check your store today',
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.normal,
                        color: AppColors.backGroundColor,
                        // color: AppColors.slateGray,
                      ),
                      Spacing.height(20),
                      Obx(() {
                        final dashboard = fHomeController.dashboardData.value;

                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: _buildStatCard(
                                title: "New Net Income",
                                value: dashboard?.newNetIncome == 0 ? "00" : dashboard?.newNetIncome.toString() ?? "00",
                                subtitle: "",
                                change: dashboard?.netIncomeChange ?? 0.0,
                                changeColor: AppColors.primaryPink,
                                image: "dollar_circle_image.svg",
                              ),
                            ),
                            Spacing.width(15),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  Get.to(() => FarmerOrdersScreen());
                               }, child:_buildStatCard(
                                title: "Total Order",
                                value: fHomeController.dashboardData.value?.totalOrders == 0 ? "00" //"256"
                                    : fHomeController.dashboardData.value?.totalOrders.toString() ?? "00", //"256",
                                subtitle: "", change:dashboard?.ordersChange ?? 0.0, changeColor: AppColors.pinkMagenta,
                                image: "shopping_image.svg"
                              ),
                            )),
                          ],
                        );
                      }),
                      Spacing.height(15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: _buildStatCard(
                              title: "Average Sales",
                              value: fHomeController.dashboardData.value?.avgSales == 0
                                  ? "00" : fHomeController.dashboardData.value?.avgSales.toString() ?? "00",
                              subtitle: "",
                              change: fHomeController.dashboardData.value?.avgSalesChange ?? 0.0,
                              changeColor: AppColors.pinkMagenta,
                              image: "tag_image.svg",
                            ),
                          ),
                          Spacing.width(15),
                          Expanded(
                            child: _buildStatCard(
                                title: "Total Goods Sales",
                                value: fHomeController.dashboardData.value?.totalGoodSales == 0 ? "00"
                                    : fHomeController.dashboardData.value?.totalGoodSales.toString() ?? "00",
                                subtitle: "(in kg)",
                                change: fHomeController.dashboardData.value?.goodSalesChange ?? 0.0,
                                changeColor: AppColors.primaryPink,
                                image: "eye_image.svg",
                                isKg: true),
                          ),
                        ],
                      ),
                      Spacing.height(32),
                      Container(
                        padding: AppDimensions.paddingAllMedium,
                        decoration: BoxDecoration(
                          color: AppColors.backGroundColor,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CommonText(
                                  text: 'Top Selling of The Week',
                                  fontSize: 18, fontWeight: AppFontWeights.bold,
                                ),
                                Icon(Icons.more_horiz, color: AppColors.closeColor),
                              ],
                            ),
                            Spacing.height(20),
                            (fHomeController.dashboardData.value?.topSellingProducts.isEmpty ?? true)
                                ? // _buildTopSellingItem(rank: '#', name: 'Sweet Corn', quantity: '5000KG', date: 'April 29, 2022', image: '', isLast: false,)
                                Center(
                                    child: Padding(
                                      padding:
                                      EdgeInsets.symmetric(vertical: 20.h),
                                      child: NoDataFound(message: "No top selling products found")
                                    ),
                                  )
                                : Column(
                                    children: List.generate(
                                      fHomeController.dashboardData.value?.topSellingProducts.length ?? 0,
                                      (index) {

                                        final product = fHomeController.dashboardData.value!.topSellingProducts[index];
                                        String lastSoldString = product.lastSoldDate;
                                        DateTime lastSold = DateTime.parse(lastSoldString);

                                        String formattedDate = DateFormat('MMMM d, y').format(lastSold);

                                        return _buildTopSellingItem(
                                          rank: '#${index + 1}',
                                          name: product.name,
                                          quantity: '${product.totalQuantity} KG',
                                          date: formattedDate,
                                          image: product.images.isNotEmpty ? product.images.first : '',
                                          isLast: index == (fHomeController.dashboardData.value!.topSellingProducts.length -1),
                                        );
                                      },
                                    ),
                                  ),
                          ],
                        ),
                      ),
                      Spacing.height(32),
                      Container(
                        padding: EdgeInsets.all(16.r),
                        decoration: BoxDecoration(
                          color: AppColors.backGroundColor,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CommonText(
                                      text: 'Overall sales',
                                      fontSize: AppDimensions.fontSmall - 1,
                                      color: AppColors.slateGray,
                                    ),
                                    Spacing.height(3),
                                    Row(
                                      children: [
                                        CommonText(
                                          text: "${fHomeController.dashboardData.value?.overallSalesTotal}",
                                          fontSize: AppDimensions.fontLarge - 1,
                                          fontWeight: AppFontWeights.bold,
                                        ),
                                        Spacing.width(4),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 7.w,
                                            vertical: 3.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.pinkMagenta,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Row(
                                            children: [
                                              getSvgImage("chat_image.svg"),
                                              Spacing.width(2),
                                              CommonText(
                                                text: "${fHomeController.dashboardData.value?.overallSalesChange}",
                                                color: AppColors.backGroundColor,
                                                fontSize:
                                                    AppDimensions.fontSmall - 3,
                                                fontWeight: AppFontWeights.medium,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: _openRangeMenu,
                                  child: Container(
                                    key: _rangeAnchorKey,
                                    padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 7.h,),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: AppColors.borderColor),
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Obx(() => CommonText(
                                              text: fHomeController.selectedRangeLabel.value,
                                              fontSize: AppDimensions.fontSmall - 2,
                                              color: AppColors.buttonColor,
                                              fontWeight: AppFontWeights.medium,
                                            )),
                                        Spacing.width(4),
                                        Icon(Icons.calendar_month, size: 14.sp, color: AppColors.slateGray),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Spacing.height(24),
                            SizedBox(
                              height: 200.h,
                              child: Obx(() {
                                if (fHomeController.monthlySalesSpots.isEmpty) {
                                  return Center(
                                    child: CommonText(
                                        text: "No sales data available"),
                                  );
                                }

                                return LineChart(
                                  LineChartData(
                                    minX: 0,
                                    maxX: (fHomeController.months.length - 1).toDouble(),
                                    minY: 0,
                                    maxY: 60000,
                                    gridData: FlGridData(show: false),
                                    titlesData: FlTitlesData(
                                      leftTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: true,
                                          reservedSize: 40,
                                          interval: 10000,
                                          getTitlesWidget: (value, meta) {
                                            final v = value.toInt();
                                            if (v % 10000 == 0 && v >= 0 && v <= 60000) {
                                              return Text(
                                                '${(v / 1000).toStringAsFixed(0)}k',
                                                style: TextStyle(
                                                    color: Colors.grey[600],
                                                    fontSize: 12),
                                              );
                                            }
                                            return const SizedBox.shrink();
                                          },
                                        ),
                                      ),
                                      bottomTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: true,
                                          interval: fHomeController.selectedRangeLabel.value == "Month" ? 2:1,
                                          getTitlesWidget: (value, meta) {
                                            if (value.toInt() <
                                                fHomeController.months.length) {
                                              return Text(
                                                fHomeController
                                                    .months[value.toInt()],
                                                style: TextStyle(
                                                    color: Colors.grey[600],
                                                    fontSize: 12),
                                              );
                                            }
                                            return const Text('');
                                          },
                                        ),
                                      ),
                                      rightTitles: AxisTitles(
                                          sideTitles:
                                              SideTitles(showTitles: false)),
                                      topTitles: AxisTitles(
                                          sideTitles:
                                              SideTitles(showTitles: false)),
                                    ),
                                    borderData: FlBorderData(show: false),
                                    lineBarsData: [
                                      LineChartBarData(
                                        spots: fHomeController.monthlySalesSpots,
                                        isCurved: true,
                                        color: AppColors.pinkMagenta,
                                        barWidth: 3,
                                        dotData: FlDotData(show: false),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      )
                    ],
                  );
                },
              )),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    String? subtitle,
    required double change,
    required Color changeColor,
    required String image,
    bool isKg = false,
  }) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              getSvgImage(image,
                  height: 17.h, width: 17.w, color: AppColors.pinkMagenta),
              Spacing.width(5),
              CommonText(
                text: title,
                fontSize: AppDimensions.fontSmall - 2,
                fontWeight: AppFontWeights.semiBold,
              ),
            ],
          ),
          Spacing.height(5),
          Divider(color: AppColors.borderColor),
          Spacing.height(10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              CommonText(
                text: isKg
                    ? (double.tryParse(value.toString()) ?? 0.0).toStringAsFixed(2)
                    : "₹${(double.tryParse(value.toString()) ?? 0.0).toStringAsFixed(2)}",
                fontSize: AppDimensions.fontLarge,
                fontWeight: AppFontWeights.bold,
              ),
              if (subtitle != null && subtitle.isNotEmpty) ...[
                Spacing.width(4),
                Padding(
                  padding: EdgeInsets.only(bottom: 4.h),
                  child: CommonText(
                    text: subtitle,
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.medium,
                  ),
                ),
              ],
            ],
          ),
          Spacing.height(10),
          Row(
            children: [
              CommonText(
                text: change.toStringAsFixed(2),
                fontSize: AppDimensions.fontSmall,
                fontWeight: AppFontWeights.bold,
                color: changeColor,
              ),
              Spacing.width(3),
              CommonText(
                text: "from last week",
                fontSize: AppDimensions.fontSmall - 2.sp,
                fontWeight: AppFontWeights.medium,
                color: AppColors.slateGray,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopSellingItem({
    required String rank,
    required String name,
    required String quantity,
    required String date,
    required String image,
    bool isLast = false,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Container(
              height: 56.h,
              width: 56.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: Colors.grey[200],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Image.network(
                  image.isNotEmpty
                      ? image
                      : "https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=300&h=200&fit=crop",
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: Icon(
                        Icons.error,
                        color: Colors.red,
                      ),
                    );
                  },
                ),
              ),
            ),
            Spacing.width(16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: '$rank $name',
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.semiBold,
                  ),
                  Spacing.height(8),
                  Row(
                    children: [
                      CommonText(
                        text: quantity,
                        fontSize: AppDimensions.fontSmall,
                        color: AppColors.mediumOrange,
                        fontWeight: AppFontWeights.semiBold,
                      ),
                      Spacing.width(10),
                      CircleAvatar(
                        backgroundColor: AppColors.borderColor,
                        radius: 3.r,
                      ),
                      Spacing.width(10),
                      CommonText(
                        text: date,
                        fontSize: AppDimensions.fontSmall,
                        color: AppColors.slateGray,
                        fontWeight: AppFontWeights.medium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        if (!isLast) ...[
          Spacing.height(10),
          Divider(color: Colors.grey[300]),
          Spacing.height(10),
        ] else ...[
          Spacing.height(00),
        ],
      ],
    );
  }
}

class DashboardShimmer extends StatefulWidget {
  const DashboardShimmer({super.key});

  @override
  State<DashboardShimmer> createState() => _DashboardShimmerState();
}

class _DashboardShimmerState extends State<DashboardShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _animation = Tween<double>(begin: -1, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header shimmer
            _buildShimmerContainer(
              width: 150.w,
              height: 24.h,
              borderRadius: 4.r,
            ),
            Spacing.height(8),
            _buildShimmerContainer(
              width: 200.w,
              height: 18.h,
              borderRadius: 4.r,
            ),
            Spacing.height(20),

            // Stats cards shimmer
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: _buildStatCardShimmer()),
                Spacing.width(15),
                Expanded(child: _buildStatCardShimmer()),
              ],
            ),
            Spacing.height(15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: _buildStatCardShimmer()),
                Spacing.width(15),
                Expanded(child: _buildStatCardShimmer()),
              ],
            ),
            Spacing.height(32),

            // Top selling shimmer
            _buildTopSellingShimmer(),
            Spacing.height(32),

            // Chart shimmer
            _buildChartShimmer(),
          ],
        );
      },
    );
  }

  Widget _buildShimmerContainer({
    required double width,
    required double height,
    double? borderRadius,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          stops: [
            (_animation.value - 1).clamp(0.0, 1.0),
            _animation.value.clamp(0.0, 1.0),
            (_animation.value + 1).clamp(0.0, 1.0),
          ],
          colors: [
            Colors.grey[300]!,
            Colors.grey[100]!,
            Colors.grey[300]!,
          ],
        ),
      ),
    );
  }

  Widget _buildStatCardShimmer() {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildShimmerContainer(
                width: 17.w,
                height: 17.h,
                borderRadius: 4.r,
              ),
              Spacing.width(5),
              _buildShimmerContainer(
                width: 80.w,
                height: 12.h,
                borderRadius: 4.r,
              ),
            ],
          ),
          Spacing.height(5),
          Divider(color: AppColors.borderColor),
          Spacing.height(10),
          _buildShimmerContainer(
            width: 100.w,
            height: 28.h,
            borderRadius: 4.r,
          ),
          Spacing.height(10),
          Row(
            children: [
              _buildShimmerContainer(
                width: 40.w,
                height: 12.h,
                borderRadius: 4.r,
              ),
              Spacing.width(8),
              _buildShimmerContainer(
                width: 80.w,
                height: 12.h,
                borderRadius: 4.r,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopSellingShimmer() {
    return Container(
      padding: AppDimensions.paddingAllMedium,
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildShimmerContainer(
                width: 160.w,
                height: 18.h,
                borderRadius: 4.r,
              ),
              _buildShimmerContainer(
                width: 24.w,
                height: 24.h,
                borderRadius: 12.r,
              ),
            ],
          ),
          Spacing.height(20),
          ...List.generate(
              3, (index) => _buildTopSellingItemShimmer(index < 2)),
        ],
      ),
    );
  }

  Widget _buildTopSellingItemShimmer(bool showDivider) {
    return Column(
      children: [
        Row(
          children: [
            _buildShimmerContainer(
              width: 56.w,
              height: 56.h,
              borderRadius: 8.r,
            ),
            Spacing.width(16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildShimmerContainer(
                    width: 120.w,
                    height: 16.h,
                    borderRadius: 4.r,
                  ),
                  Spacing.height(8),
                  Row(
                    children: [
                      _buildShimmerContainer(
                        width: 60.w,
                        height: 12.h,
                        borderRadius: 4.r,
                      ),
                      Spacing.width(20),
                      _buildShimmerContainer(
                        width: 80.w,
                        height: 12.h,
                        borderRadius: 4.r,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        if (showDivider) ...[
          Spacing.height(10),
          Divider(color: Colors.grey[300]),
          Spacing.height(10),
        ] else ...[
          Spacing.height(10),
        ],
      ],
    );
  }

  Widget _buildChartShimmer() {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildShimmerContainer(
                    width: 80.w,
                    height: 12.h,
                    borderRadius: 4.r,
                  ),
                  Spacing.height(8),
                  Row(
                    children: [
                      _buildShimmerContainer(
                        width: 100.w,
                        height: 20.h,
                        borderRadius: 4.r,
                      ),
                      Spacing.width(8),
                      _buildShimmerContainer(
                        width: 50.w,
                        height: 20.h,
                        borderRadius: 12.r,
                      ),
                    ],
                  ),
                ],
              ),
              _buildShimmerContainer(
                width: 100.w,
                height: 30.h,
                borderRadius: 8.r,
              ),
            ],
          ),
          Spacing.height(24),
          _buildShimmerContainer(
            width: double.infinity,
            height: 200.h,
            borderRadius: 8.r,
          ),
        ],
      ),
    );
  }
}

// Widget _profileWithStarBadge() {
//   return Stack(
//     clipBehavior: Clip.none,
//     children: [
//       CircleAvatar(
//         radius: 17.r,
//         backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=3'),
//       ),
//       Positioned(
//         bottom: -6,
//         right: 0,
//         left: 0,
//         child: Container(
//           padding: EdgeInsets.all(2.r),
//           decoration: BoxDecoration(
//             color: AppColors.pinkMagenta,
//             shape: BoxShape.circle,
//           ),
//           child: Icon(
//             Icons.star,
//             size: 11,
//             color: Colors.yellow,
//           ),
//         ),
//       ),
//     ],
//   );
// }
