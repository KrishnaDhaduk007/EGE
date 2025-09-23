// import 'package:ege_main_app/customer/controller/check_out/check_out_controller.dart';
// import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
// import 'package:ege_main_app/customer/controller/search/search_controller.dart';
// import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
// import 'package:ege_main_app/customer/web/widgets/c_web_order_summary_card.dart';
// import 'package:ege_main_app/customer/web/widgets/c_web_wishList_product_bag_card.dart';
// import 'package:ege_main_app/customer/web/widgets/c_wishlist_header_filter_bar.dart';
// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/common_web_appbar.dart';
// import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/demo.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// import '../../../widgets/constant_widget.dart';
//
// class CWishlistBagScreen extends StatefulWidget {
//   const CWishlistBagScreen({super.key});
//
//   @override
//   State<CWishlistBagScreen> createState() => _CWishlistBagScreenState();
// }
//
// class _CWishlistBagScreenState extends State<CWishlistBagScreen> {
//   final ProfileController profileController = Get.put(ProfileController());
//   final ProductSearchController searchController =
//       Get.put(ProductSearchController());
//   final WishListController wishListController = Get.put(WishListController());
//   final CheckOutController checkOutController = Get.put(CheckOutController());
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final isTabletOrMobile = constraints.maxWidth < 900;
//         return Scaffold(
//           backgroundColor: AppColors.backGroundColor,
//           body: SingleChildScrollView(
//             padding: AppDimensions.paddingAllMedium,
//             child: Center(
//               child: ConstrainedBox(
//                 constraints: BoxConstraints(maxWidth: 1200.w),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CommonWebAppbar(
//                       controller: searchController.searchValueController,
//                       focusNode: searchController.searchFocusNode,
//                       padding: EdgeInsets.zero,
//                       onChanged: (val) {},
//                     ),
//                     Spacing.height(34),
//                     // Row(
//                     //   children: [
//                     //     CommonText(
//                     //       text: "Bag",
//                     //       fontSize: AppDimensions.fontXLarge32,
//                     //       fontWeight: AppFontWeights.bold,
//                     //       color: AppColors.buttonColor,
//                     //     ),
//                     //     Spacer(),
//                     //     Obx(
//                     //       () {
//                     //         return CommonWishlistFilterBar(
//                     //           filters: [
//                     //             "All",
//                     //             "Sort By",
//                     //             "Categories",
//                     //             "Discount"
//                     //           ],
//                     //           showArrowList: [false, true, true, true],
//                     //           filterOptionsList: [
//                     //             [],
//                     //             [
//                     //               "Latest Saved",
//                     //               "Most Reviews",
//                     //               "Highest Price",
//                     //               'Lowest Price',
//                     //               'Most Purchases'
//                     //             ],
//                     //             ['Fruits', 'Vegetables', 'Dairy'],
//                     //             [],
//                     //           ],
//                     //           selectedIndex:
//                     //               wishListController.selectedIndex.value,
//                     //           selectedSortOption: wishListController
//                     //               .selectedWishListOption.value,
//                     //           onFilterTap: (index) {
//                     //             wishListController.selectedIndex.value = index;
//                     //           },
//                     //           onOptionSelected: (filterIndex, optionIndex) {
//                     //             wishListController
//                     //                 .selectedWishListOption.value = optionIndex;
//                     //           },
//                     //         );
//                     //       },
//                     //     ),
//                     //   ],
//                     // ),
//                   CommonWishlistFilterBar1(
//                     title: 'Wishlist',
//                     selectedSort: wishListController.selectedSort,
//                     selectedCategory: wishListController.selectedCategory,
//                     selectedDiscount: wishListController.selectedDiscount,
//                     sortOptions: wishListController.sortOptions,
//                     discountOptions: wishListController.discountOptions,
//                     categoryOptions: wishListController.categoryOptions,
//                     onSortChanged: (val) => wishListController.selectedSort.value = val,
//                     onCategoryChanged: (val) => wishListController.selectedCategory.value = val,
//                     onDiscountChanged: (val) => wishListController.selectedDiscount.value = val,
//                   ),
//                     Spacing.height(50),
//                     isTabletOrMobile
//                         ? Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               _buildLeftSection(),
//                               Spacing.height(24),
//                               _buildRightSection(),
//                             ],
//                           )
//                         : Row(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Expanded(child: _buildLeftSection()),
//                               Spacing.width(50),
//                               Expanded(child: _buildRightSection()),
//                             ],
//                           ),
//                     Spacing.height(90),
//                     CommonWebFooter(padding: EdgeInsets.zero),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildLeftSection1() {
//     return Column(
//       children: [
//         ...List.generate(wishListController.products.length, (index) {
//           final item = wishListController.products[index];
//           return Padding(
//             padding:
//                 EdgeInsets.symmetric(vertical: AppDimensions.paddingMedium - 4),
//             child: Column(
//               children: [
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Image.network(
//                       "https://www.ecoponic.in/cdn/shop/files/pngwing.com-17.png?v=1690186899",
//                       width: 64.w,
//                       height: 64.h,
//                       fit: BoxFit.cover,
//                     ),
//                     Spacing.width(16),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               CommonText(
//                                 text: item['name']!,
//                                 fontSize: AppDimensions.fontLarge,
//                                 fontWeight: AppFontWeights.bold,
//                                 color: AppColors.buttonColor,
//                               ),
//                               Spacing.width(4),
//                               getSvgImage(
//                                 "low_carbon_green.svg",
//                                 height: 34.h,
//                                 width: 34.w,
//                                 color: AppColors.greenColor,
//                               ),
//                             ],
//                           ),
//                           Spacing.height(4),
//                           CommonText(
//                             text: item['quantity']!,
//                             fontSize: AppDimensions.fontMedium,
//                             color: AppColors.buttonColor,
//                             fontWeight: AppFontWeights.bold,
//                           ),
//                           Spacing.height(16),
//                           CommonText(
//                             text: item['price']!,
//                             fontSize: AppDimensions.fontLarge - 2,
//                             fontWeight: AppFontWeights.bold,
//                             color: AppColors.buttonColor,
//                           ),
//                         ],
//                       ),
//                     ),
//                     Obx(() {
//                       return Column(
//                         children: [
//                           Row(
//                             children: [
//                               GestureDetector(
//                                 onTap: () =>
//                                     wishListController.toggleFavorite(index),
//                                 child: Container(
//                                   padding: EdgeInsets.all(
//                                       AppDimensions.paddingSmall),
//                                   decoration: BoxDecoration(
//                                     color: AppColors.lightXXGray,
//                                     borderRadius: BorderRadius.circular(10.r),
//                                   ),
//                                   child: Icon(
//                                     wishListController.favorites[index]
//                                         ? Icons.favorite
//                                         : Icons.favorite_border,
//                                     size: 25.r,
//                                     color: AppColors.buttonColor,
//                                   ),
//                                 ),
//                               ),
//                               Spacing.width(8),
//                               InkWell(
//                                 onTap: () {},
//                                 child: Container(
//                                   padding: EdgeInsets.all(
//                                       AppDimensions.paddingSmall),
//                                   decoration: BoxDecoration(
//                                     color: AppColors.alertRed.withOpacity(0.1),
//                                     borderRadius: BorderRadius.circular(10.r),
//                                   ),
//                                   child: getSvgImage(
//                                     "delete_icon.svg",
//                                     color: AppColors.alertRed,
//                                     height: 34.h,
//                                     width: 34.w,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Spacing.height(12),
//                           Row(
//                             children: [
//                               GestureDetector(
//                                 onTap: () =>
//                                     wishListController.decrement(index),
//                                 child: Container(
//                                   padding: EdgeInsets.all(
//                                       AppDimensions.paddingSmall - 2),
//                                   decoration: BoxDecoration(
//                                     border:
//                                         Border.all(color: AppColors.lightGray),
//                                     borderRadius: BorderRadius.circular(8.r),
//                                   ),
//                                   child: Icon(
//                                     Icons.remove,
//                                     size: 22.r,
//                                     color: AppColors.blueLightGray,
//                                   ),
//                                 ),
//                               ),
//                               Spacing.width(12),
//                               CommonText(
//                                 text: '${wishListController.quantities[index]}',
//                                 fontSize: AppDimensions.fontSmall,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               Spacing.width(12),
//                               GestureDetector(
//                                 onTap: () =>
//                                     wishListController.increment(index),
//                                 child: Container(
//                                   padding: EdgeInsets.all(
//                                       AppDimensions.paddingSmall - 2),
//                                   decoration: BoxDecoration(
//                                     border:
//                                         Border.all(color: AppColors.lightGray),
//                                     borderRadius: BorderRadius.circular(8.r),
//                                   ),
//                                   child: Icon(
//                                     Icons.add,
//                                     size: 22.r,
//                                     color: AppColors.buttonColor,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       );
//                     }),
//                   ],
//                 ),
//                 if (index != wishListController.products.length - 1) ...[
//                   Spacing.height(26),
//                   Divider(height: 1.h, color: AppColors.lightGray),
//                 ],
//               ],
//             ),
//           );
//         }),
//         Spacing.height(20),
//       ],
//     );
//   }
//
//   Widget _buildLeftSection() {
//     return WishListProductListCard(
//       products: wishListController.products,
//       quantities: wishListController.quantities,
//       favorites: wishListController.favorites,
//       onIncrement: wishListController.increment,
//       onDecrement: wishListController.decrement,
//       onToggleFavorite: wishListController.toggleFavorite,
//       onDelete: (index) {
//         wishListController.products.removeAt(index);
//         wishListController.quantities.removeAt(index);
//         wishListController.favorites.removeAt(index);
//       },
//     );
//   }
//
//   Widget _buildRightSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _carbonSavingInfo(),
//         Spacing.height(18),
//         Obx(
//           () {
//             if (!wishListController.isCheckoutTapped.value) {
//               return SizedBox.shrink();
//             }
//             return Column(
//               children: [
//                 Row(
//                   children: [
//                     CommonText(
//                       text: 'Payment Method',
//                       fontSize: AppDimensions.fontXMedium + 2,
//                       fontWeight: AppFontWeights.bold,
//                       color: AppColors.buttonColor,
//                     ),
//                     Spacer(),
//                     CommonText(
//                       text: 'View All',
//                       fontSize: AppDimensions.fontXMedium,
//                       fontWeight: AppFontWeights.bold,
//                       color: AppColors.darkOrange,
//                     ),
//                   ],
//                 ),
//                 Spacing.height(20),
//                 Column(
//                   children: List.generate(
//                       checkOutController.paymentMethods.length, (index) {
//                     final method = checkOutController.paymentMethods[index];
//                     return Obx(
//                       () {
//                         return GestureDetector(
//                           onTap: () {
//                             setState(() {
//                               checkOutController.selectedPaymentMethod.value =
//                                   method['title'];
//                             });
//                           },
//                           child: Container(
//                             margin: EdgeInsets.only(bottom: 15.h),
//                             padding: EdgeInsets.symmetric(vertical: 16.h),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(12.r),
//                               border: Border.all(
//                                 color: AppColors.lightGray,
//                               ),
//                             ),
//                             child: Row(
//                               children: [
//                                 Spacing.width(12),
//
//                                 Container(
//                                   padding: EdgeInsets.all(12.r),
//                                   decoration: BoxDecoration(
//                                     color: AppColors.lightXXGray,
//                                     shape: BoxShape.circle,
//                                   ),
//                                   child: getSvgImage(
//                                     method['image'],
//                                     height: 40.h,
//                                     width: 40.w,
//                                   ),
//                                 ),
//                                 Spacing.width(12),
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       CommonText(
//                                         text: method['title'],
//                                         fontSize: AppDimensions.fontMedium,
//                                         fontWeight: AppFontWeights.bold,
//                                       ),
//                                       SizedBox(height: 4.h),
//                                       CommonText(
//                                         text: method['subtitle'],
//                                         fontSize: AppDimensions.fontSmall,
//                                         color: AppColors.blueLightGray,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//
//                                 // Radio Button
//                                 Radio<String>(
//                                   value: method['title'],
//                                   groupValue: checkOutController
//                                       .selectedPaymentMethod.value,
//                                   onChanged: (value) {
//                                     setState(() {
//                                       checkOutController
//                                           .selectedPaymentMethod.value = value!;
//                                     });
//                                   },
//                                   activeColor: AppColors.buttonColor,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     );
//                   }),
//                 ),
//                 Spacing.height(8),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     CommonText(
//                       text: 'Billing Address',
//                       fontSize: AppDimensions.fontXMedium,
//                       fontWeight: AppFontWeights.bold,
//                     ),
//                     CommonText(
//                       text: 'Add New',
//                       fontSize: AppDimensions.fontMedium,
//                       fontWeight: AppFontWeights.bold,
//                       color: AppColors.darkOrange,
//                     ),
//                   ],
//                 ),
//                 Spacing.height(20),
//                 Column(
//                   children: List.generate(
//                       checkOutController.billingAddress.length, (index) {
//                     final method = checkOutController.billingAddress[index];
//
//                     return Obx(
//                       () {
//                         return GestureDetector(
//                           onTap: () {
//                             checkOutController.selectedBillingAddress.value =
//                                 method['title'];
//                           },
//                           child: Container(
//                             margin: EdgeInsets.only(bottom: 15.h),
//                             padding: EdgeInsets.symmetric(vertical: 16.h),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(12.r),
//                               border: Border.all(
//                                 color: AppColors.lightGray,
//                               ),
//                             ),
//                             child: Row(
//                               children: [
//                                 Spacing.width(16),
//                                 Container(
//                                   width: 48.h,
//                                   height: 48.w,
//                                   decoration: BoxDecoration(
//                                     color: AppColors.lightXXGray,
//                                     shape: BoxShape.circle,
//                                   ),
//                                   child: Icon(
//                                     method['icon'],
//                                     color: method['iconColor'],
//                                     size: 20.sp,
//                                   ),
//                                 ),
//                                 Spacing.width(12),
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       CommonText(
//                                         text: method['title'],
//                                         fontSize: AppDimensions.fontMedium,
//                                         fontWeight: AppFontWeights.bold,
//                                       ),
//                                       SizedBox(height: 4.h),
//                                       CommonText(
//                                         text: method['subtitle'],
//                                         fontSize: AppDimensions.fontSmall,
//                                         color: AppColors.blueLightGray,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 Radio<String>(
//                                   value: method['title'],
//                                   groupValue: checkOutController
//                                       .selectedBillingAddress.value,
//                                   onChanged: (value) {
//                                     setState(() {
//                                       checkOutController.selectedBillingAddress
//                                           .value = value!;
//                                     });
//                                   },
//                                   activeColor: AppColors.buttonColor,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     );
//                   }),
//                 ),
//                 Spacing.height(5),
//                 _voucherSection(),
//               ],
//             );
//           },
//         ),
//         Spacing.height(20),
//         OrderSummaryCard(
//           orderSummaryTitle: 'Order Summary',
//           subtotal: "-\$96.97",
//           discount: "-\$10.00",
//           subscriptionBenefit: "\$0.00",
//           deliveryFee: "Free",
//           carbonImpact: "-\$5.00",
//         ),
//         Spacing.height(30),
//         Obx(() {
//           if (!wishListController.isCheckoutTapped.value) {
//             return Column(
//               children: [
//                 _voucherSection(),
//                 Spacing.height(18),
//               ],
//             );
//           } else {
//             return SizedBox.shrink();
//           }
//         }),
//         Row(
//           children: [
//             Expanded(
//               child: SizedBox(
//                 height: 60.h,
//                 child: TextField(
//                   controller: wishListController.promoCodeController,
//                   keyboardType: TextInputType.text,
//                   onChanged: (value) {},
//                   decoration: InputDecoration(
//                     hintText: 'Enter promo code',
//                     hintStyle: TextStyle(
//                       color: AppColors.grayColorWild,
//                       fontSize: AppDimensions.fontMedium,
//                       fontWeight: AppFontWeights.normal,
//                     ),
//                     contentPadding: EdgeInsets.symmetric(
//                       horizontal: 20.w,
//                       vertical: 12.h,
//                     ),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(50.r),
//                       borderSide: BorderSide(
//                         color: AppColors.lightXGray,
//                         width: 1.w,
//                       ),
//                     ),
//                     enabledBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(50.r),
//                       borderSide: BorderSide(
//                         color: AppColors.lightXGray,
//                         width: 1.w,
//                       ),
//                     ),
//                     focusedBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(50.r),
//                       borderSide: BorderSide(
//                         color: AppColors.buttonColor,
//                         width: 1.w,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             Spacing.width(12),
//             SizedBox(
//               height: 54.h,
//               width: 141.w,
//               child: CommonButton(
//                 text: 'Apply',
//                 textColor: AppColors.backGroundColor,
//                 backgroundColor: AppColors.lightGray,
//                 onPressed: () {},
//               ),
//             ),
//           ],
//         ),
//         Spacing.height(18),
//         Obx(
//           () {
//             final isTapped = wishListController.isCheckoutTapped.value;
//             return CommonButton(
//               backgroundColor: AppColors.buttonColor,
//               width: double.infinity,
//               text: isTapped ? 'Place Your Order' : 'Checkout (3)',
//               textColor: AppColors.backGroundColor,
//               onPressed: () {
//                 if (!isTapped) {
//                   wishListController.isCheckoutTapped.value = true;
//                 } else {
//                   print('Placing Order...');
//                 }
//               },
//             );
//           },
//         )
//       ],
//     );
//   }
//
//   Widget _carbonSavingInfo() {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.symmetric(
//         horizontal: AppDimensions.paddingMedium - 4,
//         vertical: AppDimensions.paddingMedium - 4,
//       ),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//             AppColors.darkGreen,
//             AppColors.darkGreen.withOpacity(0.7),
//           ],
//           begin: Alignment.centerLeft,
//           end: Alignment.centerRight,
//         ),
//         borderRadius: BorderRadius.circular(50.r),
//       ),
//       child: Row(
//         children: [
//           getSvgImage("carbon.svg"),
//           Spacing.width(8),
//           CommonText(
//             text: "You're saving 2.5kg CO₂ on this order",
//             color: AppColors.backGroundColor,
//             fontSize: AppDimensions.fontMedium,
//             fontWeight: FontWeight.w500,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _summaryRow(String title, String value, {Color? color}) {
//     return Row(
//       children: [
//         CommonText(
//           text: title,
//           color: AppColors.blueLightGray,
//           fontSize: AppDimensions.fontXMedium,
//           fontWeight: AppFontWeights.medium,
//         ),
//         Spacer(),
//         CommonText(
//           text: value,
//           color: color ?? AppColors.buttonColor,
//           fontSize: AppDimensions.fontXMedium + 2,
//           fontWeight: AppFontWeights.bold,
//         ),
//       ],
//     );
//   }
//
//   Widget _carbonImpactRow() {
//     return Row(
//       children: [
//         CommonText(
//           text: "Carbon Impact",
//           color: AppColors.darkGreen,
//           fontSize: AppDimensions.fontXMedium,
//           fontWeight: AppFontWeights.medium,
//         ),
//         Spacing.width(4),
//         getSvgImage(
//           "low_carbon_green.svg",
//           height: 34.h,
//           width: 34.w,
//           color: AppColors.greenColor,
//         ),
//         Spacer(),
//         CommonText(
//           text: "-\$5.00",
//           color: AppColors.darkGreen,
//           fontSize: AppDimensions.fontXMedium + 2,
//           fontWeight: AppFontWeights.bold,
//         ),
//       ],
//     );
//   }
//
//   Widget _voucherSection() {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.symmetric(
//         horizontal: AppDimensions.paddingMedium - 4,
//         vertical: AppDimensions.paddingSmall - 4,
//       ),
//       decoration: BoxDecoration(
//         color: AppColors.backGroundColor,
//         borderRadius: BorderRadius.circular(50.r),
//         border: Border.all(
//           color: AppColors.lightXGray,
//           width: 1.w,
//         ),
//       ),
//       child: Row(
//         children: [
//           getSvgImage("ticket-discount.svg", color: AppColors.darkOrange),
//           Spacing.width(12),
//           CommonText(
//             text: "1 Voucher Used",
//             color: AppColors.buttonColor,
//             fontSize: AppDimensions.fontXMedium - 2,
//             fontWeight: AppFontWeights.bold,
//           ),
//           Spacer(),
//           Container(
//             padding: EdgeInsets.all(8.r),
//             decoration: BoxDecoration(
//               color: AppColors.backGroundColor,
//               borderRadius: BorderRadius.circular(50.r),
//               border: Border.all(
//                 color: AppColors.successGreen,
//                 width: 1.w,
//               ),
//             ),
//             child: CommonText(
//               text: "Discount \$10",
//               color: AppColors.successGreen,
//               fontSize: AppDimensions.fontMedium - 2,
//               fontWeight: AppFontWeights.medium,
//             ),
//           ),
//           Spacing.width(8),
//           Icon(
//             Icons.arrow_forward_ios,
//             color: AppColors.blueLightGray,
//             size: 25.r,
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:ege_main_app/customer/controller/check_out/check_out_controller.dart';
import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_order_summary_card.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_wishList_product_bag_card.dart';
import 'package:ege_main_app/customer/web/widgets/c_wishlist_header_filter_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/common_web_appbar.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../web_updated/c_web_widget/c_web_common_header_widget.dart';
import '../../../web_updated/c_web_widget/c_web_trending_now_section.dart';
import '../../../widgets/constant_widget.dart';

class CWishlistBagScreen extends StatefulWidget {
  const CWishlistBagScreen({super.key});

  @override
  State<CWishlistBagScreen> createState() => _CWishlistBagScreenState();
}

class _CWishlistBagScreenState extends State<CWishlistBagScreen> {
  // final profileController = Get.find<ProfileController>();
  // final searchController = Get.find<ProductSearchController>();
  // final wishListController = Get.find<WishListController>();
  // final checkOutController = Get.find<CheckOutController>();
  final ProfileController profileController = Get.put(ProfileController());
  final ProductSearchController searchController =
      Get.put(ProductSearchController());
  final WishListController wishListController = Get.put(WishListController());
  final CheckOutController checkOutController = Get.put(CheckOutController());

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTabletOrMobile = constraints.maxWidth < 900;
        return Scaffold(
          backgroundColor: AppColors.backGroundColor,
          body: SingleChildScrollView(
            // padding: AppDimensions.paddingAllMedium,
            child: Column(
              children: [
                CommonHeaderWidget(
                  isTopBanner: true,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // CommonWebAppbar(
                      //   controller: searchController.searchValueController,
                      //   focusNode: searchController.searchFocusNode,
                      //   padding: EdgeInsets.zero,
                      //   onChanged: (val) {},
                      // ),
                      // CommonWebAppbar(
                      //   controller: searchController.searchValueController,
                      //   focusNode: searchController.searchFocusNode,
                      //   onChanged: searchController.onTextChanged,
                      //   searchItems: searchController.performSearch(searchController.searchText.value),
                      //   onSearchItemSelected: (item) {
                      //     searchController.onSearchSubmitted(item.title);
                      //   },
                      //   padding: EdgeInsets.zero,
                      //   bagTap: () {},
                      //   notificationTap: () {},
                      // ),
                      Spacing.height(34),
                      isTabletOrMobile
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                _buildLeftSection(),
                                Spacing.height(24),
                                _buildRightSection(),
                              ],
                            )
                          : Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CommonText(
                                    text: "Bag",
                                    fontSize: AppDimensions.fontMedium,
                                    color: AppColors.buttonColor,
                                    fontWeight: AppFontWeights.bold,
                                  ),
                                  Spacing.height(20),
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(child: _buildLeftSection()),
                                      Spacing.width(50),
                                      Expanded(
                                          child: Column(
                                        children: [
                                          _buildRightSection(),
                                        ],
                                      )),
                                    ],
                                  ),
                                  Spacing.height(20),
                                  TrendingNowSection(
                                    titleText: "Recommended Products",
                                    isGridView: true,
                                    isCarbonView: false,
                                  ),
                                ],
                              ),
                            ),
                      Spacing.height(90),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
                        child: CommonWebFooter(padding: EdgeInsets.zero),
                      ),
                      Spacing.height(20),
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

  Widget _buildLeftSection() {
    return // In parent widget
        WishListProductListCard(
      products: wishListController.products,
      // products: wishListController.products.value,
      quantities: wishListController.quantities,
      favorites: wishListController.favorites,
      onIncrement: wishListController.increment,
      onDecrement: wishListController.decrement,
      onToggleFavorite: wishListController.toggleFavorite,
      onDelete: (index) {
        wishListController.products.removeAt(index);
        wishListController.quantities.removeAt(index);
        wishListController.favorites.removeAt(index);
      },
    );
  }

  Widget _buildRightSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Spacing.height(18),
        // Obx(
        //   () {
        //     if (!wishListController.isCheckoutTapped.value) {
        //       return SizedBox.shrink();
        //     }
        //     return Column(
        //       children: [
        //         Row(
        //           children: [
        //             CommonText(
        //               text: 'Payment Method',
        //               fontSize: AppDimensions.fontXMedium + 2,
        //               fontWeight: AppFontWeights.bold,
        //               color: AppColors.buttonColor,
        //             ),
        //             Spacer(),
        //             CommonText(
        //               text: 'View All',
        //               fontSize: AppDimensions.fontXMedium,
        //               fontWeight: AppFontWeights.bold,
        //               color: AppColors.darkOrange,
        //             ),
        //           ],
        //         ),
        //         Spacing.height(20),
        //         Column(
        //           children: List.generate(
        //               checkOutController.paymentMethods.length, (index) {
        //             final method = checkOutController.paymentMethods[index];
        //             return Obx(
        //               () {
        //                 return GestureDetector(
        //                   onTap: () {
        //                     checkOutController.selectedPaymentMethod.value =
        //                         method['title'];
        //                   },
        //                   child: Container(
        //                     margin: EdgeInsets.only(bottom: 15.h),
        //                     padding: EdgeInsets.symmetric(vertical: 16.h),
        //                     decoration: BoxDecoration(
        //                       color: Colors.white,
        //                       borderRadius: BorderRadius.circular(12.r),
        //                       border: Border.all(
        //                         color: AppColors.lightGray,
        //                       ),
        //                     ),
        //                     child: Row(
        //                       children: [
        //                         Spacing.width(12),
        //
        //                         Container(
        //                           padding: EdgeInsets.all(12.r),
        //                           decoration: BoxDecoration(
        //                             color: AppColors.lightXXGray,
        //                             shape: BoxShape.circle,
        //                           ),
        //                           child: getSvgImage(
        //                             method['image'],
        //                             height: 40.h,
        //                             width: 40.w,
        //                           ),
        //                         ),
        //                         Spacing.width(12),
        //                         Expanded(
        //                           child: Column(
        //                             crossAxisAlignment:
        //                                 CrossAxisAlignment.start,
        //                             children: [
        //                               CommonText(
        //                                 text: method['title'],
        //                                 fontSize: AppDimensions.fontMedium,
        //                                 fontWeight: AppFontWeights.bold,
        //                               ),
        //                               SizedBox(height: 4.h),
        //                               CommonText(
        //                                 text: method['subtitle'],
        //                                 fontSize: AppDimensions.fontSmall,
        //                                 color: AppColors.blueLightGray,
        //                               ),
        //                             ],
        //                           ),
        //                         ),
        //
        //                         // Radio Button
        //                         Radio<String>(
        //                           value: method['title'],
        //                           groupValue: checkOutController
        //                               .selectedPaymentMethod.value,
        //                           onChanged: (value) {
        //                             checkOutController
        //                                 .selectedPaymentMethod.value = value!;
        //                           },
        //                           activeColor: AppColors.buttonColor,
        //                         ),
        //                       ],
        //                     ),
        //                   ),
        //                 );
        //               },
        //             );
        //           }),
        //         ),
        //         Spacing.height(8),
        //         Row(
        //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //           children: [
        //             CommonText(
        //               text: 'Billing Address',
        //               fontSize: AppDimensions.fontXMedium,
        //               fontWeight: AppFontWeights.bold,
        //             ),
        //             CommonText(
        //               text: 'Add New',
        //               fontSize: AppDimensions.fontMedium,
        //               fontWeight: AppFontWeights.bold,
        //               color: AppColors.darkOrange,
        //             ),
        //           ],
        //         ),
        //         Spacing.height(20),
        //         Column(
        //           children: List.generate(
        //               checkOutController.billingAddress.length, (index) {
        //             final method = checkOutController.billingAddress[index];
        //
        //             return Obx(
        //               () {
        //                 return GestureDetector(
        //                   onTap: () {
        //                     checkOutController.selectedBillingAddress.value =
        //                         method['title'];
        //                   },
        //                   child: Container(
        //                     margin: EdgeInsets.only(bottom: 15.h),
        //                     padding: EdgeInsets.symmetric(vertical: 16.h),
        //                     decoration: BoxDecoration(
        //                       color: Colors.white,
        //                       borderRadius: BorderRadius.circular(12.r),
        //                       border: Border.all(
        //                         color: AppColors.lightGray,
        //                       ),
        //                     ),
        //                     child: Row(
        //                       children: [
        //                         Spacing.width(16),
        //                         Container(
        //                           width: 48.h,
        //                           height: 48.w,
        //                           decoration: BoxDecoration(
        //                             color: AppColors.lightXXGray,
        //                             shape: BoxShape.circle,
        //                           ),
        //                           child: Icon(
        //                             method['icon'],
        //                             color: method['iconColor'],
        //                             size: 20.sp,
        //                           ),
        //                         ),
        //                         Spacing.width(12),
        //                         Expanded(
        //                           child: Column(
        //                             crossAxisAlignment:
        //                                 CrossAxisAlignment.start,
        //                             children: [
        //                               CommonText(
        //                                 text: method['title'],
        //                                 fontSize: AppDimensions.fontMedium,
        //                                 fontWeight: AppFontWeights.bold,
        //                               ),
        //                               SizedBox(height: 4.h),
        //                               CommonText(
        //                                 text: method['subtitle'],
        //                                 fontSize: AppDimensions.fontSmall,
        //                                 color: AppColors.blueLightGray,
        //                               ),
        //                             ],
        //                           ),
        //                         ),
        //                         Radio<String>(
        //                           value: method['title'],
        //                           groupValue: checkOutController
        //                               .selectedBillingAddress.value,
        //                           onChanged: (value) {
        //                             checkOutController
        //                                 .selectedBillingAddress.value = value!;
        //                           },
        //                           activeColor: AppColors.buttonColor,
        //                         ),
        //                       ],
        //                     ),
        //                   ),
        //                 );
        //               },
        //             );
        //           }),
        //         ),
        //         Spacing.height(5),
        //         _voucherSection(),
        //       ],
        //     );
        //   },
        // ),

        Obx(() {
          if (!wishListController.isCheckoutTapped.value) {
            return SizedBox.shrink();
          }

          return Column(
            children: [
              Row(
                children: [
                  CommonText(
                    text: 'Payment Method',
                    fontSize: AppDimensions.fontXMedium + 2,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.buttonColor,
                  ),
                  Spacer(),
                  CommonText(
                    text: 'View All',
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.darkOrange,
                  ),
                ],
              ),
              Spacing.height(20),
              Column(
                children: List.generate(
                    checkOutController.paymentMethods.length, (index) {
                  final method = checkOutController.paymentMethods[index];
                  return GestureDetector(
                    onTap: () {
                      checkOutController.selectedPaymentMethod.value =
                          method['title'];
                    },
                    child: Container(
                      margin: EdgeInsets.only(bottom: 15.h),
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      decoration: BoxDecoration(
                        color: AppColors.backGroundColor,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: AppColors.lightGray,
                        ),
                      ),
                      child: Row(
                        children: [
                          Spacing.width(12),
                          Container(
                            padding: EdgeInsets.all(12.r),
                            decoration: BoxDecoration(
                              color: AppColors.lightXXGray,
                              shape: BoxShape.circle,
                            ),
                            child: getSvgImage(
                              method['image'],
                              height: 40.h,
                              width: 40.w,
                            ),
                          ),
                          Spacing.width(12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CommonText(
                                  text: method['title'],
                                  fontSize: AppDimensions.fontMedium,
                                  fontWeight: AppFontWeights.bold,
                                ),
                                SizedBox(height: 4.h),
                                CommonText(
                                  text: method['subtitle'],
                                  fontSize: AppDimensions.fontSmall,
                                  color: AppColors.blueLightGray,
                                ),
                              ],
                            ),
                          ),
                          Obx(
                            () => Radio<String>(
                              value: method['title'],
                              groupValue: checkOutController
                                  .selectedPaymentMethod.value,
                              onChanged: (value) {
                                checkOutController.selectedPaymentMethod.value =
                                    value!;
                              },
                              activeColor: AppColors.buttonColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
              Spacing.height(8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CommonText(
                    text: 'Billing Address',
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                  ),
                  CommonText(
                    text: 'Add New',
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.darkOrange,
                  ),
                ],
              ),
              Spacing.height(20),
              Column(
                children: List.generate(
                    checkOutController.billingAddress.length, (index) {
                  final method = checkOutController.billingAddress[index];
                  return Obx(() {
                    return GestureDetector(
                      onTap: () {
                        checkOutController.selectedBillingAddress.value =
                            method['title'];
                      },
                      child: Container(
                        margin: EdgeInsets.only(bottom: 15.h),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        decoration: BoxDecoration(
                          color: AppColors.backGroundColor,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: AppColors.lightGray,
                          ),
                        ),
                        child: Row(
                          children: [
                            Spacing.width(16),
                            Container(
                              width: 48.h,
                              height: 48.w,
                              decoration: BoxDecoration(
                                color: AppColors.lightXXGray,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                method['icon'],
                                color: method['iconColor'],
                                size: 20.sp,
                              ),
                            ),
                            Spacing.width(12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CommonText(
                                    text: method['title'],
                                    fontSize: AppDimensions.fontMedium,
                                    fontWeight: AppFontWeights.bold,
                                  ),
                                  SizedBox(height: 4.h),
                                  CommonText(
                                    text: method['subtitle'],
                                    fontSize: AppDimensions.fontSmall,
                                    color: AppColors.blueLightGray,
                                  ),
                                ],
                              ),
                            ),
                            Radio<String>(
                              value: method['title'],
                              groupValue: checkOutController
                                  .selectedBillingAddress.value,
                              onChanged: (value) {
                                checkOutController
                                    .selectedBillingAddress.value = value!;
                              },
                              activeColor: AppColors.buttonColor,
                            ),
                          ],
                        ),
                      ),
                    );
                  });
                }),
              ),

            ],
          );
        }),
        Spacing.height(20),
        _carbonSavingInfo(),
        Spacing.height(20),
        OrderSummaryCard(
          orderSummaryTitle: 'Order Summary',
          subtotal: "-\$96.97",
          discount: "-\$10.00",
          subscriptionBenefit: "\$0.00",
          deliveryFee: "Free",
          carbonImpact: "-\$5.00",
        ),
        Spacing.height(30),
        Obx(() {
          if (!wishListController.isCheckoutTapped.value) {
            return Column(
              children: [
                _voucherSection(),
                Spacing.height(18),
              ],
            );
          } else {
            return SizedBox.shrink();
          }
        }),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 60.h,
                child: TextField(
                  controller: wishListController.promoCodeController,
                  keyboardType: TextInputType.text,
                  onChanged: (value) {},
                  decoration: InputDecoration(
                    hintText: 'Enter promo code',
                    hintStyle: TextStyle(
                      color: AppColors.grayColorWild,
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.normal,
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 12.h,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50.r),
                      borderSide: BorderSide(
                        color: AppColors.lightXGray,
                        width: 1.w,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50.r),
                      borderSide: BorderSide(
                        color: AppColors.lightXGray,
                        width: 1.w,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50.r),
                      borderSide: BorderSide(
                        color: AppColors.buttonColor,
                        width: 1.w,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Spacing.width(12),
            SizedBox(
              height: 54.h,
              width: 141.w,
              child: CommonButton(
                text: 'Apply',
                textColor: AppColors.backGroundColor,
                backgroundColor: AppColors.lightGray,
                onPressed: () {},
              ),
            ),
          ],
        ),
        Spacing.height(18),
        Obx(() {
          final isTapped = wishListController.isCheckoutTapped.value;
          return CommonButton(
            backgroundColor: AppColors.buttonColor,
            width: double.infinity,
            text: isTapped
                ? 'Place Your Order'
                : 'Checkout (${wishListController.products.length})',
            textColor: AppColors.backGroundColor,
            onPressed: () {
              wishListController.isCheckoutTapped.value = !isTapped;
            },
          );
        })
      ],
    );
  }

  Widget _carbonSavingInfo() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMedium - 4,
        vertical: AppDimensions.paddingMedium - 4,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.darkGreen,
            AppColors.darkGreen.withOpacity(0.7),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(50.r),
      ),
      child: Row(
        children: [
          getSvgImage("carbon.svg"),
          Spacing.width(8),
          CommonText(
            text: "You're saving 2.5kg CO₂ on this order",
            color: AppColors.backGroundColor,
            fontSize: AppDimensions.fontMedium,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }

  Widget _voucherSection() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMedium - 4,
        vertical: AppDimensions.paddingSmall - 4,
      ),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(50.r),
        border: Border.all(
          color: AppColors.lightXGray,
          width: 1.w,
        ),
      ),
      child: Row(
        children: [
          getSvgImage("ticket-discount.svg", color: AppColors.darkOrange),
          Spacing.width(12),
          CommonText(
            text: "1 Voucher Used",
            color: AppColors.buttonColor,
            fontSize: AppDimensions.fontXMedium - 2,
            fontWeight: AppFontWeights.bold,
          ),
          Spacer(),
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: AppColors.backGroundColor,
              borderRadius: BorderRadius.circular(50.r),
              border: Border.all(
                color: AppColors.successGreen,
                width: 1.w,
              ),
            ),
            child: CommonText(
              text: "Discount \$10",
              color: AppColors.successGreen,
              fontSize: AppDimensions.fontMedium - 2,
              fontWeight: AppFontWeights.medium,
            ),
          ),
          Spacing.width(8),
          Icon(
            Icons.arrow_forward_ios,
            color: AppColors.blueLightGray,
            size: 25.r,
          ),
        ],
      ),
    );
  }
}
