// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/farmer/screen/notifications/f_notifications_screen.dart';
// import 'package:ege_main_app/farmer/screen/product_details/product_details_screen.dart';
// import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
// import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class TransactionScreen extends StatefulWidget {
//   const TransactionScreen({super.key});
//
//   @override
//   State<TransactionScreen> createState() => _TransactionScreenState();
// }
//
// class _TransactionScreenState extends State<TransactionScreen> with SingleTickerProviderStateMixin {
//   int selectedIndex = 0;
//   List<String> values = ['All Transactions', 'Paid', 'Unpaid'];
//
//   // List of GlobalKeys to measure each text size
//   List<GlobalKey> keys = [];
//
//   // Store widths of each text
//   List<double> widths = [];
//   final TextEditingController searchController = TextEditingController();
//   String selectedTimeFilter = 'All Time';
//   int selectedPage = 2;
//   int showResultCount = 4;
//   @override
//   void initState() {
//     super.initState();
//     keys = List.generate(values.length, (_) => GlobalKey());
//     widths = List.filled(values.length, 0.0);
//
//     // WidgetsBinding to measure after build
//     WidgetsBinding.instance.addPostFrameCallback((_) => _measureWidths());
//   }
//
//   void _measureWidths() {
//     bool needsUpdate = false;
//     for (int i = 0; i < keys.length; i++) {
//       final context = keys[i].currentContext;
//       if (context != null) {
//         final RenderBox box = context.findRenderObject() as RenderBox;
//         final w = box.size.width;
//         if (w != widths[i]) {
//           widths[i] = w;
//           needsUpdate = true;
//         }
//       }
//     }
//     if (needsUpdate) {
//       setState(() {}); // redraw to apply widths to line containers
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.gray,
//       appBar: FCommonAppBar(
//         shadowColor: AppColors.borderColor,
//         backgroundColor: AppColors.backGroundColor,
//         leading: Builder(
//           builder: (context) => IconButton(
//             icon: Icon(
//               Icons.menu,
//               color: AppColors.buttonColor,
//             ),
//             onPressed: () {
//               Scaffold.of(context).openDrawer();
//             },
//           ),
//         ),
//         title: '',
//         actions: [
//           getSvgImage('mail.svg', color: AppColors.buttonColor),
//           Spacing.width(12),
//           InkWell(
//             onTap: () {
//               Get.to(FNotificationsScreen());
//             },
//             child: getSvgImage(
//               'notification.svg',
//               color: AppColors.buttonColor,
//               height: 20,
//               width: 20,
//             ),
//           ),
//           Spacing.width(12),
//           InkWell(
//             child: getAssetImage("avatar.png", height: 35, width: 35),
//             onTap: () {},
//           ),
//           Spacing.width(12),
//         ],
//       ),
//       drawer: const CommonDrawer(),
//       body: Padding(
//         padding: AppDimensions.paddingAllXMedium,
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               CommonText(
//                 text: 'Products',
//                 fontSize: AppDimensions.fontLarge,
//                 fontWeight: AppFontWeights.bold,
//               ),
//               Spacing.height(20),
//               Container(
//                 // padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: AppColors.backGroundColor,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Spacing.height(20),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: List.generate(values.length, (index) {
//                         bool isSelected = index == selectedIndex;
//                         return GestureDetector(
//                           onTap: () {
//                             setState(() {
//                               selectedIndex = index;
//                             });
//                           },
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               // Key assign to measure size
//                               Container(
//                                 key: keys[index],
//                                 child: CommonText(
//                                   text: values[index],
//                                   color: isSelected ? AppColors.pinkMagenta : AppColors.buttonColor,
//                                   fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//                                 ),
//                               ),
//                               SizedBox(height: 4),
//                               Container(
//                                 height: 2,
//                                 width: widths[index] > 0 ? widths[index] : null, // set measured width
//                                 color: isSelected ? AppColors.pinkMagenta : Colors.transparent,
//                               ),
//                             ],
//                           ),
//                         );
//                       }),
//                     ),
//                     Container(
//                       height: 1,
//                       width: double.infinity, // set measured width
//                       color: AppColors.borderColor,
//                     ),
//                     Spacing.height(16),
//                     Column(
//                       children: [
//                         Padding(
//                           padding: AppDimensions.paddingAllMedium,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   getSvgImage("shopping_image.svg", color: AppColors.closeColor),
//                                   Spacing.width(8),
//                                   CommonText(
//                                     text: 'Orders Overview',
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ],
//                               ),
//                               Spacing.height(16),
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: FCustomTextField(
//                                       controller: searchController,
//                                       hintText: 'Search...',
//                                       fillColor: AppColors.gray,
//                                       prefixIcon: Icons.search_sharp,
//                                       fillColorCheck: true,
//                                       focusedPrefixIconColor: AppColors.buttonColor,
//                                       focusedBorderColor: Colors.transparent,
//                                       keyboardType: TextInputType.name,
//                                     ),
//                                   ),
//                                   Spacing.width(10),
//                                   Container(
//                                     height: 56.h,
//                                     width: 56.w,
//                                     decoration: BoxDecoration(
//                                       color: AppColors.gray,
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                     child: Padding(
//                                       padding: const EdgeInsets.all(17.0),
//                                       child: getSvgImage("filter_image.svg", color: AppColors.closeColor),
//                                     ),
//                                   )
//                                 ],
//                               ),
//                               Spacing.height(16),
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: Container(
//                                       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
//                                       decoration: BoxDecoration(
//                                         color: AppColors.gray,
//                                         borderRadius: BorderRadius.circular(8),
//                                       ),
//                                       child: Row(
//                                         children: [
//                                           Icon(
//                                             Icons.calendar_month,
//                                             color: AppColors.slateGray,
//                                             size: 16,
//                                           ),
//                                           Spacing.width(4),
//                                           CommonText(
//                                             text: "April 11 - April 24",
//                                             fontSize: 12,
//                                             fontWeight: AppFontWeights.medium,
//                                             color: AppColors.slateGray,
//                                           )
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                   Spacing.width(16),
//                                   Expanded(
//                                     child: Container(
//                                       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//                                       decoration: BoxDecoration(
//                                         color: AppColors.gray,
//                                         borderRadius: BorderRadius.circular(8),
//                                       ),
//                                       child: Row(
//                                         children: [
//                                           Icon(
//                                             Icons.save_alt,
//                                             color: AppColors.slateGray,
//                                             size: 18,
//                                           ),
//                                           Spacing.width(4),
//                                           CommonText(
//                                             text: "Download",
//                                             fontSize: AppDimensions.fontMedium,
//                                             fontWeight: AppFontWeights.medium,
//                                             color: AppColors.slateGray,
//                                           )
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                         Divider(color: AppColors.lightGray),
//                         Padding(
//                           padding: AppDimensions.paddingAllMedium,
//                           child: Row(
//                             children: [
//                               Container(
//                                 height: 20.h,
//                                 width: 20.w,
//                                 decoration: BoxDecoration(
//                                   shape: BoxShape.circle,
//                                   border: Border.all(
//                                     color: Color(0xffCBD5E0),
//                                   ),
//                                 ),
//                               ),
//                               Spacing.width(16),
//                               CommonText(
//                                 text: 'Orders',
//                                 color: AppColors.slateGray,
//                                 fontSize: AppDimensions.fontXMedium,
//                                 fontWeight: AppFontWeights.medium,
//                               ),
//                             ],
//                           ),
//                         ),
//                         Divider(color: AppColors.lightGray),
//                         Padding(
//                           padding: AppDimensions.paddingAllMedium,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   Container(
//                                     height: 20.h,
//                                     width: 20.w,
//                                     decoration: BoxDecoration(
//                                       shape: BoxShape.circle,
//                                       border: Border.all(
//                                         color: Color(0xffCBD5E0),
//                                       ),
//                                     ),
//                                   ),
//                                   Spacing.width(16),
//                                   Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       CommonText(
//                                         text: 'Tomatoes',
//                                         fontSize: AppDimensions.fontMedium,
//                                         fontWeight: AppFontWeights.semiBold,
//                                       ),
//                                       Row(
//                                         children: [
//                                           CommonText(
//                                             text: '#32568547  ',
//                                             color: AppColors.slateGray,
//                                             fontSize: AppDimensions.fontMedium,
//                                             fontWeight: AppFontWeights.medium,
//                                           ),
//                                           CommonText(
//                                             text: 'View Barcode',
//                                             color: AppColors.pinkMagenta,
//                                             fontSize: AppDimensions.fontMedium,
//                                             fontWeight: AppFontWeights.medium,
//                                             decoration: TextDecoration.underline,
//                                             decorationColor: AppColors.pinkMagenta,
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Price',
//                                 value: '£10.10/kg',
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Stock',
//                                 value: '234kg',
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Total Billing',
//                                 value: '£2,663.40',
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Date',
//                                 value: 'Apr 24, 2025',
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Payment',
//                                 valueCheck: true,
//                                 value: 'Paid',
//                                 valueColor: AppColors.pinkMagenta,
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Status',
//                                 valueCheck: true,
//                                 value: 'Collected',
//                                 valueColor: AppColors.pinkMagenta,
//                               ),
//                             ],
//                           ),
//                         ),
//                         Divider(color: AppColors.lightGray),
//                         Padding(
//                           padding: AppDimensions.paddingAllMedium,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   Container(
//                                     height: 20.h,
//                                     width: 20.w,
//                                     decoration: BoxDecoration(
//                                       shape: BoxShape.circle,
//                                       border: Border.all(
//                                         color: Color(0xffCBD5E0),
//                                       ),
//                                     ),
//                                   ),
//                                   Spacing.width(16),
//                                   Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       CommonText(
//                                         text: 'Tomatoes',
//                                         fontSize: AppDimensions.fontMedium,
//                                         fontWeight: AppFontWeights.semiBold,
//                                       ),
//                                       Row(
//                                         children: [
//                                           CommonText(
//                                             text: '#32568547  ',
//                                             color: AppColors.slateGray,
//                                             fontSize: AppDimensions.fontMedium,
//                                             fontWeight: AppFontWeights.medium,
//                                           ),
//                                           CommonText(
//                                             text: 'View Barcode',
//                                             color: AppColors.pinkMagenta,
//                                             fontSize: AppDimensions.fontMedium,
//                                             fontWeight: AppFontWeights.medium,
//                                             decoration: TextDecoration.underline,
//                                             decorationColor: AppColors.pinkMagenta,
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Price',
//                                 value: '£10.10/kg',
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Stock',
//                                 value: '234kg',
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Total Billing',
//                                 value: '£2,663.40',
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Date',
//                                 value: 'Apr 24, 2025',
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Payment',
//                                 valueCheck: true,
//                                 value: 'Paid',
//                                 valueColor: AppColors.pinkMagenta,
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Status',
//                                 valueCheck: true,
//                                 value: 'Will be collected',
//                                 valueColor: AppColors.mediumOrange,
//                                 valueBoxColor: Color(0xffFFF0E6),
//                               ),
//                             ],
//                           ),
//                         ),
//                         Divider(color: AppColors.lightGray),
//                         Padding(
//                           padding: AppDimensions.paddingAllMedium,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   Container(
//                                     height: 20.h,
//                                     width: 20.w,
//                                     decoration: BoxDecoration(
//                                       shape: BoxShape.circle,
//                                       border: Border.all(
//                                         color: Color(0xffCBD5E0),
//                                       ),
//                                     ),
//                                   ),
//                                   Spacing.width(16),
//                                   Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       CommonText(
//                                         text: 'Tomatoes',
//                                         fontSize: AppDimensions.fontMedium,
//                                         fontWeight: AppFontWeights.semiBold,
//                                       ),
//                                       Row(
//                                         children: [
//                                           CommonText(
//                                             text: '#32568547  ',
//                                             color: AppColors.slateGray,
//                                             fontSize: AppDimensions.fontMedium,
//                                             fontWeight: AppFontWeights.medium,
//                                           ),
//                                           CommonText(
//                                             text: 'View Barcode',
//                                             color: AppColors.pinkMagenta,
//                                             fontSize: AppDimensions.fontMedium,
//                                             fontWeight: AppFontWeights.medium,
//                                             decoration: TextDecoration.underline,
//                                             decorationColor: AppColors.pinkMagenta,
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Price',
//                                 value: '£10.10/kg',
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Stock',
//                                 value: '234kg',
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Total Billing',
//                                 value: '£2,663.40',
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Date',
//                                 value: 'Apr 24, 2025',
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Payment',
//                                 valueCheck: true,
//                                 value: 'Paid',
//                                 valueColor: AppColors.pinkMagenta,
//                               ),
//                               Spacing.height(16),
//                               OrderSummaryRow(
//                                 label: 'Status',
//                                 valueCheck: true,
//                                 value: 'Collected',
//                                 valueColor: AppColors.pinkMagenta,
//                               ),
//                             ],
//                           ),
//                         ),
//                         Divider(color: AppColors.lightGray),
//                         Spacing.height(16),
//                         Container(
//                           // color: Colors.grey[50],
//                           child: Column(
//                             children: [
//                               // Pagination Row
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   // Left Arrow
//                                   InkWell(
//                                     onTap: () {
//                                       if (selectedPage > 1) {
//                                         setState(() {
//                                           selectedPage--;
//                                         });
//                                       }
//                                     },
//                                     child: Container(
//                                       padding: const EdgeInsets.all(8),
//                                       child: Icon(
//                                         Icons.chevron_left,
//                                         color: Colors.grey[600],
//                                         size: 20,
//                                       ),
//                                     ),
//                                   ),
//
//                                   const SizedBox(width: 8),
//
//                                   // Page Numbers
//                                   _buildPageButton(1, false),
//                                   const SizedBox(width: 8),
//                                   _buildPageButton(2, true), // Selected page
//                                   const SizedBox(width: 8),
//                                   _buildPageButton(3, false),
//                                   const SizedBox(width: 8),
//                                   _buildPageButton(4, false),
//                                   const SizedBox(width: 16),
//
//                                   // Dots
//                                   Text(
//                                     '...',
//                                     style: TextStyle(
//                                       color: Colors.grey[600],
//                                       fontSize: 16,
//                                     ),
//                                   ),
//
//                                   const SizedBox(width: 16),
//
//                                   // Last page (50)
//                                   _buildPageButton(50, false),
//
//                                   const SizedBox(width: 8),
//
//                                   // Right Arrow
//                                   InkWell(
//                                     onTap: () {
//                                       setState(() {
//                                         selectedPage++;
//                                       });
//                                     },
//                                     child: Container(
//                                       padding: const EdgeInsets.all(8),
//                                       child: Icon(
//                                         Icons.chevron_right,
//                                         color: Colors.grey[600],
//                                         size: 20,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//
//                               Padding(
//                                 padding: AppDimensions.paddingAllMedium,
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Text(
//                                       'Show result:',
//                                       style: TextStyle(
//                                         color: Colors.grey[600],
//                                         fontSize: 14,
//                                       ),
//                                     ),
//
//                                     // Dropdown
//                                     Container(
//                                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                                       decoration: BoxDecoration(
//                                         color: AppColors.backGroundColor,
//                                         border: Border.all(color: Colors.grey[300]!),
//                                         borderRadius: BorderRadius.circular(4),
//                                       ),
//                                       child: DropdownButtonHideUnderline(
//                                         child: DropdownButton<int>(
//                                           value: showResultCount,
//                                           isDense: true,
//                                           icon: Icon(
//                                             Icons.keyboard_arrow_down,
//                                             color: Colors.grey[600],
//                                             size: 18,
//                                           ),
//                                           style: const TextStyle(
//                                             color: Colors.black,
//                                             fontSize: 14,
//                                           ),
//                                           items: [4, 8, 12, 16, 20].map((int value) {
//                                             return DropdownMenuItem<int>(
//                                               value: value,
//                                               child: Text(value.toString()),
//                                             );
//                                           }).toList(),
//                                           onChanged: (int? newValue) {
//                                             setState(() {
//                                               showResultCount = newValue!;
//                                             });
//                                           },
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildPageButton(int pageNumber, bool isSelected) {
//     return InkWell(
//       onTap: () {
//         setState(() {
//           selectedPage = pageNumber;
//         });
//       },
//       borderRadius: BorderRadius.circular(4),
//       child: Container(
//         width: 32,
//         height: 32,
//         decoration: BoxDecoration(
//           color: isSelected ? AppColors.pinkMagenta : Colors.transparent,
//           // color: isSelected ? Colors.green : Colors.transparent,
//           borderRadius: BorderRadius.circular(4),
//         ),
//         child: Center(
//           child: Text(
//             pageNumber.toString(),
//             style: TextStyle(
//               color: isSelected ?AppColors.backGroundColor: Colors.grey[700],
//               fontSize: 14,
//               fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/background_container_screen.dart';
import 'package:ege_main_app/farmer/controller/products/f_products_controller.dart';
import 'package:ege_main_app/farmer/screen/notifications/f_notifications_screen.dart';
import 'package:ege_main_app/farmer/screen/product_details/product_details_screen.dart';
import 'package:ege_main_app/farmer/screen/product_details/product_order_details_dialog.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/farmer/widgets/f_order_overview_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class TransactionScreen extends StatefulWidget {
  const TransactionScreen({super.key});

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> with SingleTickerProviderStateMixin {
  final FProductsController fProductsController = Get.put(FProductsController());

  int selectedIndex = 0;
  List<String> values = ['All Transactions', 'Paid', 'Unpaid'];
  List<GlobalKey> keys = [];
  List<double> widths = [];
  final TextEditingController searchController = TextEditingController();
  String selectedTimeFilter = 'All Time';
  int selectedPage = 2;
  int showResultCount = 4;
  @override
  void initState() {
    super.initState();
    keys = List.generate(values.length, (_) => GlobalKey());
    widths = List.filled(values.length, 0.0);

    WidgetsBinding.instance.addPostFrameCallback((_) => _measureWidths());
    fProductsController.getAdminOrders();

  }

  void _measureWidths() {
    bool needsUpdate = false;
    for (int i = 0; i < keys.length; i++) {
      final context = keys[i].currentContext;
      if (context != null) {
        final RenderBox box = context.findRenderObject() as RenderBox;
        final w = box.size.width;
        if (w != widths[i]) {
          widths[i] = w;
          needsUpdate = true;
        }
      }
    }
    if (needsUpdate) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray,
      appBar: FCommonAppBar(
        shadowColor: AppColors.borderColor,
        backgroundColor: AppColors.pinkMagenta,
        leading: IconButton(
          icon: Icon(Icons.menu, color: AppColors.backGroundColor),
          onPressed: Get.back,
        ),
        title: '',
      ),
      drawer: CommonDrawer(),
      body: BackgroundContainer(
        child: Padding(
          padding: AppDimensions.paddingAllXMedium,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(
                  text: 'Transactions',
                  // text: 'Products',
                  fontSize: AppDimensions.fontLarge,
                  fontWeight: AppFontWeights.bold,
                  color: AppColors.backGroundColor,
                ),
                Spacing.height(20),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.backGroundColor,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Spacing.height(20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: List.generate(values.length, (index) {
                          bool isSelected = index == selectedIndex;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                              });
                            },
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  key: keys[index],
                                  child: CommonText(
                                    text: values[index],
                                    color: isSelected ? AppColors.pinkMagenta : AppColors.buttonColor,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Container(
                                  height: 2,
                                  width: widths[index] > 0 ? widths[index] : null, // set measured width
                                  color: isSelected ? AppColors.pinkMagenta : Colors.transparent,
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                      Container(
                        height: 1,
                        width: double.infinity, // set measured width
                        color: AppColors.borderColor,
                      ),
                      Spacing.height(16),
                      Column(
                        children: [
                          Padding(
                            padding: AppDimensions.paddingAllMedium,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    getSvgImage("shopping_image.svg", color: AppColors.closeColor),
                                    Spacing.width(8),
                                    CommonText(
                                      text: 'Orders Overview',
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ],
                                ),
                                Spacing.height(16),
                                Row(
                                  children: [
                                    Expanded(
                                      child: FCustomTextField(
                                        controller: searchController,
                                        hintText: 'Search...',
                                        fillColor: AppColors.gray,
                                        prefixIcon: Icons.search_sharp,
                                        fillColorCheck: true,
                                        focusedPrefixIconColor: AppColors.buttonColor,
                                        focusedBorderColor: Colors.transparent,
                                        keyboardType: TextInputType.name,
                                        onChanged:fProductsController.onAdminOrderSearchChanged,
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
                                        child: getSvgImage("filter_image.svg", color: AppColors.closeColor),
                                      ),
                                    )
                                  ],
                                ),
                                Spacing.height(16),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                                        decoration: BoxDecoration(
                                          color: AppColors.gray,
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.calendar_month,
                                              color: AppColors.slateGray,
                                              size: 16,
                                            ),
                                            Spacing.width(4),
                                            CommonText(
                                              text: "April 11 - April 24",
                                              fontSize: 12,
                                              fontWeight: AppFontWeights.medium,
                                              color: AppColors.slateGray,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                    Spacing.width(16),
                                    Expanded(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                                        decoration: BoxDecoration(
                                          color: AppColors.gray,
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.save_alt,
                                              color: AppColors.slateGray,
                                              size: 18,
                                            ),
                                            Spacing.width(4),
                                            CommonText(
                                              text: "Download",
                                              fontSize: AppDimensions.fontMedium,
                                              fontWeight: AppFontWeights.medium,
                                              color: AppColors.slateGray,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Divider(color: AppColors.lightGray),
                          Padding(
                            padding: AppDimensions.paddingAllMedium,
                            child: Row(
                              children: [
                                Container(
                                  height: 20.h,
                                  width: 20.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Color(0xffCBD5E0),
                                    ),
                                  ),
                                ),
                                Spacing.width(16),
                                CommonText(
                                  text: 'Orders',
                                  color: AppColors.slateGray,
                                  fontSize: AppDimensions.fontXMedium,
                                  fontWeight: AppFontWeights.medium,
                                ),
                              ],
                            ),
                          ),
                          _observerOrders(context),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _observerOrders(BuildContext context) {
    return Obx(() {
      if (fProductsController.adminOrdersLoading.value) {
        return CommonLoader();
      }

      if (fProductsController.filteredAdminOrdersList.isEmpty) {
        return NoDataFound(message: "No orders found");
      }

      final mappedOrders = fProductsController.filteredAdminOrdersList.map((order) {
        final firstProduct = order.products.isNotEmpty ? order.products.first.product : null;
        final orderProduct = order.products.isNotEmpty ? order.products.first : null;

        return {
          "name": firstProduct?.name ?? "Unknown",
          "id": "#${order.id}",
          "price": "₹${orderProduct?.price.toStringAsFixed(2) ?? "0.00"}/kg",
          "stock": "${orderProduct?.quantity ?? 0} kg",
          "billing": "₹${order.totalAmount.toStringAsFixed(2)}",
          "date": Constant().formatDate("${order.createdAt}"),
          "payment": order.paymentStatus,
          "status": order.status,
        };
      }).toList();

      final firstOrder = fProductsController.filteredAdminOrdersList.isNotEmpty
          ? fProductsController.filteredAdminOrdersList.first
          : null;
      final firstProduct = (firstOrder?.products.isNotEmpty ?? false)
          ? firstOrder!.products.first.product
          : null;

      return OrdersOverview(
        orders: mappedOrders,
        pagination: fProductsController.pagination.value,
        onPageChanged: (page, limit) {
          fProductsController.getAdminOrders(page: page, limit: limit);
        },
        viewBarcodeOnTap: () {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              final createdAtString = firstProduct?.createdAt.toIso8601String() ?? DateTime.now().toIso8601String();
              final dateString = Constant().formatDate(createdAtString);
              final timeString = Constant().formatTime(createdAtString);

              return ProductOrderDetailsDialogNew(
                userId: firstProduct?.userId ?? "-",
                date: dateString,
                time: timeString,
                barcode: firstProduct?.barcodeImage ?? "",
              );
            },
          );
        },
      );
    });
  }

  // Widget _observerOrders1(BuildContext context) {
  //   return Obx(() {
  //     if (fProductsController.adminOrdersLoading.value) {
  //       return CommonLoader();
  //     }
  //
  //     if (fProductsController.filteredAdminOrdersList.isEmpty) {
  //       return NoDataFound(message: "No orders found");
  //     }
  //
  //     final mappedOrders = fProductsController.filteredAdminOrdersList.map((order) {
  //       final firstProduct = order.products.isNotEmpty ? order.products.first.product : null;
  //       final orderProduct = order.products.isNotEmpty ? order.products.first : null;
  //
  //       return {
  //         "name": firstProduct?.name ?? "Unknown",
  //         "id": "#${order.id}",
  //         "price": "₹${orderProduct?.price.toStringAsFixed(2) ?? "0.00"}/kg",
  //         "stock": "${orderProduct?.quantity ?? 0} kg",
  //         "billing": "₹${order.totalAmount.toStringAsFixed(2)}",
  //         "date": Constant().formatDate("${order.createdAt}"),
  //         "payment": order.paymentStatus,
  //         "status": order.status,
  //       };
  //     }).toList();
  //
  //     final firstOrder = fProductsController.filteredAdminOrdersList.isNotEmpty ? fProductsController.filteredAdminOrdersList.first : null;
  //     final firstProduct = (firstOrder?.products.isNotEmpty ?? false)
  //         ? firstOrder!.products.first.product
  //         : null;
  //
  //     return OrdersOverview(
  //       orders: mappedOrders,
  //       viewBarcodeOnTap: () {
  //         showDialog(
  //           context: context,
  //           builder: (BuildContext context) {
  //
  //             final createdAtString = firstProduct?.createdAt.toIso8601String() ?? DateTime.now().toIso8601String();
  //             final dateString = Constant().formatDate(createdAtString);
  //             final timeString = Constant().formatTime(createdAtString);
  //
  //             return ProductOrderDetailsDialogNew(
  //               userId: firstProduct?.userId ?? "-",
  //               date:dateString,
  //               time:timeString,
  //               barcode: firstProduct?.barcodeImage ?? "",
  //             );
  //           },
  //         );
  //       },
  //     );
  //   });
  // }

}
