// import 'package:ege_main_app/customer/controller/search/search_controller.dart';
// import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
// import 'package:ege_main_app/customer/widgets/common_web_appbar.dart';
// import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import '../../../../utils/constant.dart';
// import '../../../controller/home/home_controller.dart';
// import '../../../widgets/common_product_card.dart';
// import '../../../widgets/common_text.dart';
// import '../../../widgets/constant_widget.dart';
// import '../../../widgets/spacing_widget.dart';
//
// class CWebWishlistScreen extends StatefulWidget {
//   const CWebWishlistScreen({super.key});
//
//   @override
//   State<CWebWishlistScreen> createState() => _CWebWishlistScreenState();
// }
//
// class _CWebWishlistScreenState extends State<CWebWishlistScreen> {
//   final HomeController homeController = Get.put(HomeController());
//   final ProductSearchController searchController = Get.put(ProductSearchController());
//   final WishListController wishListController = Get.put(WishListController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backGroundColor,
//       body: SingleChildScrollView(
//           child: Column(
//         children: [
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 40.w,),
//             child: CommonWebAppbar(
//               controller: searchController.searchValueController,
//               focusNode: searchController.searchFocusNode,
//               padding: EdgeInsets.zero,
//               onChanged: (val) {},
//             ),
//           ),
//           _buildFlashSaleSection(),
//           CommonWebFooter()
//         ],
//       )),
//     );
//   }
//
//   Widget _buildFlashSaleSection() {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final isWideScreen = constraints.maxWidth > 600;
//         return Container(
//           padding: EdgeInsets.symmetric(horizontal: isWideScreen ? 40.w : 20.w, vertical: 40.h,),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   RichText(
//                     text: TextSpan(
//                       style: TextStyle(
//                         fontSize: AppDimensions.fontLarge - 2,
//                         fontWeight: AppFontWeights.bold,
//                         color: AppColors.buttonColor,
//                       ),
//                       children: [
//                         TextSpan(text: '8 Results available for '),
//                         TextSpan(
//                           text: '“',
//                           style: TextStyle(
//                             color: AppColors.buttonColor,
//                             fontWeight: AppFontWeights.bold,
//                             fontSize: AppDimensions.fontLarge - 2,
//                           ),
//                         ),
//                         TextSpan(
//                           text: 'Cabbage',
//                           style: TextStyle(
//                             color: AppColors.darkGreen,
//                             fontWeight: AppFontWeights.bold,
//                             fontSize: AppDimensions.fontLarge - 2,
//                           ),
//                         ),
//                         TextSpan(
//                           text: '”',
//                           style: TextStyle(
//                             color: AppColors.buttonColor,
//                             fontWeight: AppFontWeights.bold,
//                             fontSize: AppDimensions.fontLarge - 2,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Container(
//                     padding: AppDimensions.paddingAllMedium,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(30.r),
//                       border: Border.all(color: AppColors.lightGray),
//                     ),
//                     child: Row(
//                       children: [
//                         getSvgImage(
//                           "filter_image.svg",
//                           color: AppColors.buttonColor,
//                           height: 30.h,
//                           width: 30.w,
//                         ),
//                         Spacing.width(10),
//                         CommonText(
//                           text: "Filter",
//                           fontSize: AppDimensions.fontMedium,
//                           fontWeight: AppFontWeights.bold,
//                           color: AppColors.buttonColor,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               Spacing.height(40),
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   children: List.generate(
//                     homeController.flashSaleProducts.length,
//                     (index) => ProductCard(
//                       product: homeController.flashSaleProducts[index],
//                       onFavoriteToggle: (product) {
//                         if (product.isFavorite) {
//                           homeController.addToFavorites(product);
//                         } else {
//                           homeController.removeFromFavorites(product);
//                         }
//                       },
//                     ),
//                   ),
//                 ),
//               ),
//               Spacing.height(50),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/web/screen/order/c_web_order_details_screen.dart';
import 'package:ege_main_app/customer/web/screen/order/c_web_order_screen.dart';
import 'package:ege_main_app/customer/web/screen/wishlist/c_web_wishlist_details_screen.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_filter_bar.dart';
import 'package:ege_main_app/customer/widgets/common_web_appbar.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../utils/constant.dart';
import '../../../controller/home/home_controller.dart';
import '../../../web_updated/c_web_widget/c-web_produc_recommendations.dart';
import '../../../web_updated/c_web_widget/c_web_common_header_widget.dart';
import '../../../web_updated/c_web_widget/c_web_offer_List_view.dart';
import '../../../web_updated/c_web_widget/c_web_trending_now_section.dart';
import '../../../web_updated/controller/home/c_web_home_controller.dart';
import '../../../widgets/common_product_card_static.dart';
import '../../../widgets/common_text.dart';
import '../../../widgets/spacing_widget.dart';
import '../../widgets/c_wishlist_header_filter_bar.dart';

class CWebWishlistScreen extends StatefulWidget {
  const CWebWishlistScreen({super.key});

  @override
  State<CWebWishlistScreen> createState() => _CWebWishlistScreenState();
}

class _CWebWishlistScreenState extends State<CWebWishlistScreen> {
  final HomeController homeController = Get.put(HomeController());
  final ProductSearchController searchController =
      Get.put(ProductSearchController());
  final WishListController wishListController = Get.put(WishListController());
  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            CommonHeaderWidget(
              isTopBanner: false,
              onPressed: (){
                Get.to(CWebMyOrderScreen());
              },
            ),
           Padding(
             padding:  EdgeInsets.symmetric(horizontal:  100.w),
             child: Column(
               children: [
                 Spacing.height(50),
                 CommonWishlistFilterBar1(
                   title: 'Wishlist',
                   selectedSort: wishListController.selectedSort,
                   selectedCategory: wishListController.selectedCategory,
                   selectedDiscount: wishListController.selectedDiscount,
                   sortOptions: wishListController.sortOptions,
                   discountOptions: wishListController.discountOptions,
                   categoryOptions: wishListController.categoryOptions,
                   onSortChanged: (val) =>
                   wishListController.selectedSort.value = val,
                   onCategoryChanged: (val) =>
                   wishListController.selectedCategory.value = val,
                   onDiscountChanged: (val) =>
                   wishListController.selectedDiscount.value = val,
                 ),
                 Spacing.height(35),

                 TrendingNowSection(titleText: "Wishlist",isGridView: true,isHeader: false,),
                 Spacing.height(20),
                 OfferCardsListView(),
                 Spacing.height(35),
                 ProductRecommendationsView(cWebHomeController: cWebHomeController),

                 Padding(
                   padding:  EdgeInsets.symmetric(horizontal:  50.w),
                   child: CommonWebFooter(),
                 ),
               ],
             ),
           )
          ],
        ),
      ),
    );
  }

  Widget _buildWebAppBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 40.w),
      child:  CommonWebAppbar(
        controller: searchController.searchValueController,
        focusNode: searchController.searchFocusNode,
        onChanged: searchController.onTextChanged,
        searchItems: searchController.performSearch(searchController.searchText.value),
        onSearchItemSelected: (item) {
          searchController.onSearchSubmitted(item.title);
        },
        bagTap: () {},
        notificationTap: () {},
      ),
    );
  }

  Widget _buildWishlistSection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWideScreen = constraints.maxWidth > 600;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CWebCommonFilterBar(
              keyword: "Cabbage",
              resultCount: 8,
              filterOptions: wishListController.sortOptions,
              onFilterSelected: (selected) {},
            ),
            Spacing.height(40),
            _buildWishlistItems(),
            Spacing.height(50),
          ],
        );
      },
    );
  }

  Widget _buildWishlistItems() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          homeController.flashSaleProducts.length,
          (index) {
            final product = homeController.flashSaleProducts[index];
            return ProductCardStatic(
              product: product,
              onFavoriteToggle: (product) {
                product.isFavorite
                    ? homeController.addToFavorites(product)
                    : homeController.removeFromFavorites(product);
              },
            );
          },
        ),
      ),
    );
  }
}
