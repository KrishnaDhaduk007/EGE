// import 'package:ege_main_app/customer/controller/search/search_controller.dart';
// import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_product_card.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/common_web_appbar.dart';
// import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class CWebSubscriptionVitaminsScreen extends StatefulWidget {
//   const CWebSubscriptionVitaminsScreen({super.key});
//
//   @override
//   State<CWebSubscriptionVitaminsScreen> createState() =>
//       _CWebSubscriptionVitaminsScreenState();
// }
//
// class _CWebSubscriptionVitaminsScreenState
//     extends State<CWebSubscriptionVitaminsScreen> {
//   final ProductSearchController searchController =
//       Get.put(ProductSearchController());
//   final SubscriptionController subscriptionController =
//       Get.put(SubscriptionController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backGroundColor,
//       body: LayoutBuilder(
//         builder: (context, constraints) {
//           return SingleChildScrollView(
//             child: Center(
//               child: ConstrainedBox(
//                 constraints: BoxConstraints(maxWidth: 1300.w),
//                 child: Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 40.w),
//                   child: Column(
//                     children: [
//                       CommonWebAppbar(
//                         controller: searchController.searchValueController,
//                         focusNode: searchController.searchFocusNode,
//                         padding: EdgeInsets.zero,
//                         onChanged: (val) {},
//                       ),
//                       Spacing.height(10),
//                       _buildWebSubscriptionSection(context),
//                       Spacing.height(90),
//                       CommonWebFooter(padding: EdgeInsets.zero),
//                       Spacing.height(50),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildWebSubscriptionSection(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             CommonText(
//               text: "Subscription",
//               fontSize: AppDimensions.fontXLarge32,
//               fontWeight: AppFontWeights.bold,
//               color: AppColors.buttonColor,
//             ),
//             Spacer(),
//             Row(
//               children: [
//                 Container(
//                   padding: EdgeInsets.symmetric(horizontal: 20.0.w, vertical: 16.0.h),
//                   decoration: BoxDecoration(
//                     color: AppColors.buttonColor,
//                     borderRadius: BorderRadius.circular(16.r),
//                   ),
//                   child: Row(
//                     children: [
//                       Container(
//                         padding: EdgeInsets.all(10.0.r),
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.1),
//                           shape: BoxShape.circle,
//                         ),
//                         child: Icon(
//                           Icons.calendar_month,
//                           color: AppColors.backGroundColor,
//                           size: 20.0.r,
//                         ),
//                       ),
//                       Spacing.width(16),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             CommonText(
//                               text: "Weekly plan",
//                               color: AppColors.blueLightGray,
//                               fontSize: AppDimensions.fontMedium,
//                               fontWeight: AppFontWeights.medium,
//                             ),
//                             Spacing.height(4),
//                             RichText(
//                               text: TextSpan(
//                                 children: [
//                                   TextSpan(
//                                     text: '\$29.00',
//                                     style: TextStyle(
//                                       color: AppColors.backGroundColor,
//                                       fontSize: AppDimensions.fontXMedium,
//                                       fontWeight: AppFontWeights.semiBold,
//                                     ),
//                                   ),
//                                   TextSpan(
//                                     text: " per week",
//                                     style: TextStyle(
//                                       color: AppColors.backGroundColor,
//                                       fontSize: AppDimensions.fontMedium,
//                                       fontWeight: AppFontWeights.semiBold,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       TextButton(
//                         onPressed: () {},
//                         style: TextButton.styleFrom(
//                           backgroundColor: AppColors.backGroundColor,
//                           foregroundColor: AppColors.backGroundColor,
//                           padding: EdgeInsets.symmetric(
//                             horizontal: 6.w,
//                             vertical: 3.h,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(6.r),
//                           ),
//                         ),
//                         child: CommonText(
//                           text: 'Cancel Plan',
//                           fontSize: AppDimensions.fontSmall,
//                           fontWeight: AppFontWeights.medium,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 CommonButton(
//                   backgroundColor: AppColors.buttonColor,
//                   fontSize: AppDimensions.fontXMedium - 2,
//                   text: 'Subscribe Vitamin A Pack',
//                   onPressed: () {},
//                 ),
//               ],
//             ),
//           ],
//         ),
//         Spacing.height(50),
//         buildSubscriptionProducts(),
//       ],
//     );
//   }
//
//   Widget buildSubscriptionProducts() {
//     return Obx(() {
//       var productList = subscriptionController.subscriptionVitaminsPlans;
//       if (productList.length <= 4) {
//         return Wrap(
//           spacing: 20.w,
//           runSpacing: 20.h,
//           children: List.generate(
//             productList.length,
//             (index) => SizedBox(
//               width: 250.w,
//               child: ProductCard(
//                 product: productList[index],
//                 onFavoriteToggle: (product) {
//                   product.isFavorite
//                       ? subscriptionController.addToFavorites(product)
//                       : subscriptionController.removeFromFavorites(product);
//                 },
//               ),
//             ),
//           ),
//         );
//       } else {
//         return SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: Row(
//             children: List.generate(
//               productList.length,
//               (index) => Padding(
//                 padding: EdgeInsets.only(right: 20.w),
//                 child: SizedBox(
//                   width: 250.w,
//                   child: ProductCard(
//                     product: productList[index],
//                     onFavoriteToggle: (product) {
//                       product.isFavorite
//                           ? subscriptionController.addToFavorites(product)
//                           : subscriptionController.removeFromFavorites(product);
//                     },
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         );
//       }
//     });
//   }
// }
//
/// details screen
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/web/widgets/c_wishlist_header_filter_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_product_card_static.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/common_web_appbar.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerWebSubscriptionVitaminsScreen extends StatefulWidget {
  const CustomerWebSubscriptionVitaminsScreen({super.key});

  @override
  State<CustomerWebSubscriptionVitaminsScreen> createState() =>
      _CustomerWebSubscriptionVitaminsScreenState();
}

class _CustomerWebSubscriptionVitaminsScreenState extends State<CustomerWebSubscriptionVitaminsScreen> {
  final ProductSearchController searchController = Get.put(ProductSearchController());
  final SubscriptionController subscriptionController = Get.put(SubscriptionController());

  final WishListController wishListController = Get.put(WishListController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 1300.w),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40.w),
                  child: Column(
                    children: [
                      CommonWebAppbar(
                        controller: searchController.searchValueController,
                        focusNode: searchController.searchFocusNode,
                        onChanged: searchController.onTextChanged,
                        searchItems: searchController.performSearch(searchController.searchText.value),
                        onSearchItemSelected: (item) {
                          searchController.onSearchSubmitted(item.title);
                        },
                        bagTap: () {},
                        notificationTap: () {},
                        padding: EdgeInsets.zero,

                      ),
                      Spacing.height(10),
                      Row(
                        children: [
                          CommonText(
                            text: "Wishlist",
                            fontSize: AppDimensions.fontXLarge32,
                            fontWeight: AppFontWeights.bold,
                            color: AppColors.buttonColor,
                          ),
                          Spacer(),
                          Obx(
                            () {
                              return CommonWishlistFilterBar(
                                showArrowList: [false, true, true, true],
                                filters: ["All Wishlist", "Sort By", "Categories", "Discount"],
                                filterOptionsList: [[], ["Latest Saved", "Most Reviews", "Highest Price", 'Lowest Price', 'Most Purchases'], ['Fruits', 'Vegetables', 'Dairy'], [],],
                                selectedIndex: wishListController.selectedIndex.value,
                                selectedSortOption: wishListController.selectedWishListOption.value,
                                onFilterTap: (index) {wishListController.selectedIndex.value = index;},
                                onOptionSelected: (filterIndex, optionIndex) {wishListController.selectedWishListOption.value = optionIndex;},
                              );
                            },
                          )
                        ],
                      ),
                      Spacing.height(50),
                      _buildWebSubscriptionSection(context),
                      Spacing.height(50),
                      CommonButton(
                        width: 280.w,
                        backgroundColor: AppColors.buttonColor,
                        fontSize: AppDimensions.fontXMedium - 2,
                        text: 'Subscribe Item',
                        onPressed: () {},
                      ),
                      Spacing.height(90),
                      CommonWebFooter(padding: EdgeInsets.zero),
                      Spacing.height(50),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildWebSubscriptionSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CommonText(
              text: "Vitamin A Deficiency",
              fontSize: AppDimensions.fontXLarge32,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
            ),
            Spacer(),
            Expanded(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: AppDimensions.paddingMedium - 4,
                          vertical: AppDimensions.paddingMedium - 4),
                      decoration: BoxDecoration(
                        color: AppColors.buttonColor,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(AppDimensions.paddingSmall),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: getSvgImage(
                              "plan_card.svg",
                              height: 34.h,
                              width: 34.w,
                              color: AppColors.backGroundColor,
                            ),
                          ),
                          Spacing.width(16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CommonText(
                                  text: "Weekly plan",
                                  color: AppColors.blueLightGray,
                                  fontSize: AppDimensions.fontSmall - 3,
                                  fontWeight: AppFontWeights.medium,
                                ),
                                Spacing.height(4),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: '\$29.00',
                                        style: TextStyle(
                                          color: AppColors.backGroundColor,
                                          fontSize: AppDimensions.fontSmall,
                                          fontWeight: AppFontWeights.medium,
                                        ),
                                      ),
                                      TextSpan(
                                        text: " per week",
                                        style: TextStyle(
                                          color: AppColors.backGroundColor,
                                          fontSize: AppDimensions.fontSmall - 2,
                                          fontWeight: AppFontWeights.medium,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          InkWell(
                            onTap: () {},
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: AppDimensions.paddingSmall,
                                  vertical: 4.h),
                              decoration: BoxDecoration(
                                color: AppColors.backGroundColor,
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              child: CommonText(
                                text: 'Cancel Plan',
                                fontSize: AppDimensions.fontMedium,
                                fontWeight: AppFontWeights.bold,
                                color: AppColors.buttonColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  CommonButton(
                    backgroundColor: AppColors.buttonColor,
                    fontSize: AppDimensions.fontXMedium - 3,
                    text: 'Subscribe Vitamin A Pack',
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
        Spacing.height(50),
        buildSubscriptionProducts(),
      ],
    );
  }

  Widget buildSubscriptionProducts() {
    return Obx(() {
      var productList = subscriptionController.subscriptionVitaminsPlans;
      if (productList.length <= 4) {
        return Wrap(
          spacing: 20.w,
          runSpacing: 20.h,
          children: List.generate(
            productList.length,
            (index) => SizedBox(
              width: 250.w,
              child: ProductCardStatic(
                product: productList[index],
                onFavoriteToggle: (product) {
                  product.isFavorite ? subscriptionController.addToFavorites(product) : subscriptionController.removeFromFavorites(product);
                },
              ),
            ),
          ),
        );
      } else {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(
              productList.length,
              (index) => Padding(
                padding: EdgeInsets.only(right: 20.w),
                child: SizedBox(
                  width: 250.w,
                  child: ProductCardStatic(
                    product: productList[index],
                    onFavoriteToggle: (product) {
                      product.isFavorite ? subscriptionController.addToFavorites(product) : subscriptionController.removeFromFavorites(product);
                    },
                  ),
                ),
              ),
            ),
          ),
        );
      }
    });
  }
}
