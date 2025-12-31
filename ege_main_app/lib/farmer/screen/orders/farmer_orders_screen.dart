// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/farmer/background_container_screen.dart';
// import 'package:ege_main_app/farmer/controller/order/f_orders_controller.dart';
// import 'package:ege_main_app/farmer/models/order/f_order_stats_model.dart';
// import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
// import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
// import 'package:ege_main_app/farmer/widgets/farmer_order_overview_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// // final List<Map<String, dynamic>> statsData = const [
// //   {
// //     'title': 'New Net Income',
// //     'value': '£8,245.00',
// //     'subtitle': null,
// //     'change': '- 0,5%',
// //     'changeColor': Color(0xffFD6A6A),
// //     'icon': "dollar_circle_image.svg",
// //   },
// //   {
// //     'title': 'Total Order',
// //     'value': '1,256',
// //     'subtitle': null,
// //     'change': '+ 1,0%',
// //     'changeColor': AppColors.pinkMagenta,
// //     'icon': "shopping_image.svg",
// //   },
// //   {
// //     'title': 'Average Sales',
// //     'value': '£431.00',
// //     'subtitle': null,
// //     'change': '+ 1,0%',
// //     'changeColor': AppColors.pinkMagenta,
// //     'icon': "tag_image.svg",
// //   },
// //   {
// //     'title': 'Total Goods Sales',
// //     'value': '456K',
// //     'subtitle': '(in kg)',
// //     'change': '- 25%',
// //     'changeColor': Color(0xffFD6A6A),
// //     'icon': "eye_image.svg",
// //   },
// // ];
// // GridView.builder(
// // itemCount: 4,
// // shrinkWrap: true,
// // physics: NeverScrollableScrollPhysics(),
// // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
// // crossAxisCount: 2,
// // crossAxisSpacing: 16.w,
// // mainAxisSpacing: 16.h,
// // childAspectRatio: 1.1.h,
// // ),
// // itemBuilder: (context, index) {
// // final stat = statsData[index];
// // return _buildStatCard(
// // title: stat['title'],
// // value: stat['value'],
// // subtitle: stat['subtitle'],
// // change: stat['change'],
// // changeColor: stat['changeColor'],
// // image: stat['icon'],
// // );
// // },
// // ),
// // actions: [
// // getSvgImage('mail.svg', color: AppColors.buttonColor),
// // Spacing.width(12),
// // InkWell(
// //   onTap: () {
// //     Get.to(FNotificationsScreen());
// //   },
// //   child: getSvgImage(
// //     'notification.svg',
// //     color: AppColors.buttonColor,
// //     height: 20,
// //     width: 20,
// //   ),
// // ),
// // Spacing.width(12),
// // InkWell(
// //   child: getAssetImage("avatar.png", height: 35, width: 35),
// //   onTap: () {},
// // ),
// // Spacing.width(12),
// // ],
// /// pagination
// // Widget _pagination() {
// //   return Container(
// //     decoration: BoxDecoration(
// //       color: AppColors.backGroundColor,
// //       borderRadius: BorderRadius.circular(12),
// //     ),
// //     child: Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Spacing.height(20),
// //         Column(
// //           children: [
// //             Padding(
// //               padding: AppDimensions.paddingAllMedium,
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Row(
// //                     children: [
// //                       getSvgImage("shopping_image.svg", color: AppColors.closeColor),
// //                       Spacing.width(8),
// //                       CommonText(
// //                         text: 'Orders Overview', fontSize: 18, fontWeight: FontWeight.bold,
// //                       ),
// //                     ],
// //                   ),
// //                   Spacing.height(16),
// //                   Row(
// //                     children: [
// //                       Expanded(
// //                         child: FCustomTextField(
// //                           controller:
// //                           fOrdersController.searchController,
// //                           hintText: 'Search...',
// //                           fillColor: AppColors.gray,
// //                           prefixIcon: Icons.search_sharp,
// //                           fillColorCheck: true,
// //                           focusedPrefixIconColor:
// //                           AppColors.buttonColor,
// //                           focusedBorderColor: Colors.transparent,
// //                           keyboardType: TextInputType.name,
// //                         ),
// //                       ),
// //                       Spacing.width(10),
// //                       Container(
// //                         height: 56.h,
// //                         width: 56.w,
// //                         decoration: BoxDecoration(
// //                           color: AppColors.gray,
// //                           borderRadius: BorderRadius.circular(8),
// //                         ),
// //                         child: Padding(
// //                           padding: const EdgeInsets.all(17.0),
// //                           child: getSvgImage("filter_image.svg",
// //                               color: AppColors.closeColor),
// //                         ),
// //                       )
// //                     ],
// //                   ),
// //                   Spacing.height(16),
// //                   Row(
// //                     children: [
// //                       Expanded(
// //                         child: Container(
// //                           padding: const EdgeInsets.symmetric(
// //                               horizontal: 10, vertical: 16),
// //                           decoration: BoxDecoration(
// //                             color: AppColors.gray,
// //                             borderRadius:
// //                             BorderRadius.circular(8),
// //                           ),
// //                           child: Row(
// //                             children: [
// //                               Icon(
// //                                 Icons.calendar_month,
// //                                 color: AppColors.slateGray,
// //                                 size: 16,
// //                               ),
// //                               Spacing.width(4),
// //                               CommonText(
// //                                 text: "April 11 - April 24",
// //                                 fontSize: 12,
// //                                 fontWeight: AppFontWeights.medium,
// //                                 color: AppColors.slateGray,
// //                               )
// //                             ],
// //                           ),
// //                         ),
// //                       ),
// //                       Spacing.width(16),
// //                       Expanded(
// //                         child: Container(
// //                           padding: const EdgeInsets.symmetric(
// //                               horizontal: 16, vertical: 16),
// //                           decoration: BoxDecoration(
// //                             color: AppColors.gray,
// //                             borderRadius:
// //                             BorderRadius.circular(8),
// //                           ),
// //                           child: Row(
// //                             children: [
// //                               Icon(
// //                                 Icons.save_alt,
// //                                 color: AppColors.slateGray,
// //                                 size: 18,
// //                               ),
// //                               Spacing.width(4),
// //                               CommonText(
// //                                 text: "Download",
// //                                 fontSize:
// //                                 AppDimensions.fontMedium,
// //                                 fontWeight: AppFontWeights.medium,
// //                                 color: AppColors.slateGray,
// //                               )
// //                             ],
// //                           ),
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             Divider(color: AppColors.lightGray),
// //             Padding(
// //               padding: AppDimensions.paddingAllMedium,
// //               child: Row(
// //                 children: [
// //                   Container(
// //                     height: 20.h,
// //                     width: 20.w,
// //                     decoration: BoxDecoration(
// //                       shape: BoxShape.circle,
// //                       border: Border.all(
// //                         color: Color(0xffCBD5E0),
// //                       ),
// //                     ),
// //                   ),
// //                   Spacing.width(16),
// //                   CommonText(
// //                     text: 'Orders',
// //                     color: AppColors.slateGray,
// //                     fontSize: AppDimensions.fontXMedium,
// //                     fontWeight: AppFontWeights.medium,
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             Divider(color: AppColors.lightGray),
// //             Padding(
// //               padding: AppDimensions.paddingAllMedium,
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Row(
// //                     children: [
// //                       Container(
// //                         height: 20.h,
// //                         width: 20.w,
// //                         decoration: BoxDecoration(
// //                           shape: BoxShape.circle,
// //                           border: Border.all(
// //                             color: Color(0xffCBD5E0),
// //                           ),
// //                         ),
// //                       ),
// //                       Spacing.width(16),
// //                       Column(
// //                         crossAxisAlignment:
// //                         CrossAxisAlignment.start,
// //                         children: [
// //                           CommonText(
// //                             text: 'Tomatoes',
// //                             fontSize: AppDimensions.fontMedium,
// //                             fontWeight: AppFontWeights.semiBold,
// //                           ),
// //                           Row(
// //                             children: [
// //                               CommonText(
// //                                 text: '#32568547  ',
// //                                 color: AppColors.slateGray,
// //                                 fontSize:
// //                                 AppDimensions.fontMedium,
// //                                 fontWeight: AppFontWeights.medium,
// //                               ),
// //                               CommonText(
// //                                 text: 'View Barcode',
// //                                 color: AppColors.pinkMagenta,
// //                                 fontSize:
// //                                 AppDimensions.fontMedium,
// //                                 fontWeight: AppFontWeights.medium,
// //                                 decoration:
// //                                 TextDecoration.underline,
// //                                 decorationColor:
// //                                 AppColors.pinkMagenta,
// //                               ),
// //                             ],
// //                           ),
// //                         ],
// //                       ),
// //                     ],
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Price',
// //                     value: '£10.10/kg',
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Stock',
// //                     value: '234kg',
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Total Billing',
// //                     value: '£2,663.40',
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Date',
// //                     value: 'Apr 24, 2025',
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Payment',
// //                     valueCheck: true,
// //                     value: 'Paid',
// //                     valueColor: AppColors.pinkMagenta,
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Status',
// //                     valueCheck: true,
// //                     value: 'Collected',
// //                     valueColor: AppColors.pinkMagenta,
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             Divider(color: AppColors.lightGray),
// //             Padding(
// //               padding: AppDimensions.paddingAllMedium,
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Row(
// //                     children: [
// //                       Container(
// //                         height: 20.h,
// //                         width: 20.w,
// //                         decoration: BoxDecoration(
// //                           shape: BoxShape.circle,
// //                           border: Border.all(
// //                             color: Color(0xffCBD5E0),
// //                           ),
// //                         ),
// //                       ),
// //                       Spacing.width(16),
// //                       Column(
// //                         crossAxisAlignment:
// //                         CrossAxisAlignment.start,
// //                         children: [
// //                           CommonText(
// //                             text: 'Tomatoes',
// //                             fontSize: AppDimensions.fontMedium,
// //                             fontWeight: AppFontWeights.semiBold,
// //                           ),
// //                           Row(
// //                             children: [
// //                               CommonText(
// //                                 text: '#32568547  ',
// //                                 color: AppColors.slateGray,
// //                                 fontSize:
// //                                 AppDimensions.fontMedium,
// //                                 fontWeight: AppFontWeights.medium,
// //                               ),
// //                               CommonText(
// //                                 text: 'View Barcode',
// //                                 color: AppColors.pinkMagenta,
// //                                 fontSize:
// //                                 AppDimensions.fontMedium,
// //                                 fontWeight: AppFontWeights.medium,
// //                                 decoration:
// //                                 TextDecoration.underline,
// //                                 decorationColor:
// //                                 AppColors.pinkMagenta,
// //                               ),
// //                             ],
// //                           ),
// //                         ],
// //                       ),
// //                     ],
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Price',
// //                     value: '£10.10/kg',
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Stock',
// //                     value: '234kg',
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Total Billing',
// //                     value: '£2,663.40',
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Date',
// //                     value: 'Apr 24, 2025',
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Payment',
// //                     valueCheck: true,
// //                     value: 'Paid',
// //                     valueColor: AppColors.pinkMagenta,
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Status',
// //                     valueCheck: true,
// //                     value: 'Will be collected',
// //                     valueColor: AppColors.mediumOrange,
// //                     valueBoxColor: Color(0xffFFF0E6),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             Divider(color: AppColors.lightGray),
// //             Padding(
// //               padding: AppDimensions.paddingAllMedium,
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Row(
// //                     children: [
// //                       Container(
// //                         height: 20.h,
// //                         width: 20.w,
// //                         decoration: BoxDecoration(
// //                           shape: BoxShape.circle,
// //                           border: Border.all(
// //                             color: Color(0xffCBD5E0),
// //                           ),
// //                         ),
// //                       ),
// //                       Spacing.width(16),
// //                       Column(
// //                         crossAxisAlignment:
// //                         CrossAxisAlignment.start,
// //                         children: [
// //                           CommonText(
// //                             text: 'Tomatoes',
// //                             fontSize: AppDimensions.fontMedium,
// //                             fontWeight: AppFontWeights.semiBold,
// //                           ),
// //                           Row(
// //                             children: [
// //                               CommonText(
// //                                 text: '#32568547  ',
// //                                 color: AppColors.slateGray,
// //                                 fontSize:
// //                                 AppDimensions.fontMedium,
// //                                 fontWeight: AppFontWeights.medium,
// //                               ),
// //                               CommonText(
// //                                 text: 'View Barcode',
// //                                 color: AppColors.pinkMagenta,
// //                                 fontSize:
// //                                 AppDimensions.fontMedium,
// //                                 fontWeight: AppFontWeights.medium,
// //                                 decoration:
// //                                 TextDecoration.underline,
// //                                 decorationColor:
// //                                 AppColors.pinkMagenta,
// //                               ),
// //                             ],
// //                           ),
// //                         ],
// //                       ),
// //                     ],
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Price',
// //                     value: '£10.10/kg',
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Stock',
// //                     value: '234kg',
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Total Billing',
// //                     value: '£2,663.40',
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Date',
// //                     value: 'Apr 24, 2025',
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Payment',
// //                     valueCheck: true,
// //                     value: 'Paid',
// //                     valueColor: AppColors.pinkMagenta,
// //                   ),
// //                   Spacing.height(16),
// //                   OrderSummaryRow(
// //                     label: 'Status',
// //                     valueCheck: true,
// //                     value: 'Collected',
// //                     valueColor: AppColors.pinkMagenta,
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             Divider(color: AppColors.lightGray),
// //             Spacing.height(16),
// //             Container(
// //               child: Column(
// //                 children: [
// //                   Row(
// //                     mainAxisAlignment:
// //                     MainAxisAlignment.spaceBetween,
// //                     children: [
// //                       InkWell(
// //                         onTap: () {
// //                           if (fOrdersController.selectedPage >
// //                               1) {
// //                             setState(() {
// //                               fOrdersController.selectedPage--;
// //                             });
// //                           }
// //                         },
// //                         child: Container(
// //                           padding: const EdgeInsets.all(8),
// //                           child: Icon(
// //                             Icons.chevron_left,
// //                             color: Colors.grey[600],
// //                             size: 20,
// //                           ),
// //                         ),
// //                       ),
// //                       const SizedBox(width: 8),
// //                       _buildPageButton(1, false),
// //                       const SizedBox(width: 8),
// //                       _buildPageButton(2, true), // Selected page
// //                       const SizedBox(width: 8),
// //                       _buildPageButton(3, false),
// //                       const SizedBox(width: 8),
// //                       _buildPageButton(4, false),
// //                       const SizedBox(width: 16),
// //                       Text(
// //                         '...',
// //                         style: TextStyle(
// //                           color: Colors.grey[600],
// //                           fontSize: 16,
// //                         ),
// //                       ),
// //                       const SizedBox(width: 16),
// //                       _buildPageButton(50, false),
// //                       const SizedBox(width: 8),
// //                       InkWell(
// //                         onTap: () {
// //                           setState(() {
// //                             fOrdersController.selectedPage++;
// //                           });
// //                         },
// //                         child: Container(
// //                           padding: const EdgeInsets.all(8),
// //                           child: Icon(
// //                             Icons.chevron_right,
// //                             color: Colors.grey[600],
// //                             size: 20,
// //                           ),
// //                         ),
// //                       )
// //                     ],
// //                   ),
// //                   Padding(
// //                     padding: AppDimensions.paddingAllMedium,
// //                     child: Row(
// //                       mainAxisAlignment:
// //                       MainAxisAlignment.spaceBetween,
// //                       children: [
// //                         Text(
// //                           'Show result:',
// //                           style: TextStyle(
// //                             color: Colors.grey[600],
// //                             fontSize: 14,
// //                           ),
// //                         ),
// //                         Container(
// //                           padding: const EdgeInsets.symmetric(
// //                               horizontal: 12, vertical: 8),
// //                           decoration: BoxDecoration(
// //                             color: AppColors.backGroundColor,
// //                             border: Border.all(
// //                                 color: Colors.grey[300]!),
// //                             borderRadius:
// //                             BorderRadius.circular(4),
// //                           ),
// //                           child: DropdownButtonHideUnderline(
// //                               child: Obx(
// //                                     () {
// //                                   return DropdownButton<int>(
// //                                     value: fOrdersController
// //                                         .showResultCount.value,
// //                                     isDense: true,
// //                                     icon: Icon(
// //                                       Icons.keyboard_arrow_down,
// //                                       color: Colors.grey[600],
// //                                       size: 18,
// //                                     ),
// //                                     style: const TextStyle(
// //                                       color: Colors.black,
// //                                       fontSize: 14,
// //                                     ),
// //                                     items: [4, 8, 12, 16, 20]
// //                                         .map((int value) {
// //                                       return DropdownMenuItem<int>(
// //                                         value: value,
// //                                         child: Text(value.toString()),
// //                                       );
// //                                     }).toList(),
// //                                     onChanged: (int? newValue) {
// //                                       setState(() {
// //                                         fOrdersController
// //                                             .showResultCount
// //                                             .value = newValue!;
// //                                       });
// //                                     },
// //                                   );
// //                                 },
// //                               )),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ],
// //     ),
// //   );
// // }
//
// class OrdersScreen extends StatefulWidget {
//   const OrdersScreen({super.key});
//
//   @override
//   State<OrdersScreen> createState() => _OrdersScreenState();
// }
//
// class _OrdersScreenState extends State<OrdersScreen> {
//     final FOrdersController fOrdersController = Get.put(FOrdersController());
//
//     final List<Map<String, dynamic>> dummyOrders = List.generate(
//       50, (index) => {
//       "name": "Tomatoes",
//       "id": "#32${50000 + index}",
//       "price": "£10.${index}/kg",
//       "stock": "${200 + index}kg",
//       "billing": "£${2000 + index * 10}.00",
//       "date": "Apr ${10 + (index % 20)}, 2025",
//       "payment": index % 2 == 0 ? "Paid" : "Pending",
//       "status": index % 3 == 0 ? "Collected" : "Will be collected",
//     },
//     );
//     String selectedTimeFilter = 'All Time';
//
//     @override
//     Widget build(BuildContext context) {
//       return Scaffold(
//         backgroundColor: AppColors.gray,
//         appBar: FCommonAppBar(
//           shadowColor: AppColors.transparent,
//           backgroundColor: AppColors.pinkMagenta,
//           leading: Builder(
//             builder: (context) => IconButton(
//               icon: Icon(
//                 Icons.menu,
//                 color: AppColors.backGroundColor,
//               ),
//               onPressed: () {
//                 Scaffold.of(context).openDrawer();
//               },
//             ),
//           ),
//           title: '',
//
//         ),
//         drawer: CommonDrawer(),
//         body: Obx(() {
//
//           final stats = fOrdersController.farmerOrderStats.value?.data;
//
//           if (stats == null) {
//             return CommonLoader();
//           }
//
//           return BackgroundContainer(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: AppDimensions.paddingAllMedium,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CommonText(text: 'Orders', fontSize: AppDimensions.fontLarge, fontWeight: AppFontWeights.bold, color: AppColors.backGroundColor),
//                     Spacing.height(20),
//                     _moreActions(),
//                     Spacing.height(20),
//                     _orderStatistics(stats),
//                     Spacing.height(20),
//                     _earningOverview(),
//                     Spacing.height(20),
//                     Container(
//                       decoration: BoxDecoration(
//                         color: AppColors.backGroundColor,
//                         borderRadius: BorderRadius.circular(12.r),
//                       ),
//                       child: Padding(
//                         padding:EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium.w),
//                         child: Column(
//                           children: [
//                             Spacing.height(16),
//                             Row(
//                               children: [
//                                 Expanded(
//                                   child: FCustomTextField(
//                                     controller:
//                                     fOrdersController.searchController,
//                                     hintText: 'Search...',
//                                     fillColor: AppColors.gray,
//                                     prefixIcon: Icons.search_sharp,
//                                     fillColorCheck: true,
//                                     focusedPrefixIconColor:
//                                     AppColors.buttonColor,
//                                     focusedBorderColor: Colors.transparent,
//                                     keyboardType: TextInputType.name,
//                                   ),
//                                 ),
//                                 Spacing.width(10),
//                                 Container(
//                                   height: 56.h,
//                                   width: 56.w,
//                                   decoration: BoxDecoration(
//                                     color: AppColors.gray,
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   child: Padding(
//                                     padding: const EdgeInsets.all(17.0),
//                                     child: getSvgImage("filter_image.svg",
//                                         color: AppColors.closeColor),
//                                   ),
//                                 )
//                               ],
//                             ),
//                             Spacing.height(16),
//                             Container(
//                               width: double.infinity,
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 16, vertical: 4),
//                               decoration: BoxDecoration(
//                                 color: AppColors.gray,
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: DropdownButtonHideUnderline(
//                                 child: DropdownButton<String>(
//                                   value: selectedTimeFilter,
//                                   icon: const Icon(Icons.keyboard_arrow_down),
//                                   items: [
//                                     'All Time',
//                                     'Last 7 Days',
//                                     'Last 30 Days',
//                                     'Last 3 Months'
//                                   ].map((String value) {
//                                     return DropdownMenuItem<String>(
//                                       value: value,
//                                       child: Text(value),
//                                     );
//                                   }).toList(),
//                                   onChanged: (String? newValue) {
//                                     setState(() {
//                                       selectedTimeFilter = newValue!;
//                                     });
//                                   },
//                                 ),
//                               ),
//                             ),
//                             Spacing.height(8),
//                             Divider(color: AppColors.lightGray),
//                             Spacing.height(8),
//                             _ordersOverview(),
//                           ],
//                         ),
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },),
//       );
//     }
//
//     Widget _ordersOverview() {
//       return OrdersOverview(orders: dummyOrders);
//     }
//
//     Widget _moreActions() {
//       return  Row(
//           children: [
//             Container(
//                 padding: EdgeInsets.symmetric(vertical: 12.h),
//                 decoration: BoxDecoration(color: AppColors.backGroundColor, borderRadius: BorderRadius.circular(8.r),),
//                 child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Spacing.width(8),
//                       CommonText(text: "More actions", fontSize: AppDimensions.fontMedium, fontWeight: AppFontWeights.medium, color: AppColors.slateGray),
//                       Spacing.width(5),
//                       Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.slateGray, size: 16.sp),
//                       Spacing.width(8),
//                     ]
//                 )
//             ),
//             Spacer(),
//             Container(
//                 padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
//                 decoration: BoxDecoration(color: AppColors.backGroundColor, borderRadius: BorderRadius.circular(10.r),),
//                 child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(Icons.navigate_before, color: AppColors.slateGray, size: 25.sp),
//                       Spacing.width(5),
//                       Container(width: 2.w, height: 25.sp, color: AppColors.lightGray),
//                       Spacing.width(5),
//                       Icon(Icons.navigate_next, color: AppColors.pinkMagenta, size: 25.sp),
//                     ]
//                 )
//             )
//           ]
//       );
//     }
//
//   Widget _orderStatistics(FarmerOrderStatsData stats) {
//       return Column(
//         children: [
//           Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(child: _buildStatCard(title: "Total Order", value: "${stats.totalOrders}", subtitle: "", change: "- 0,5%", changeColor: AppColors.primaryPink)),
//                 Spacing.width(15),
//                 Expanded(child: _buildStatCard(title: "New Order Collections", value: "3", subtitle: "", change: '+ 1,0%', changeColor: AppColors.pinkMagenta))
//               ]
//           ),
//           Spacing.height(15),
//           Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(child: _buildStatCard(title: "Completed Orders", value: "${stats.completedOrders}", subtitle: "", change: "+ 1,0%", changeColor: AppColors.pinkMagenta)),
//                 Spacing.width(15),
//                 Expanded(child: _buildStatCard(title: "Cancel Orders", value: "${stats.cancelledOrders}", subtitle: "", change: '- 25%', changeColor: AppColors.primaryPink))
//               ]
//           ),
//         ],
//       );
//     }
//
//   Widget _earningOverview(){
//     return Container(
//       padding: EdgeInsets.all(16.r),
//       decoration: BoxDecoration(color: AppColors.backGroundColor, borderRadius: BorderRadius.circular(16)),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Spacing.height(10),
//           Row(
//             children: [
//               getSvgImage("chart_icon.svg", height: 24.h, width: 24.w),
//               Spacing.width(12),
//               CommonText(text: 'Earning Overview', fontSize: AppDimensions.fontXMedium + 2, color: AppColors.buttonColor, fontWeight: AppFontWeights.bold,),
//               Spacer(),
//               getSvgImage("refresh_icon.svg", height: 24.h, width: 24.w),
//             ],
//           ),
//           Spacing.height(8),
//           Divider(color: AppColors.lightGray),
//           Spacing.height(8),
//           Container(
//             padding: EdgeInsets.all(16.r),
//             decoration: BoxDecoration(color: AppColors.backGroundColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.borderColor)),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       CommonText(text: 'Statistics', fontSize: AppDimensions.fontMedium, color: AppColors.buttonColor, fontWeight: AppFontWeights.bold,),
//                       Container(
//                           padding: EdgeInsets.symmetric(
//                             horizontal: 8.w,
//                             vertical: 8.h,
//                           ),
//                           decoration: BoxDecoration(color: AppColors.gray, borderRadius: BorderRadius.circular(8),),
//                           child: Row(
//                               children: [
//                                 CommonText(text: 'All time', fontSize: AppDimensions.fontSmall, fontWeight: AppFontWeights.medium,),
//                                 Spacing.width(4),
//                                 Icon(Icons.keyboard_arrow_down_rounded, size: 18.sp, color: AppColors.slateGray),
//                               ]
//                           )
//                       )
//                     ]
//                 ),
//                 Spacing.height(24),
//                 SizedBox(
//                   height: 200.h,
//                   child: LineChart(
//                     LineChartData(
//                       gridData: FlGridData(show: false),
//                       titlesData: FlTitlesData(
//                         leftTitles: AxisTitles(
//                           sideTitles: SideTitles(
//                             showTitles: true,
//                             reservedSize: 40,
//                             getTitlesWidget: (value, meta) {
//                               return Text(
//                                 '${value.toInt()}k',
//                                 style: TextStyle(
//                                   color: Colors.grey[600],
//                                   fontSize: 12,
//                                 ),
//                               );
//                             },
//                           ),
//                         ),
//                         bottomTitles: AxisTitles(
//                           sideTitles: SideTitles(
//                             showTitles: true,
//                             getTitlesWidget: (value, meta) {
//                               const months = [
//                                 'Jan',
//                                 'Feb',
//                                 'Mar',
//                                 'Apr',
//                                 'May',
//                                 'Jun',
//                                 'Jul'
//                               ];
//                               if (value.toInt() < months.length) {
//                                 return Text(
//                                   months[value.toInt()],
//                                   style: TextStyle(
//                                     color: Colors.grey[600],
//                                     fontSize: 12,
//                                   ),
//                                 );
//                               }
//                               return const Text('');
//                             },
//                           ),
//                         ),
//                         rightTitles: AxisTitles(
//                             sideTitles:
//                             SideTitles(showTitles: false)),
//                         topTitles: AxisTitles(
//                             sideTitles:
//                             SideTitles(showTitles: false)),
//                       ),
//                       borderData: FlBorderData(show: false),
//                       lineBarsData: [
//                         LineChartBarData(
//                           spots: const [
//                             FlSpot(0, 45),
//                             FlSpot(1, 47),
//                             FlSpot(2, 46),
//                             FlSpot(3, 52),
//                             FlSpot(4, 50),
//                             FlSpot(5, 53),
//                             FlSpot(6, 52),
//                           ],
//                           isCurved: true,
//                           color:
//                           AppColors.pinkMagenta, //Colors.green,
//                           barWidth: 3,
//                           dotData: FlDotData(show: false),
//                         ),
//                         LineChartBarData(
//                           spots: const [
//                             FlSpot(0, 48),
//                             FlSpot(1, 45),
//                             FlSpot(2, 49),
//                             FlSpot(3, 47),
//                             FlSpot(4, 51),
//                             FlSpot(5, 49),
//                             FlSpot(6, 50),
//                           ],
//                           isCurved: true,
//                           color: Colors.orange,
//                           barWidth: 3,
//                           dotData: FlDotData(show: false),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 24),
//           _buildInfoCard(color: AppColors.pinkMagenta, title: 'Total orders', value: '128', subtitle: 'Last order: April 20, 2022', textColor: AppColors.backGroundColor,),
//           SizedBox(height: 16),
//           _buildInfoCard(title: 'Lifetime spent', value: '£45,289.00', subtitle: '+12.0% from last month', valueColor: Colors.black, subtitleColor: AppColors.pinkMagenta, //Colors.green,
//           ),
//           SizedBox(height: 16),
//           _buildInfoCard(title: 'Average orders', value: '£689.00', subtitle: '+12.0% from last month', valueColor: Colors.black, subtitleColor: AppColors.pinkMagenta, //Colors.green,
//           ),
//         ],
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
//   }) {
//     return Container(
//       padding: EdgeInsets.all(12.r),
//       decoration: BoxDecoration(
//         color: AppColors.backGroundColor,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           CommonText(
//             text: title,
//             fontSize: AppDimensions.fontSmall,
//             fontWeight: AppFontWeights.bold,
//             overflow: TextOverflow.ellipsis,
//           ),
//           // Spacing.height(5),
//           Divider(color: AppColors.borderColor),
//           Spacing.height(5),
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               CommonText(
//                 text: value,
//                 fontSize: AppDimensions.fontXLarge,
//                 fontWeight: AppFontWeights.bold,
//               ),
//               if (subtitle != null) ...[
//                 Spacing.width(4),
//                 Padding(
//                   padding: EdgeInsets.only(bottom: 4.0.h),
//                   child: CommonText(
//                     text: subtitle,
//                     fontSize: AppDimensions.fontMedium,
//                     fontWeight: AppFontWeights.medium,
//                   ),
//                 ),
//               ],
//             ],
//           ),
//           Spacing.height(0),
//           Row(
//             children: [
//               CommonText(
//                 text: change,
//                 fontSize: AppDimensions.fontSmall,
//                 fontWeight: AppFontWeights.bold,
//                 color: changeColor,
//               ),
//               Spacing.width(3),
//               Expanded(
//                 child: CommonText(
//                   text: "from last week",
//                   fontSize: AppDimensions.fontSmall,
//                   fontWeight: AppFontWeights.medium,
//                   color: AppColors.slateGray,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildInfoCard({
//     Color? color,
//     required String title,
//     required String value,
//     required String subtitle,
//     Color textColor = Colors.black,
//     Color? valueColor,
//     Color? subtitleColor,
//   }) {
//     return Container(
//       padding: EdgeInsets.all(16.r),
//       width: double.infinity,
//       decoration: BoxDecoration(
//           color: color ?? AppColors.backGroundColor,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: AppColors.borderColor)),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Text(title,
//                   style: TextStyle(
//                     color: textColor,
//                     fontSize: 13,
//                     fontWeight: FontWeight.bold,
//                   )),
//               Spacer(),
//               getSvgImage("alert-circle.svg",
//                   color: AppColors.closeColor, height: 20, width: 20),
//             ],
//           ),
//           SizedBox(height: 8),
//           Text(value,
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: valueColor ?? textColor,
//               )),
//           SizedBox(height: 4),
//           Text(subtitle,
//               style: TextStyle(
//                 fontSize: 14,
//                 color: subtitleColor ?? textColor.withOpacity(0.8),
//               )),
//         ],
//       ),
//     );
//   }
// }
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/background_container_screen.dart';
import 'package:ege_main_app/farmer/controller/order/f_orders_controller.dart';
import 'package:ege_main_app/farmer/models/order/f_order_stats_model.dart';
import 'package:ege_main_app/farmer/screen/product_details/farmer_product_order_details_dialog.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/farmer/widgets/farmer_order_overview_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
// final List<Map<String, dynamic>> statsData = const [
//   {
//     'title': 'New Net Income',
//     'value': '£8,245.00',
//     'subtitle': null,
//     'change': '- 0,5%',
//     'changeColor': Color(0xffFD6A6A),
//     'icon': "dollar_circle_image.svg",
//   },
//   {
//     'title': 'Total Order',
//     'value': '1,256',
//     'subtitle': null,
//     'change': '+ 1,0%',
//     'changeColor': AppColors.pinkMagenta,
//     'icon': "shopping_image.svg",
//   },
//   {
//     'title': 'Average Sales',
//     'value': '£431.00',
//     'subtitle': null,
//     'change': '+ 1,0%',
//     'changeColor': AppColors.pinkMagenta,
//     'icon': "tag_image.svg",
//   },
//   {
//     'title': 'Total Goods Sales',
//     'value': '456K',
//     'subtitle': '(in kg)',
//     'change': '- 25%',
//     'changeColor': Color(0xffFD6A6A),
//     'icon': "eye_image.svg",
//   },
// ];
// GridView.builder(
// itemCount: 4,
// shrinkWrap: true,
// physics: NeverScrollableScrollPhysics(),
// gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
// crossAxisCount: 2,
// crossAxisSpacing: 16.w,
// mainAxisSpacing: 16.h,
// childAspectRatio: 1.1.h,
// ),
// itemBuilder: (context, index) {
// final stat = statsData[index];
// return _buildStatCard(
// title: stat['title'],
// value: stat['value'],
// subtitle: stat['subtitle'],
// change: stat['change'],
// changeColor: stat['changeColor'],
// image: stat['icon'],
// );
// },
// ),
// actions: [
// getSvgImage('mail.svg', color: AppColors.buttonColor),
// Spacing.width(12),
// InkWell(
//   onTap: () {
//     Get.to(FNotificationsScreen());
//   },
//   child: getSvgImage(
//     'notification.svg',
//     color: AppColors.buttonColor,
//     height: 20,
//     width: 20,
//   ),
// ),
// Spacing.width(12),
// InkWell(
//   child: getAssetImage("avatar.png", height: 35, width: 35),
//   onTap: () {},
// ),
// Spacing.width(12),
// ],
/// pagination
// Widget _pagination() {
//   return Container(
//     decoration: BoxDecoration(
//       color: AppColors.backGroundColor,
//       borderRadius: BorderRadius.circular(12),
//     ),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Spacing.height(20),
//         Column(
//           children: [
//             Padding(
//               padding: AppDimensions.paddingAllMedium,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       getSvgImage("shopping_image.svg", color: AppColors.closeColor),
//                       Spacing.width(8),
//                       CommonText(
//                         text: 'Orders Overview', fontSize: 18, fontWeight: FontWeight.bold,
//                       ),
//                     ],
//                   ),
//                   Spacing.height(16),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: FCustomTextField(
//                           controller:
//                           fOrdersController.searchController,
//                           hintText: 'Search...',
//                           fillColor: AppColors.gray,
//                           prefixIcon: Icons.search_sharp,
//                           fillColorCheck: true,
//                           focusedPrefixIconColor:
//                           AppColors.buttonColor,
//                           focusedBorderColor: Colors.transparent,
//                           keyboardType: TextInputType.name,
//                         ),
//                       ),
//                       Spacing.width(10),
//                       Container(
//                         height: 56.h,
//                         width: 56.w,
//                         decoration: BoxDecoration(
//                           color: AppColors.gray,
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Padding(
//                           padding: const EdgeInsets.all(17.0),
//                           child: getSvgImage("filter_image.svg",
//                               color: AppColors.closeColor),
//                         ),
//                       )
//                     ],
//                   ),
//                   Spacing.height(16),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 16),
//                           decoration: BoxDecoration(
//                             color: AppColors.gray,
//                             borderRadius:
//                             BorderRadius.circular(8),
//                           ),
//                           child: Row(
//                             children: [
//                               Icon(
//                                 Icons.calendar_month,
//                                 color: AppColors.slateGray,
//                                 size: 16,
//                               ),
//                               Spacing.width(4),
//                               CommonText(
//                                 text: "April 11 - April 24",
//                                 fontSize: 12,
//                                 fontWeight: AppFontWeights.medium,
//                                 color: AppColors.slateGray,
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                       Spacing.width(16),
//                       Expanded(
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 16, vertical: 16),
//                           decoration: BoxDecoration(
//                             color: AppColors.gray,
//                             borderRadius:
//                             BorderRadius.circular(8),
//                           ),
//                           child: Row(
//                             children: [
//                               Icon(
//                                 Icons.save_alt,
//                                 color: AppColors.slateGray,
//                                 size: 18,
//                               ),
//                               Spacing.width(4),
//                               CommonText(
//                                 text: "Download",
//                                 fontSize:
//                                 AppDimensions.fontMedium,
//                                 fontWeight: AppFontWeights.medium,
//                                 color: AppColors.slateGray,
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Divider(color: AppColors.lightGray),
//             Padding(
//               padding: AppDimensions.paddingAllMedium,
//               child: Row(
//                 children: [
//                   Container(
//                     height: 20.h,
//                     width: 20.w,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(
//                         color: Color(0xffCBD5E0),
//                       ),
//                     ),
//                   ),
//                   Spacing.width(16),
//                   CommonText(
//                     text: 'Orders',
//                     color: AppColors.slateGray,
//                     fontSize: AppDimensions.fontXMedium,
//                     fontWeight: AppFontWeights.medium,
//                   ),
//                 ],
//               ),
//             ),
//             Divider(color: AppColors.lightGray),
//             Padding(
//               padding: AppDimensions.paddingAllMedium,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Container(
//                         height: 20.h,
//                         width: 20.w,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                             color: Color(0xffCBD5E0),
//                           ),
//                         ),
//                       ),
//                       Spacing.width(16),
//                       Column(
//                         crossAxisAlignment:
//                         CrossAxisAlignment.start,
//                         children: [
//                           CommonText(
//                             text: 'Tomatoes',
//                             fontSize: AppDimensions.fontMedium,
//                             fontWeight: AppFontWeights.semiBold,
//                           ),
//                           Row(
//                             children: [
//                               CommonText(
//                                 text: '#32568547  ',
//                                 color: AppColors.slateGray,
//                                 fontSize:
//                                 AppDimensions.fontMedium,
//                                 fontWeight: AppFontWeights.medium,
//                               ),
//                               CommonText(
//                                 text: 'View Barcode',
//                                 color: AppColors.pinkMagenta,
//                                 fontSize:
//                                 AppDimensions.fontMedium,
//                                 fontWeight: AppFontWeights.medium,
//                                 decoration:
//                                 TextDecoration.underline,
//                                 decorationColor:
//                                 AppColors.pinkMagenta,
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Price',
//                     value: '£10.10/kg',
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Stock',
//                     value: '234kg',
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Total Billing',
//                     value: '£2,663.40',
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Date',
//                     value: 'Apr 24, 2025',
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Payment',
//                     valueCheck: true,
//                     value: 'Paid',
//                     valueColor: AppColors.pinkMagenta,
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Status',
//                     valueCheck: true,
//                     value: 'Collected',
//                     valueColor: AppColors.pinkMagenta,
//                   ),
//                 ],
//               ),
//             ),
//             Divider(color: AppColors.lightGray),
//             Padding(
//               padding: AppDimensions.paddingAllMedium,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Container(
//                         height: 20.h,
//                         width: 20.w,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                             color: Color(0xffCBD5E0),
//                           ),
//                         ),
//                       ),
//                       Spacing.width(16),
//                       Column(
//                         crossAxisAlignment:
//                         CrossAxisAlignment.start,
//                         children: [
//                           CommonText(
//                             text: 'Tomatoes',
//                             fontSize: AppDimensions.fontMedium,
//                             fontWeight: AppFontWeights.semiBold,
//                           ),
//                           Row(
//                             children: [
//                               CommonText(
//                                 text: '#32568547  ',
//                                 color: AppColors.slateGray,
//                                 fontSize:
//                                 AppDimensions.fontMedium,
//                                 fontWeight: AppFontWeights.medium,
//                               ),
//                               CommonText(
//                                 text: 'View Barcode',
//                                 color: AppColors.pinkMagenta,
//                                 fontSize:
//                                 AppDimensions.fontMedium,
//                                 fontWeight: AppFontWeights.medium,
//                                 decoration:
//                                 TextDecoration.underline,
//                                 decorationColor:
//                                 AppColors.pinkMagenta,
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Price',
//                     value: '£10.10/kg',
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Stock',
//                     value: '234kg',
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Total Billing',
//                     value: '£2,663.40',
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Date',
//                     value: 'Apr 24, 2025',
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Payment',
//                     valueCheck: true,
//                     value: 'Paid',
//                     valueColor: AppColors.pinkMagenta,
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Status',
//                     valueCheck: true,
//                     value: 'Will be collected',
//                     valueColor: AppColors.mediumOrange,
//                     valueBoxColor: Color(0xffFFF0E6),
//                   ),
//                 ],
//               ),
//             ),
//             Divider(color: AppColors.lightGray),
//             Padding(
//               padding: AppDimensions.paddingAllMedium,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Container(
//                         height: 20.h,
//                         width: 20.w,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                             color: Color(0xffCBD5E0),
//                           ),
//                         ),
//                       ),
//                       Spacing.width(16),
//                       Column(
//                         crossAxisAlignment:
//                         CrossAxisAlignment.start,
//                         children: [
//                           CommonText(
//                             text: 'Tomatoes',
//                             fontSize: AppDimensions.fontMedium,
//                             fontWeight: AppFontWeights.semiBold,
//                           ),
//                           Row(
//                             children: [
//                               CommonText(
//                                 text: '#32568547  ',
//                                 color: AppColors.slateGray,
//                                 fontSize:
//                                 AppDimensions.fontMedium,
//                                 fontWeight: AppFontWeights.medium,
//                               ),
//                               CommonText(
//                                 text: 'View Barcode',
//                                 color: AppColors.pinkMagenta,
//                                 fontSize:
//                                 AppDimensions.fontMedium,
//                                 fontWeight: AppFontWeights.medium,
//                                 decoration:
//                                 TextDecoration.underline,
//                                 decorationColor:
//                                 AppColors.pinkMagenta,
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Price',
//                     value: '£10.10/kg',
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Stock',
//                     value: '234kg',
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Total Billing',
//                     value: '£2,663.40',
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Date',
//                     value: 'Apr 24, 2025',
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Payment',
//                     valueCheck: true,
//                     value: 'Paid',
//                     valueColor: AppColors.pinkMagenta,
//                   ),
//                   Spacing.height(16),
//                   OrderSummaryRow(
//                     label: 'Status',
//                     valueCheck: true,
//                     value: 'Collected',
//                     valueColor: AppColors.pinkMagenta,
//                   ),
//                 ],
//               ),
//             ),
//             Divider(color: AppColors.lightGray),
//             Spacing.height(16),
//             Container(
//               child: Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment:
//                     MainAxisAlignment.spaceBetween,
//                     children: [
//                       InkWell(
//                         onTap: () {
//                           if (fOrdersController.selectedPage >
//                               1) {
//                             setState(() {
//                               fOrdersController.selectedPage--;
//                             });
//                           }
//                         },
//                         child: Container(
//                           padding: const EdgeInsets.all(8),
//                           child: Icon(
//                             Icons.chevron_left,
//                             color: Colors.grey[600],
//                             size: 20,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 8),
//                       _buildPageButton(1, false),
//                       const SizedBox(width: 8),
//                       _buildPageButton(2, true), // Selected page
//                       const SizedBox(width: 8),
//                       _buildPageButton(3, false),
//                       const SizedBox(width: 8),
//                       _buildPageButton(4, false),
//                       const SizedBox(width: 16),
//                       Text(
//                         '...',
//                         style: TextStyle(
//                           color: Colors.grey[600],
//                           fontSize: 16,
//                         ),
//                       ),
//                       const SizedBox(width: 16),
//                       _buildPageButton(50, false),
//                       const SizedBox(width: 8),
//                       InkWell(
//                         onTap: () {
//                           setState(() {
//                             fOrdersController.selectedPage++;
//                           });
//                         },
//                         child: Container(
//                           padding: const EdgeInsets.all(8),
//                           child: Icon(
//                             Icons.chevron_right,
//                             color: Colors.grey[600],
//                             size: 20,
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                   Padding(
//                     padding: AppDimensions.paddingAllMedium,
//                     child: Row(
//                       mainAxisAlignment:
//                       MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           'Show result:',
//                           style: TextStyle(
//                             color: Colors.grey[600],
//                             fontSize: 14,
//                           ),
//                         ),
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 12, vertical: 8),
//                           decoration: BoxDecoration(
//                             color: AppColors.backGroundColor,
//                             border: Border.all(
//                                 color: Colors.grey[300]!),
//                             borderRadius:
//                             BorderRadius.circular(4),
//                           ),
//                           child: DropdownButtonHideUnderline(
//                               child: Obx(
//                                     () {
//                                   return DropdownButton<int>(
//                                     value: fOrdersController
//                                         .showResultCount.value,
//                                     isDense: true,
//                                     icon: Icon(
//                                       Icons.keyboard_arrow_down,
//                                       color: Colors.grey[600],
//                                       size: 18,
//                                     ),
//                                     style: const TextStyle(
//                                       color: Colors.black,
//                                       fontSize: 14,
//                                     ),
//                                     items: [4, 8, 12, 16, 20]
//                                         .map((int value) {
//                                       return DropdownMenuItem<int>(
//                                         value: value,
//                                         child: Text(value.toString()),
//                                       );
//                                     }).toList(),
//                                     onChanged: (int? newValue) {
//                                       setState(() {
//                                         fOrdersController
//                                             .showResultCount
//                                             .value = newValue!;
//                                       });
//                                     },
//                                   );
//                                 },
//                               )),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ],
//     ),
//   );
// }

class FarmerOrdersScreen extends StatefulWidget {
  const FarmerOrdersScreen({super.key});

  @override
  State<FarmerOrdersScreen> createState() => _FarmerOrdersScreenState();
}

class _FarmerOrdersScreenState extends State<FarmerOrdersScreen> {
  final FOrdersController fOrdersController = Get.put(FOrdersController());

  // final List<Map<String, dynamic>> dummyOrders = List.generate(
  //   50,
  //   (index) => {
  //     "name": "Tomatoes",
  //     "id": "#32${50000 + index}",
  //     "price": "₹10.$index/kg",
  //     "stock": "${200 + index}kg",
  //     "billing": "₹${2000 + index * 10}.00",
  //     "date": "Apr ${10 + (index % 20)}, 2025",
  //     "payment": index % 2 == 0 ? "Paid" : "Pending",
  //     "status": index % 3 == 0 ? "Collected" : "Will be collected",
  //   },
  // );
  String selectedTimeFilter = 'All Time';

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
      drawer: CommonDrawer(),
      body: Obx(
        () {
          final stats = fOrdersController.farmerOrderStats.value?.data;

          if (stats == null) {
            return CommonLoader();
          }

          return BackgroundContainer(
            child: SingleChildScrollView(
              child: Padding(
                padding: AppDimensions.paddingAllMedium,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                        text: 'Order Details',
                        fontSize: AppDimensions.fontLarge,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.backGroundColor),
                    Spacing.height(20),
                    _moreActions(),
                    Spacing.height(20),
                    _orderStatistics(stats),
                    Spacing.height(20),
                    _earningOverview(stats),
                    Spacing.height(20),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.backGroundColor,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: AppDimensions.paddingMedium.w),
                        child: Column(
                          children: [
                            Spacing.height(16),
                            Row(
                              children: [
                                Expanded(
                                  child: FCustomTextField(
                                    controller:
                                        fOrdersController.searchController,
                                    hintText: AppTexts.searchDot,
                                    fillColor: AppColors.gray,
                                    prefixIcon: Icons.search_sharp,
                                    fillColorCheck: true,
                                    focusedPrefixIconColor:
                                        AppColors.buttonColor,
                                    focusedBorderColor: Colors.transparent,
                                    keyboardType: TextInputType.name,
                                  ),
                                ),
                                Spacing.width(10),
                                Container(
                                  height: 56.h,
                                  width: 56.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.gray,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(17.0),
                                    child: getSvgImage(ImagePath.filterImageSvg,
                                        color: AppColors.closeColor),
                                  ),
                                )
                              ],
                            ),
                            Spacing.height(16),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.gray,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: selectedTimeFilter,
                                  icon: const Icon(Icons.keyboard_arrow_down),
                                  items: [
                                    'All Time',
                                    'Last 7 Days',
                                    'Last 30 Days',
                                    'Last 3 Months'
                                  ].map((String value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(value),
                                    );
                                  }).toList(),
                                  onChanged: (String? newValue) {
                                    setState(() {
                                      selectedTimeFilter = newValue!;
                                    });
                                  },
                                ),
                              ),
                            ),
                            Spacing.height(8),
                            Divider(color: AppColors.lightGray),
                            Spacing.height(8),
                            _ordersOverview(context,stats),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _ordersOverview(BuildContext context, FarmerOrderStatsData stats) {
    final mappedOrders = stats.orders.map((order) {
      final firstProduct = order.products.isNotEmpty ? order.products.first.product : null;
      final orderProduct = order.products.isNotEmpty ? order.products.first : null;

      return {
        "name": firstProduct?.name ?? "Unknown",
        "id": "SKU :${orderProduct?.product?.productSKUs.first}",
        // "id": "#${order.id}",
        "price": "₹${orderProduct?.price.toStringAsFixed(2) ?? "0.00"}/kg",
        "stock": "${orderProduct?.quantity ?? 0} kg",
        "billing": "₹${order.totalAmount.toStringAsFixed(2)}",
        "date": order.createdAt.isNotEmpty ? Constant().formatDate(order.createdAt) : "",
        "payment": order.paymentStatus,
        "status": order.status,
      };
    }).toList();

    final firstOrder = stats.orders.isNotEmpty ? stats.orders.first : null;
    final firstProduct = (firstOrder?.products.isNotEmpty ?? false)
        ? firstOrder!.products.first.product
        : null;

    return OrdersOverview(
      orders: mappedOrders,
      pagination: stats.pagination,
      onPageChanged: (page, limit) {
        fOrdersController.getFarmerOrderStats(page: page, limit: limit);
      },
      viewBarcodeOnTap: () {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return ProductOrderDetailsDialogNew(
              userId: firstProduct?.userId ?? "-",
              date: Constant().formatDate(firstProduct?.createdAt ?? ""),
              time: Constant().formatTime(firstProduct?.createdAt ?? ""),
              barcode: firstProduct?.barcodeImage ?? "",
            );
          },
        );
      },
    );
  }

  Widget _moreActions() {
    return Row(children: [
      Container(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          decoration: BoxDecoration(
            color: AppColors.backGroundColor,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Spacing.width(8),
            CommonText(
                text: "More actions",
                fontSize: AppDimensions.fontMedium,
                fontWeight: AppFontWeights.medium,
                color: AppColors.slateGray),
            Spacing.width(5),
            Icon(Icons.keyboard_arrow_down_rounded,
                color: AppColors.slateGray, size: 16.sp),
            Spacing.width(8),
          ])),
      Spacer(),
      Container(
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
          decoration: BoxDecoration(
            color: AppColors.backGroundColor,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.navigate_before,
                color: AppColors.slateGray, size: 25.sp),
            Spacing.width(5),
            Container(width: 2.w, height: 25.sp, color: AppColors.lightGray),
            Spacing.width(5),
            Icon(Icons.navigate_next,
                color: AppColors.pinkMagenta, size: 25.sp),
          ]))
    ]);
  }

  Widget _orderStatistics(FarmerOrderStatsData stats) {
    return Column(
      children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Expanded(
              child: _buildStatCard(
                  title: "Total Order",
                  value: "${stats.ordersStats.totalOrders.value}",
                  subtitle: "",
                  change: "${stats.ordersStats.totalOrders.change}%",
                  changeColor: AppColors.primaryPink)),
          Spacing.width(15),
          Expanded(
              child: _buildStatCard(
                  title: "New Order Collections",
                  value: "${stats.ordersStats.collectedOrders.value}",
                  subtitle: "",
                  change: "${stats.ordersStats.collectedOrders.change}%",
                  changeColor: AppColors.pinkMagenta))
        ]),
        Spacing.height(15),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Expanded(
              child: _buildStatCard(
                  title: "Completed Orders",
                  value: "${stats.ordersStats.completedOrder.value}",
                  subtitle: "",
                  change: "${stats.ordersStats.completedOrder.change}%",
                  changeColor: AppColors.pinkMagenta)),
          Spacing.width(15),
          Expanded(
              child: _buildStatCard(
                  title: "Cancel Orders",
                  value: "${stats.ordersStats.cancelledOrders.value}",
                  subtitle: "",
                  change: "${stats.ordersStats.cancelledOrders.change}%",
                  changeColor: AppColors.primaryPink))
        ]),
      ],
    );
  }

  Widget _earningOverview(FarmerOrderStatsData stats) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Spacing.height(10),
          Row(
            children: [
              getSvgImage(ImagePath.chartIcon, height: 24.h, width: 24.w),
              Spacing.width(12),
              CommonText(
                text: 'Earning Overview',
                fontSize: AppDimensions.fontXMedium + 2,
                color: AppColors.buttonColor,
                fontWeight: AppFontWeights.bold,
              ),
              Spacer(),
              getSvgImage(ImagePath.refreshIcon, height: 24.h, width: 24.w),
            ],
          ),
          Spacing.height(8),
          Divider(color: AppColors.lightGray),
          Spacing.height(8),
          Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: AppColors.backGroundColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonText(
                      text: 'Statistics',
                      fontSize: AppDimensions.fontMedium,
                      color: AppColors.buttonColor,
                      fontWeight: AppFontWeights.bold,
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                      decoration: BoxDecoration(
                        color: AppColors.gray,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          CommonText(
                            text: 'All time',
                            fontSize: AppDimensions.fontSmall,
                            fontWeight: AppFontWeights.medium,
                          ),
                          Spacing.width(4),
                          Icon(Icons.keyboard_arrow_down_rounded,
                              size: 18.sp, color: AppColors.slateGray),
                        ],
                      ),
                    )
                  ],
                ),
                Spacing.height(24),
                SizedBox(
                  height: 200.h,
                  child: LineChart(
                    LineChartData(
                      gridData: FlGridData(show: false),
                      titlesData: FlTitlesData(
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 40,
                            getTitlesWidget: (value, meta) {
                              return Text(
                                '${value.toInt()}k',
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 12,
                                ),
                              );
                            },
                          ),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              if (value.toInt() < stats.chartData.length) {
                                return Text(
                                  stats.chartData[value.toInt()].month,
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 12,
                                  ),
                                );
                              }
                              return const Text('');
                            },
                          ),
                        ),
                        rightTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false)),
                        topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false)),
                      ),
                      borderData: FlBorderData(show: false),
                      lineBarsData: [
                        LineChartBarData(
                          spots: stats.chartData.asMap().entries.map((entry) {
                            return FlSpot(
                                entry.key.toDouble(), entry.value.earnings);
                          }).toList(),
                          isCurved: true,
                          color: AppColors.pinkMagenta,
                          barWidth: 3,
                          dotData: FlDotData(show: false),
                        ),
                        LineChartBarData(
                          spots: stats.chartData.asMap().entries.map((entry) {
                            return FlSpot(entry.key.toDouble(),
                                entry.value.orders.toDouble());
                          }).toList(),
                          isCurved: true,
                          color: Colors.orange,
                          barWidth: 3,
                          dotData: FlDotData(show: false),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Spacing.height(24),
          _buildInfoCard(
            color: AppColors.pinkMagenta,
            title: stats.cards.totalOrders.title,
            value: stats.cards.totalOrders.value.toString(),
            subtitle: stats.cards.totalOrders.lastOrderDate != null
                ? 'Last order: ${stats.cards.totalOrders.lastOrderDate}'
                : "",
            textColor: AppColors.backGroundColor,
          ),
          SizedBox(height: 16),
          _buildInfoCard(
            title: stats.cards.lifetimeSpent.title,
            value: stats.cards.lifetimeSpent.value.toString(),
            subtitle: '${stats.cards.lifetimeSpent.change}% from last month',
            valueColor: Colors.black,
            subtitleColor: AppColors.pinkMagenta,
          ),
          SizedBox(height: 16),
          _buildInfoCard(
            title: stats.cards.averageOrders.title,
            value: '₹${stats.cards.averageOrders.value.toString()}',
            subtitle: '${stats.cards.averageOrders.change}% from last month',
            valueColor: Colors.black,
            subtitleColor: AppColors.pinkMagenta,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    String? subtitle,
    required String change,
    required Color changeColor,
  }) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonText(
            text: title,
            fontSize: AppDimensions.fontSmall,
            fontWeight: AppFontWeights.bold,
            overflow: TextOverflow.ellipsis,
          ),
          // Spacing.height(5),
          Divider(color: AppColors.borderColor),
          Spacing.height(5),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              CommonText(
                text: value,
                fontSize: AppDimensions.fontXLarge,
                fontWeight: AppFontWeights.bold,
              ),
              if (subtitle != null) ...[
                Spacing.width(4),
                Padding(
                  padding: EdgeInsets.only(bottom: 4.0.h),
                  child: CommonText(
                    text: subtitle,
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.medium,
                  ),
                ),
              ],
            ],
          ),
          Spacing.height(0),
          Row(
            children: [
              CommonText(
                text: change,
                fontSize: AppDimensions.fontSmall,
                fontWeight: AppFontWeights.bold,
                color: changeColor,
              ),
              Spacing.width(3),
              Expanded(
                child: CommonText(
                  text: "from last week",
                  fontSize: AppDimensions.fontSmall,
                  fontWeight: AppFontWeights.medium,
                  color: AppColors.slateGray,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    Color? color,
    required String title,
    required String value,
    required String subtitle,
    Color textColor = Colors.black,
    Color? valueColor,
    Color? subtitleColor,
  }) {
    return Container(
      padding: EdgeInsets.all(16.r),
      width: double.infinity,
      decoration: BoxDecoration(
          color: color ?? AppColors.backGroundColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.borderColor)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(title,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  )),
              Spacer(),
              getSvgImage(ImagePath.alertCircleSvg,
                  color: AppColors.closeColor, height: 20, width: 20),
            ],
          ),
          SizedBox(height: 8),
          Text(value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: valueColor ?? textColor,
              )),
          SizedBox(height: 4),
          Text(subtitle,
              style: TextStyle(
                fontSize: 14,
                color: subtitleColor ?? textColor.withOpacity(0.8),
              )),
        ],
      ),
    );
  }
}

// Widget _ordersOverview1(FarmerOrderStatsData stats) {
//   final List<Map<String, dynamic>> mappedOrders = stats.orders.map((order) {
//     final product = order.products.isNotEmpty ? order.products.first : null;
//
//     print("object======${stats.orders.first.products.first.product?.userId}");
//     print("product======${product?.product?.id}");
//     return {
//       "name": product?.product?.name ?? "Unknown",
//       "id": "#${order.id}",
//       "price": "₹${product?.price.toStringAsFixed(2) ?? "0.00"}/kg",
//       "stock": "${product?.quantity ?? 0} kg",
//       "billing": "₹${order.totalAmount.toStringAsFixed(2)}",
//       "date": order.createdAt.isNotEmpty
//           ? Constant().formatDate(order.createdAt)
//           : "",
//       // "date": order.createdAt.isNotEmpty ? order.createdAt.split("T").first : "",
//       "payment": order.paymentStatus,
//       "status": order.status,
//     };
//   }).toList();
//
//   return OrdersOverview(
//     orders: mappedOrders,
//     viewBarcodeOnTap: () {
//       showDialog(
//         context: context,
//         builder: (BuildContext context) {
//           return ProductOrderDetailsDialogNew(
//             userId: stats.orders.first.products.first.product?.userId ?? "-",
//             date: Constant().formatDate(
//                 stats.orders.first.products.first.product?.createdAt ?? ""),
//             time: Constant().formatTime(
//                 stats.orders.first.products.first.product?.createdAt ?? ""),
//             // paymentStatus: 'Paid',
//             // barcode: product.barcodeValue ?? 'N/A',
//             barcode:
//             stats.orders.first.products.first.product?.barcodeImage ?? "",
//           );
//         },
//       );
//     },
//   );
// }
// Widget _earningOverview1(FarmerOrderStatsData stats){
//   return Container(
//     padding: EdgeInsets.all(16.r),
//     decoration: BoxDecoration(color: AppColors.backGroundColor, borderRadius: BorderRadius.circular(16)),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Spacing.height(10),
//         Row(
//           children: [
//             getSvgImage("chart_icon.svg", height: 24.h, width: 24.w),
//             Spacing.width(12),
//             CommonText(text: 'Earning Overview', fontSize: AppDimensions.fontXMedium + 2, color: AppColors.buttonColor, fontWeight: AppFontWeights.bold,),
//             Spacer(),
//             getSvgImage("refresh_icon.svg", height: 24.h, width: 24.w),
//           ],
//         ),
//         Spacing.height(8),
//         Divider(color: AppColors.lightGray),
//         Spacing.height(8),
//         Container(
//           padding: EdgeInsets.all(16.r),
//           decoration: BoxDecoration(color: AppColors.backGroundColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.borderColor)),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     CommonText(text: 'Statistics', fontSize: AppDimensions.fontMedium, color: AppColors.buttonColor, fontWeight: AppFontWeights.bold,),
//                     Container(
//                         padding: EdgeInsets.symmetric(
//                           horizontal: 8.w,
//                           vertical: 8.h,
//                         ),
//                         decoration: BoxDecoration(color: AppColors.gray, borderRadius: BorderRadius.circular(8),),
//                         child: Row(
//                             children: [
//                               CommonText(text: 'All time', fontSize: AppDimensions.fontSmall, fontWeight: AppFontWeights.medium,),
//                               Spacing.width(4),
//                               Icon(Icons.keyboard_arrow_down_rounded, size: 18.sp, color: AppColors.slateGray),
//                             ]
//                         )
//                     )
//                   ]
//               ),
//               Spacing.height(24),
//               SizedBox(
//                 height: 200.h,
//                 child: LineChart(
//                   LineChartData(
//                     gridData: FlGridData(show: false),
//                     titlesData: FlTitlesData(
//                       leftTitles: AxisTitles(
//                         sideTitles: SideTitles(
//                           showTitles: true,
//                           reservedSize: 40,
//                           getTitlesWidget: (value, meta) {
//                             return Text(
//                               '${value.toInt()}k',
//                               style: TextStyle(
//                                 color: Colors.grey[600],
//                                 fontSize: 12,
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                       bottomTitles: AxisTitles(
//                         sideTitles: SideTitles(
//                           showTitles: true,
//                           getTitlesWidget: (value, meta) {
//                             const months = [
//                               'Jan',
//                               'Feb',
//                               'Mar',
//                               'Apr',
//                               'May',
//                               'Jun',
//                               'Jul'
//                             ];
//                             if (value.toInt() < months.length) {
//                               return Text(
//                                 months[value.toInt()],
//                                 style: TextStyle(
//                                   color: Colors.grey[600],
//                                   fontSize: 12,
//                                 ),
//                               );
//                             }
//                             return const Text('');
//                           },
//                         ),
//                       ),
//                       rightTitles: AxisTitles(
//                           sideTitles:
//                           SideTitles(showTitles: false)),
//                       topTitles: AxisTitles(
//                           sideTitles:
//                           SideTitles(showTitles: false)),
//                     ),
//                     borderData: FlBorderData(show: false),
//                     lineBarsData: [
//                       LineChartBarData(
//                         spots: const [
//                           FlSpot(0, 45),
//                           FlSpot(1, 47),
//                           FlSpot(2, 46),
//                           FlSpot(3, 52),
//                           FlSpot(4, 50),
//                           FlSpot(5, 53),
//                           FlSpot(6, 52),
//                         ],
//                         isCurved: true,
//                         color:
//                         AppColors.pinkMagenta, //Colors.green,
//                         barWidth: 3,
//                         dotData: FlDotData(show: false),
//                       ),
//                       LineChartBarData(
//                         spots: const [
//                           FlSpot(0, 48),
//                           FlSpot(1, 45),
//                           FlSpot(2, 49),
//                           FlSpot(3, 47),
//                           FlSpot(4, 51),
//                           FlSpot(5, 49),
//                           FlSpot(6, 50),
//                         ],
//                         isCurved: true,
//                         color: Colors.orange,
//                         barWidth: 3,
//                         dotData: FlDotData(show: false),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 24),
//         _buildInfoCard(color: AppColors.pinkMagenta, title: 'Total orders', value:  stats.cards.totalOrders.value.toString(),
//           subtitle: 'Last order: April 20, 2022', textColor: AppColors.backGroundColor,),
//         SizedBox(height: 16),
//         _buildInfoCard(title: 'Lifetime spent', value: '£45,289.00', subtitle: '+12.0% from last month', valueColor: Colors.black, subtitleColor: AppColors.pinkMagenta, //Colors.green,
//         ),
//         SizedBox(height: 16),
//         _buildInfoCard(title: 'Average orders', value: '£689.00', subtitle: '+12.0% from last month', valueColor: Colors.black, subtitleColor: AppColors.pinkMagenta, //Colors.green,
//         ),
//       ],
//     ),
//   );
// }
