// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/farmer/screen/product_details/product_order_details_dialog.dart';
// import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
// import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// import '../../background_container_screen.dart';
//
// class ProductDetailsScreen extends StatefulWidget {
//   const ProductDetailsScreen({super.key});
//
//   @override
//   State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
// }
//
// class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
//   final TextEditingController searchController = TextEditingController();
//   String selectedTimeFilter = 'All Time';
//   int selectedPage = 2;
//   int showResultCount = 4;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.gray,
//       appBar: FCommonAppBar(
//         shadowColor: AppColors.borderColor,
//         backgroundColor: AppColors.pinkMagenta, //AppColors.backGroundColor,
//         leading: Builder(
//           builder: (context) => IconButton(
//             icon: Icon(
//               Icons.menu,
//               color: AppColors.backGroundColor, //AppColors.buttonColor,
//             ),
//             onPressed: () {
//               Get.back();
//               // Scaffold.of(context).openDrawer();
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
//                 CommonText(
//                   text: 'Products',
//                   fontSize: AppDimensions.fontLarge,
//                   fontWeight: AppFontWeights.bold,
//                   color: AppColors.backGroundColor,
//                 ),
//                 Spacing.height(20),
//                 CommonButton(
//                   width: double.infinity,
//                   text: "Request to Edit",
//                   fontSize: 13,
//                   backgroundColor: AppColors.pinkMagenta,
//                   onPressed: () => showProductOrderDialog(context),
//                 ),
//                 Spacing.height(20),
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: AppColors.backGroundColor,
//                     borderRadius: BorderRadius.circular(12),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.grey.withOpacity(0.1),
//                         spreadRadius: 1,
//                         blurRadius: 4,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.all(10),
//                             decoration: BoxDecoration(
//                                 color: AppColors.softPinkBackground,
//                                 shape: BoxShape.circle),
//                             // decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), shape: BoxShape.circle),
//                             child: getSvgImage("box_time.svg",
//                                 color: AppColors.pinkMagenta),
//                           ),
//                           Spacing.width(12),
//                           CommonText(
//                             text: 'Product Details',
//                             fontSize: AppDimensions.fontXMedium,
//                             fontWeight: AppFontWeights.medium,
//                             color: AppColors.pinkMagenta,
//                           ),
//                         ],
//                       ),
//                       Spacing.height(16),
//                       Container(
//                           decoration: BoxDecoration(
//                             color: AppColors.gray,
//                             borderRadius: BorderRadius.circular(12.r),
//                           ),
//                           child: Padding(
//                             padding: AppDimensions.paddingAllMedium,
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 CommonText(
//                                   text: 'Tomatoes',
//                                   fontSize: AppDimensions.fontMedium,
//                                   fontWeight: AppFontWeights.semiBold,
//                                 ),
//                                 Spacing.height(4),
//                                 Row(
//                                   children: [
//                                     CommonText(
//                                       text: 'SKU: S-32 ',
//                                       color: AppColors.slateGray,
//                                       fontSize: AppDimensions.fontMedium,
//                                     ),
//                                     GestureDetector(
//                                       onTap: () {},
//                                       child: CommonText(
//                                         text: 'View Barcode',
//                                         color: AppColors.pinkMagenta,
//                                         fontSize: AppDimensions.fontMedium,
//                                         decoration: TextDecoration.underline,
//                                         decorationColor: AppColors.pinkMagenta,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 Spacing.height(12),
//                                 CommonText(
//                                   text: "Today's rate: £21.98",
//                                   fontSize: AppDimensions.fontMedium,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                                 Spacing.height(4),
//                                 CommonText(
//                                   text: 'Seasonal Capacity: 3000kg',
//                                   color: AppColors.slateGray,
//                                   fontSize: AppDimensions.fontMedium,
//                                 ),
//                               ],
//                             ),
//                           )),
//                       Spacing.height(16),
//                     ],
//                   ),
//                 ),
//                 Spacing.height(20),
//                 Container(
//                   decoration: BoxDecoration(
//                     color: AppColors.backGroundColor,
//                     borderRadius: BorderRadius.circular(12.r),
//                   ),
//                   child: Column(
//                     children: [
//                       Padding(
//                         padding: AppDimensions.paddingAllMedium,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 getSvgImage("shopping_image.svg",
//                                     color: AppColors.closeColor),
//                                 Spacing.width(8),
//                                 CommonText(
//                                   text: 'Orders Overview',
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ],
//                             ),
//                             Spacing.height(16),
//                             Row(
//                               children: [
//                                 Expanded(
//                                   child: FCustomTextField(
//                                     controller: searchController,
//                                     hintText: 'Search...',
//                                     fillColor: AppColors.gray,
//                                     prefixIcon: Icons.search_sharp,
//                                     fillColorCheck: true,
//                                     focusedPrefixIconColor:
//                                         AppColors.buttonColor,
//                                     focusedBorderColor: Colors.transparent,
//                                     keyboardType: TextInputType.name,
//                                   ),
//                                 ),
//                                 // Spacing.width(10),
//                                 // Container(
//                                 //   height: 56.h,
//                                 //   width: 56.w,
//                                 //   decoration: BoxDecoration(
//                                 //     color: AppColors.gray,
//                                 //     borderRadius: BorderRadius.circular(8),
//                                 //   ),
//                                 //   child: Padding(
//                                 //     padding: const EdgeInsets.all(17.0),
//                                 //     child: getSvgImage("filter_image.svg", color: AppColors.closeColor),
//                                 //   ),
//                                 // )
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
//                           ],
//                         ),
//                       ),
//                       Divider(color: AppColors.lightGray),
//                       Padding(
//                         padding: AppDimensions.paddingAllMedium,
//                         child: Row(
//                           children: [
//                             Container(
//                               height: 20.h,
//                               width: 20.w,
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 border: Border.all(
//                                   color: Color(0xffCBD5E0),
//                                 ),
//                               ),
//                             ),
//                             Spacing.width(16),
//                             CommonText(
//                               text: 'Orders',
//                               color: AppColors.slateGray,
//                               fontSize: AppDimensions.fontXMedium,
//                               fontWeight: AppFontWeights.medium,
//                             ),
//                           ],
//                         ),
//                       ),
//                       Divider(color: AppColors.lightGray),
//                       Padding(
//                         padding: AppDimensions.paddingAllMedium,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 Container(
//                                   height: 20.h,
//                                   width: 20.w,
//                                   decoration: BoxDecoration(
//                                     shape: BoxShape.circle,
//                                     border: Border.all(
//                                       color: Color(0xffCBD5E0),
//                                     ),
//                                   ),
//                                 ),
//                                 Spacing.width(16),
//                                 Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     CommonText(
//                                       text: 'Tomatoes',
//                                       fontSize: AppDimensions.fontMedium,
//                                       fontWeight: AppFontWeights.semiBold,
//                                     ),
//                                     Row(
//                                       children: [
//                                         CommonText(
//                                           text: '#32568547  ',
//                                           color: AppColors.slateGray,
//                                           fontSize: AppDimensions.fontMedium,
//                                           fontWeight: AppFontWeights.medium,
//                                         ),
//                                         CommonText(
//                                           text: 'View Barcode',
//                                           color: AppColors.pinkMagenta,
//                                           fontSize: AppDimensions.fontMedium,
//                                           fontWeight: AppFontWeights.medium,
//                                           decoration: TextDecoration.underline,
//                                           decorationColor:
//                                               AppColors.pinkMagenta,
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Price',
//                               value: '£10.10/kg',
//                               image: "",
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Stock',
//                               value: '234kg',
//                               image: "",
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Total Billing',
//                               value: '£2,663.40',
//                               image: "",
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Date',
//                               value: 'Apr 24, 2025',
//                               image: "",
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Payment',
//                               valueCheck: true,
//                               value: 'Paid',
//                               image: "",
//                               valueColor: AppColors.pinkMagenta,
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Status',
//                               valueCheck: true,
//                               value: 'Collected',
//                               image: "",
//                               valueColor: AppColors.pinkMagenta,
//                             ),
//                           ],
//                         ),
//                       ),
//                       Divider(color: AppColors.lightGray),
//                       Padding(
//                         padding: AppDimensions.paddingAllMedium,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 Container(
//                                   height: 20.h,
//                                   width: 20.w,
//                                   decoration: BoxDecoration(
//                                     shape: BoxShape.circle,
//                                     border: Border.all(
//                                       color: Color(0xffCBD5E0),
//                                     ),
//                                   ),
//                                 ),
//                                 Spacing.width(16),
//                                 Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     CommonText(
//                                       text: 'Tomatoes',
//                                       fontSize: AppDimensions.fontMedium,
//                                       fontWeight: AppFontWeights.semiBold,
//                                     ),
//                                     Row(
//                                       children: [
//                                         CommonText(
//                                           text: '#32568547  ',
//                                           color: AppColors.slateGray,
//                                           fontSize: AppDimensions.fontMedium,
//                                           fontWeight: AppFontWeights.medium,
//                                         ),
//                                         CommonText(
//                                           text: 'View Barcode',
//                                           color: AppColors.pinkMagenta,
//                                           fontSize: AppDimensions.fontMedium,
//                                           fontWeight: AppFontWeights.medium,
//                                           decoration: TextDecoration.underline,
//                                           decorationColor:
//                                               AppColors.pinkMagenta,
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Price',
//                               value: '£10.10/kg',
//                               image: "",
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Stock',
//                               value: '234kg',
//                               image: "",
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Total Billing',
//                               value: '£2,663.40',
//                               image: "",
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Date',
//                               value: 'Apr 24, 2025',
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Payment',
//                               valueCheck: true,
//                               value: 'Paid',
//                               image: "",
//                               valueColor: AppColors.pinkMagenta,
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Status',
//                               valueCheck: true,
//                               value: 'Will be collected',
//                               image: "",
//                               valueColor: AppColors.mediumOrange,
//                               valueBoxColor: Color(0xffFFF0E6),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Divider(color: AppColors.lightGray),
//                       Padding(
//                         padding: AppDimensions.paddingAllMedium,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 Container(
//                                   height: 20.h,
//                                   width: 20.w,
//                                   decoration: BoxDecoration(
//                                     shape: BoxShape.circle,
//                                     border: Border.all(
//                                       color: Color(0xffCBD5E0),
//                                     ),
//                                   ),
//                                 ),
//                                 Spacing.width(16),
//                                 Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     CommonText(
//                                       text: 'Tomatoes',
//                                       fontSize: AppDimensions.fontMedium,
//                                       fontWeight: AppFontWeights.semiBold,
//                                     ),
//                                     Row(
//                                       children: [
//                                         CommonText(
//                                           text: '#32568547  ',
//                                           color: AppColors.slateGray,
//                                           fontSize: AppDimensions.fontMedium,
//                                           fontWeight: AppFontWeights.medium,
//                                         ),
//                                         CommonText(
//                                           text: 'View Barcode',
//                                           color: AppColors.pinkMagenta,
//                                           fontSize: AppDimensions.fontMedium,
//                                           fontWeight: AppFontWeights.medium,
//                                           decoration: TextDecoration.underline,
//                                           decorationColor:
//                                               AppColors.pinkMagenta,
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Price',
//                               value: '£10.10/kg',
//                               image: "",
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Stock',
//                               value: '234kg',
//                               image: "",
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Total Billing',
//                               value: '£2,663.40',
//                               image: "",
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Date',
//                               value: 'Apr 24, 2025',
//                               image: "",
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Payment',
//                               valueCheck: true,
//                               value: 'Paid',
//                               image: "",
//                               valueColor: AppColors.pinkMagenta,
//                             ),
//                             Spacing.height(16),
//                             OrderSummaryRow(
//                               label: 'Status',
//                               valueCheck: true,
//                               value: 'Collected',
//                               image: "",
//                               valueColor: AppColors.pinkMagenta,
//                             ),
//                           ],
//                         ),
//                       ),
//                       Divider(color: AppColors.lightGray),
//                       Spacing.height(16),
//                       Container(
//                         // color: Colors.grey[50],
//                         child: Column(
//                           children: [
//                             // Pagination Row
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 // Left Arrow
//                                 InkWell(
//                                   onTap: () {
//                                     if (selectedPage > 1) {
//                                       setState(() {
//                                         selectedPage--;
//                                       });
//                                     }
//                                   },
//                                   child: Container(
//                                     padding: const EdgeInsets.all(8),
//                                     child: Icon(
//                                       Icons.chevron_left,
//                                       color: Colors.grey[600],
//                                       size: 20,
//                                     ),
//                                   ),
//                                 ),
//
//                                 const SizedBox(width: 8),
//
//                                 // Page Numbers
//                                 _buildPageButton(1, false),
//                                 const SizedBox(width: 8),
//                                 _buildPageButton(2, true), // Selected page
//                                 const SizedBox(width: 8),
//                                 _buildPageButton(3, false),
//                                 const SizedBox(width: 8),
//                                 _buildPageButton(4, false),
//                                 const SizedBox(width: 16),
//
//                                 // Dots
//                                 Text(
//                                   '...',
//                                   style: TextStyle(
//                                     color: Colors.grey[600],
//                                     fontSize: 16,
//                                   ),
//                                 ),
//
//                                 const SizedBox(width: 16),
//
//                                 // Last page (50)
//                                 _buildPageButton(50, false),
//
//                                 const SizedBox(width: 8),
//
//                                 // Right Arrow
//                                 InkWell(
//                                   onTap: () {
//                                     setState(() {
//                                       selectedPage++;
//                                     });
//                                   },
//                                   child: Container(
//                                     padding: const EdgeInsets.all(8),
//                                     child: Icon(
//                                       Icons.chevron_right,
//                                       color: Colors.grey[600],
//                                       size: 20,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//
//                             Padding(
//                               padding: AppDimensions.paddingAllMedium,
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text(
//                                     'Show result:',
//                                     style: TextStyle(
//                                       color: Colors.grey[600],
//                                       fontSize: 14,
//                                     ),
//                                   ),
//
//                                   // Dropdown
//                                   Container(
//                                     padding: const EdgeInsets.symmetric(
//                                         horizontal: 12, vertical: 8),
//                                     decoration: BoxDecoration(
//                                       color: AppColors.backGroundColor,
//                                       border:
//                                           Border.all(color: Colors.grey[300]!),
//                                       borderRadius: BorderRadius.circular(4),
//                                     ),
//                                     child: DropdownButtonHideUnderline(
//                                       child: DropdownButton<int>(
//                                         value: showResultCount,
//                                         isDense: true,
//                                         icon: Icon(
//                                           Icons.keyboard_arrow_down,
//                                           color: Colors.grey[600],
//                                           size: 18,
//                                         ),
//                                         style: const TextStyle(
//                                           color: Colors.black,
//                                           fontSize: 14,
//                                         ),
//                                         items:
//                                             [4, 8, 12, 16, 20].map((int value) {
//                                           return DropdownMenuItem<int>(
//                                             value: value,
//                                             child: Text(value.toString()),
//                                           );
//                                         }).toList(),
//                                         onChanged: (int? newValue) {
//                                           setState(() {
//                                             showResultCount = newValue!;
//                                           });
//                                         },
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 )
//               ],
//             ),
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
//           color: isSelected ? AppColors.softPinkBackground : Colors.transparent,
//           // color: isSelected ? Colors.green : Colors.transparent,
//           borderRadius: BorderRadius.circular(4),
//         ),
//         child: Center(
//           child: Text(
//             pageNumber.toString(),
//             style: TextStyle(
//               color: isSelected ? AppColors.pinkMagenta : Colors.grey[700],
//               // color: isSelected ? Colors.white : Colors.grey[700],
//               fontSize: 14,
//               fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   void showProductOrderDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return const ProductOrderDetailsDialog(
//           userId: '2568559',
//           date: '02/06/2025',
//           time: '3:58 PM',
//           paymentStatus: 'Paid',
//           barcode: '1234567890123',
//         );
//       },
//     );
//   }
// }
//
// class OrderSummaryRow extends StatelessWidget {
//   final String label;
//   final String value;
//   final Color labelColor;
//   final Color valueColor;
//   final FontWeight labelWeight;
//   final FontWeight valueWeight;
//   final double? fontSize;
//   final String? image;
//   final String? endImage;
//   final Color? imageColor;
//   final Color? valueBoxColor;
//   final bool valueCheck;
//
//   const OrderSummaryRow({
//     super.key,
//     required this.label,
//     required this.value,
//     this.labelColor = AppColors.blueLightGray,
//     this.valueColor = AppColors.buttonColor,
//     this.labelWeight = AppFontWeights.medium,
//     this.valueWeight = AppFontWeights.semiBold,
//     this.fontSize,
//     this.image,
//     this.imageColor,
//     this.endImage,
//     this.valueCheck = false,
//     this.valueBoxColor,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         CommonText(
//           text: label,
//           fontSize: fontSize ?? AppDimensions.fontMedium,
//           fontWeight: labelWeight,
//           color: labelColor,
//         ),
//         Spacing.width(3),
//         Padding(
//           padding: EdgeInsets.only(top: 3.h),
//           child: (image == null || image!.trim().isEmpty)
//               ? SizedBox.shrink()
//               : getSvgImage(image ?? "",
//                   color: imageColor ?? AppColors.pinkMagenta),
//         ),
//         Spacer(),
//         Padding(
//           padding: EdgeInsets.only(top: 3.h),
//           child:(endImage == null || endImage!.trim().isEmpty)
//               ? SizedBox.shrink()
//               :  getSvgImage(endImage ?? ""),
//         ),
//         Spacing.width(4),
//         valueCheck == true
//             ? Container(
//                 decoration: BoxDecoration(
//                   color: valueBoxColor ?? AppColors.mediumGreen,
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Padding(
//                   padding:
//                       EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//                   child: CommonText(
//                     text: value,
//                     fontSize: fontSize ?? AppDimensions.fontMedium,
//                     fontWeight: valueWeight,
//                     color: valueColor,
//                   ),
//                 ),
//               )
//             : CommonText(
//                 text: value,
//                 fontSize: fontSize ?? AppDimensions.fontMedium,
//                 fontWeight: valueWeight,
//                 color: valueColor,
//               ),
//       ],
//     );
//   }
// }
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/controller/order/farmer_admin_orders_model.dart';
import 'package:ege_main_app/farmer/controller/products/farmer_products_controller.dart';
import 'package:ege_main_app/farmer/screen/product_details/product_order_details_dialog.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../background_container_screen.dart';

/// Added 15/09
class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  final FProductsController fProductsController = Get.put(FProductsController());

  final TextEditingController searchController = TextEditingController();
  String selectedTimeFilter = AppTexts.allTime;
  int selectedPage = 2;

  final List<Order> orders = [
    Order(
      productName: 'Tomatoes',
      orderNumber: '#32568547',
      price: '£10.10/kg',
      stock: '234kg',
      totalBilling: '£2,663.40',
      date: 'Apr 24, 2025',
      paymentStatus: 'Paid',
      status: 'Collected',
    ),
    Order(
      productName: 'Tomatoes',
      orderNumber: '#32568548',
      price: '£10.10/kg',
      stock: '234kg',
      totalBilling: '£2,663.40',
      date: 'Apr 25, 2025',
      paymentStatus: 'Paid',
      status: 'Will be collected',
      statusColor: AppColors.mediumOrange,
      statusBoxColor: Color(0xffFFF0E6),
    ),
    Order(
      productName: 'Tomatoes',
      orderNumber: '#32568549',
      price: '£10.10/kg',
      stock: '234kg',
      totalBilling: '£2,663.40',
      date: 'Apr 26, 2025',
      paymentStatus: 'Paid',
      status: 'Collected',
    ),
  ];

  @override
  void initState() {
    fProductsController.getAdminOrders();
    super.initState();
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
        child: SingleChildScrollView(
          padding: AppDimensions.paddingAllXMedium,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText(
                text: AppTexts.transactions,
                fontSize: AppDimensions.fontLarge,
                fontWeight: AppFontWeights.bold,
                color: AppColors.backGroundColor,
              ),
              Spacing.height(20),
              Obx(() {
                return CommonButton(
                  width: double.infinity,
                  text: AppTexts.requestToEdit,
                  fontSize: AppDimensions.fontSmall + 1,
                  backgroundColor: AppColors.pinkMagenta,
                  isLoading: fProductsController.isEditReqLoading.value,
                  onPressed: () {
                    if (fProductsController.adminOrdersList.isEmpty) return;

                    final firstOrder = fProductsController.adminOrdersList.first;
                    if (firstOrder.products.isEmpty) return;

                    final firstProduct = firstOrder.products.first;

                    final requestedChanges = {
                      "name": firstProduct.product.name,
                      "price": firstProduct.price,
                      "quantity": firstProduct.product.totalStockKg ,
                      "description": firstProduct.product.description,
                      "category": firstProduct.product.category,
                    };

                    fProductsController.requestToEditProduct(
                      productId: firstProduct.product.id,
                      requestedChanges: requestedChanges,
                    );
                  },
                );
              }),
              Spacing.height(20),
              _productDetailsCard(),
              Spacing.height(40),
              _ordersOverReviewSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _productDetailsCard() {
    if (fProductsController.adminOrdersList.isEmpty ||
        fProductsController.adminOrdersList.first.products.isEmpty) {
      return Center(
        child: CommonText(
          text: AppTexts.noProductDetailsAvailable,
          color: AppColors.slateGray,
          fontSize: AppDimensions.fontMedium,
          fontWeight: AppFontWeights.medium,
        ),
      );
    }

    final firstProduct = fProductsController.adminOrdersList.first.products.first.product;

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  color: AppColors.softPinkBackground,
                  shape: BoxShape.circle,
                ),
                child: getSvgImage(ImagePath.boxTime, color: AppColors.pinkMagenta),
              ),
              Spacing.width(12),
              CommonText(
                text: AppTexts.productDetails,
                fontSize: AppDimensions.fontXMedium,
                fontWeight: AppFontWeights.semiBold,
                color: AppColors.pinkMagenta,
              ),
            ],
          ),
          Spacing.height(16),
          Container(
            decoration: BoxDecoration(
              color: AppColors.gray,
              borderRadius: BorderRadius.circular(12.r),
            ),
            padding: AppDimensions.paddingAllMedium,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(
                  text: firstProduct.name ?? "Unknown",
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.extraBold,
                  color: AppColors.buttonColor,
                ),
                Spacing.height(4),
                Row(
                  children: [
                    CommonText(
                      text: '${AppTexts.sKU}: ${firstProduct.productSKUs.first}',
                      color: AppColors.slateGray,
                      fontSize: AppDimensions.fontSmall,
                      fontWeight: AppFontWeights.semiBold,
                    ),
                    Spacing.width(8),
                    GestureDetector(
                      onTap: () {
                        final createdAtString = firstProduct.createdAt.toString() ?? "";
                        final dateString = Constant().formatDate(createdAtString);
                        final timeString = Constant().formatTime(createdAtString);

                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return ProductOrderDetailsDialogNew(
                              userId: firstProduct.userId ?? "-",
                              date: dateString,
                              time: timeString,
                              barcode: firstProduct.barcodeImage ?? "",
                            );
                          },
                        );
                      },
                      child: CommonText(
                        text: AppTexts.viewBarcode,
                        color: AppColors.pinkMagenta,
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: AppFontWeights.bold,
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.pinkMagenta,
                      ),
                    ),
                  ],
                ),
                Spacing.height(12),
                CommonText(
                  text: "${AppTexts.todaySRate}: ₹${firstProduct.pricePerKg ?? 0}",
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.extraBold,
                  color: AppColors.buttonColor,
                ),
                Spacing.height(4),
                CommonText(
                  text: '${AppTexts.seasonalCapacity}: ${firstProduct.seasonalCapacity ?? 0}${AppTexts.kg}',
                  color: AppColors.slateGray,
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.semiBold,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _ordersOverReviewSection() {
    return Obx(
      () {
        if (fProductsController.adminOrdersLoading.value) {
          return CommonLoader();
        }

        if (fProductsController.adminOrdersList.isEmpty) {
          return NoDataFound(message: AppTexts.noOrdersFound);
        }

        return Container(
          decoration: BoxDecoration(
              color: AppColors.backGroundColor,
              borderRadius: BorderRadius.circular(12.r)),
          child: Column(
            children: [
              Padding(
                padding: AppDimensions.paddingAllMedium,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        getSvgImage(
                          "shopping_image.svg",
                          color: AppColors.closeColor,
                          height: 20.h,
                          width: 20.w,
                        ),
                        Spacing.width(11),
                        CommonText(
                          text: AppTexts.orderOverview,
                          fontSize: AppDimensions.fontXMedium + 2,
                          fontWeight: AppFontWeights.bold,
                        ),
                      ],
                    ),
                    Spacing.height(16),
                    FCustomTextField(
                      controller: searchController,
                      hintText: AppTexts.searchDot,
                      fillColor: AppColors.gray,
                      prefixIcon: Icons.search_sharp,
                      fillColorCheck: true,
                      focusedPrefixIconColor: AppColors.buttonColor,
                      focusedBorderColor: Colors.transparent,
                      keyboardType: TextInputType.name,
                      onChanged: (value) => fProductsController.onAdminOrderSearchChanged(value),
                    ),
                    Spacing.height(16),
                    Container(
                      width: double.infinity,
                      padding:
                          EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.gray,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: selectedTimeFilter,
                          icon: Icon(Icons.keyboard_arrow_down),
                          items: [
                            'All Time',
                            'Last 7 Days',
                            'Last 30 Days',
                            'Last 3 Months'
                          ]
                              .map((value) => DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  ))
                              .toList(),
                          onChanged: (value) =>
                              setState(() => selectedTimeFilter = value!),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Divider(color: AppColors.lightGray),
              if(fProductsController.filteredAdminOrdersList.isEmpty)
              SizedBox(
                height: 30.h,
                  child: Center(child: NoDataFound(message: AppTexts.noOrdersFoundForYourSearch))),
              ...fProductsController.filteredAdminOrdersList.map((order) {
                return _buildOrderCard(context, order);
              }),
              Divider(color: AppColors.lightGray),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOrderCard(
      BuildContext context, FarmerAdminOrderModel adminOrder) {
    final DateFormat formatter = DateFormat('dd MMM yyyy');

    final product = adminOrder.products.first;

    final List<Map<String, dynamic>> orderDetails = [
      {'label': 'Price', 'value': product.price.toString()},
      {'label': 'Stock', 'value': product.product.totalStockKg.toString()},
      {'label': 'Total Billing', 'value': adminOrder.totalAmount.toString()},
      {'label': 'Date', 'value': formatter.format(adminOrder.createdAt)},
      {
        'label': 'Payment',
        'value': adminOrder.paymentStatus,
        'valueCheck': true,
        'valueColor': AppColors.pinkMagenta,
        'valueBoxColor': adminOrder.paymentStatus == "Paid"
            ? AppColors.softPinkBackground
            : const Color(0xffFFF0E6),
      },
      {
        'label': 'Status',
        'value': adminOrder.status,
        'valueCheck': true,
        'valueColor': adminOrder.status == "Collected"
            ? AppColors.pinkMagenta
            : AppColors.mediumOrange,
        'valueBoxColor': adminOrder.status == "Collected"
            ? AppColors.softPinkBackground
            : const Color(0xffFFF0E6),
      }
    ];

    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingMedium,
          vertical: AppDimensions.paddingSmall.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 20.h,
                width: 20.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.lightGray, width: 1.5.w),
                ),
              ),
              Spacing.width(16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: product.product.name,
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.extraBold,
                    color: AppColors.buttonColor,
                  ),
                  Spacing.height(2),
                  // Row(
                  //   children: [
                  CommonText(
                    text: "#${adminOrder.id}",
                    color: AppColors.slateGray,
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.semiBold,
                  ),
                  Spacing.width(8),
                  InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          final createdAtString = adminOrder.createdAt.toIso8601String() ??
                                  DateTime.now().toIso8601String();

                          final dateString =
                              Constant().formatDate(createdAtString);
                          final timeString =
                              Constant().formatTime(createdAtString);

                          return ProductOrderDetailsDialogNew(
                            userId: product.product.userId,
                            date: dateString,
                            time: timeString,
                            barcode: product.product.barcodeImage,
                          );
                        },
                      );
                    },
                    child: CommonText(
                      text: AppTexts.viewBarcode,
                      color: AppColors.pinkMagenta,
                      fontSize: AppDimensions.fontSmall - 2,
                      fontWeight: AppFontWeights.bold,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.pinkMagenta,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  //   ],
                  // ),
                ],
              ),
            ],
          ),
          Spacing.height(16),
          ...orderDetails.map((detail) => Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: OrderSummaryRow(
                  label: detail['label'],
                  value: detail['value'],
                  valueCheck: detail['valueCheck'] ?? false,
                  valueColor: detail['valueColor'] ?? AppColors.buttonColor,
                  valueBoxColor: detail['valueBoxColor'],
                ),
              )),
          Divider(color: AppColors.lightGray),
        ],
      ),
    );
  }

// Widget _buildOrderCard(FarmerAdminOrderModel adminOrder) {
  //   final DateFormat formatter = DateFormat('dd MMM yyyy');
  //
  //   final List<Map<String, dynamic>> orderDetails = [
  //     {'label': 'Price', 'value': adminOrder.products.first.price.toString()},
  //     {'label': 'Stock', 'value': adminOrder.products.first.product.totalStockKg.toString()},
  //     {'label': 'Total Billing', 'value': adminOrder.totalAmount.toString()},
  //     {'label': 'Date', 'value': formatter.format(adminOrder.createdAt)},
  //     {'label': 'Payment', 'value': adminOrder.paymentStatus, 'valueCheck': true, 'valueColor': AppColors.pinkMagenta},
  //     {'label': 'Status', 'value': adminOrder.status, 'valueCheck': true}
  //   ];
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Padding(
  //         padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium),
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Row(
  //               children: [
  //                 Container(
  //                   height: 20.h,
  //                   width: 20.w,
  //                   decoration: BoxDecoration(
  //                     shape: BoxShape.circle,
  //                     border: Border.all(color: Color(0xffCBD5E0)),
  //                   ),
  //                 ),
  //                 Spacing.width(16),
  //                 Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   children: [
  //                     CommonText(
  //                       text: adminOrder.products.first.product.name,
  //                       fontSize: AppDimensions.fontMedium,
  //                       fontWeight: AppFontWeights.bold,
  //                       color: AppColors.buttonColor,
  //                     ),
  //                     Spacing.height(2),
  //                     // Row(
  //                     //   children: [
  //                         CommonText(
  //                           text: adminOrder.id,
  //                           color: AppColors.slateGray,
  //                           fontSize: AppDimensions.fontMedium,
  //                           fontWeight: AppFontWeights.medium,
  //                         ),
  //                         CommonText(
  //                           text: 'View Barcode',
  //                           color: AppColors.pinkMagenta,
  //                           fontSize: AppDimensions.fontMedium,
  //                           fontWeight: AppFontWeights.bold,
  //                           decoration: TextDecoration.underline,
  //                           decorationColor: AppColors.pinkMagenta,
  //                         ),
  //                     //   ],
  //                     // ),
  //                   ],
  //                 ),
  //               ],
  //             ),
  //             Spacing.height(25),
  //             ...orderDetails.map((detail) => Padding(
  //               padding: EdgeInsets.only(bottom: 16.h),
  //               child: OrderSummaryRow(
  //                 label: detail['label'],
  //                 value: detail['value'],
  //                 valueCheck: detail['valueCheck'] ?? false,
  //                 valueColor: detail['valueColor'] ?? AppColors.buttonColor,
  //                 valueBoxColor: detail['valueBoxColor'],
  //               ),
  //             )),
  //           ],
  //         ),
  //       ),
  //       Divider(color: AppColors.lightGray),
  //     ],
  //   );
  // }
}

class OrderSummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color labelColor;
  final Color valueColor;
  final FontWeight labelWeight;
  final FontWeight valueWeight;
  final double? fontSize;
  final String? image;
  final String? endImage;
  final Color? imageColor;
  final Color? valueBoxColor;
  final bool valueCheck;

  const OrderSummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.labelColor = AppColors.blueLightGray,
    this.valueColor = AppColors.buttonColor,
    this.labelWeight = AppFontWeights.semiBold,
    this.valueWeight = AppFontWeights.extraBold,
    this.fontSize,
    this.image,
    this.imageColor,
    this.endImage,
    this.valueCheck = false,
    this.valueBoxColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CommonText(
          text: label,
          fontSize: fontSize ?? AppDimensions.fontMedium,
          fontWeight: labelWeight,
          color: labelColor,
        ),
        Spacing.width(3),
        Padding(
          padding: EdgeInsets.only(top: 3.h),
          child: (image == null || image!.trim().isEmpty)
              ? SizedBox.shrink()
              : getSvgImage(image ?? "",
                  color: imageColor ?? AppColors.pinkMagenta),
        ),
        Spacer(),
        Padding(
          padding: EdgeInsets.only(top: 3.h),
          child: (endImage == null || endImage!.trim().isEmpty)
              ? SizedBox.shrink()
              : getSvgImage(endImage ?? ""),
        ),
        Spacing.width(4),
        valueCheck == true
            ? Container(
                decoration: BoxDecoration(
                  color: valueBoxColor ?? AppColors.mediumGreen,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  child: CommonText(
                    text: value,
                    fontSize: fontSize ?? AppDimensions.fontMedium,
                    fontWeight: valueWeight,
                    color: valueColor,
                  ),
                ),
              )
            : CommonText(
                text: value,
                fontSize: fontSize ?? AppDimensions.fontMedium,
                fontWeight: valueWeight,
                color: valueColor,
              ),
      ],
    );
  }
}

class Order {
  final String productName;
  final String orderNumber;
  final String price;
  final String stock;
  final String totalBilling;
  final String date;
  final String paymentStatus;
  final String status;
  final Color statusColor;
  final Color? statusBoxColor;

  Order({
    required this.productName,
    required this.orderNumber,
    required this.price,
    required this.stock,
    required this.totalBilling,
    required this.date,
    required this.paymentStatus,
    required this.status,
    this.statusColor = AppColors.pinkMagenta,
    this.statusBoxColor,
  });
}
