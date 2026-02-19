// import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
// import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
// import 'package:ege_main_app/widgets/common_tabs/common_tabs_filter_bar.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
//
// class ProductRecommendationsView extends StatelessWidget {
//   final CWebHomeController cWebHomeController;
//   const ProductRecommendationsView({super.key, required this.cWebHomeController});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _recommendationsHeaderBar(),
//         Spacing.height(32),
//         _recommendationsListView(),
//       ],
//     );
//   }
//
//   Widget _recommendationsHeaderBar() {
//     return Row(
//       children: [
//         Expanded(
//           child: Obx(() => CommonTabsFilterBar(
//             tabs: cWebHomeController.deliveryHeaderList,
//             selectedIndex: cWebHomeController.selectRecommendationsIndex.value,
//             onTap: (index) => cWebHomeController.selectItem(index)
//           )),
//         ),
//         // SizedBox(width: Get.width * 0.2),
//         Expanded(
//           child: Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
//         ),
//         SizedBox(width: 20.w),
//         ArrowButton(icon: Icons.arrow_back_ios_new, color: AppColors.darkGray),
//         Spacing.width(10),
//         ArrowButton(icon: Icons.arrow_forward_ios, color: AppColors.buttonColor),
//       ],
//     );
//   }
//
//   Widget _recommendationsListView() {
//     return Obx(() {
//       final products = cWebHomeController.products;
//       return SizedBox(
//         height: Get.height * 0.35,
//         child: ListView.builder(
//           scrollDirection: Axis.horizontal,
//           itemCount: products.length + 1,
//           itemBuilder: (context, index) {
//             if (index == products.length) return ShopNowCard();
//             return Padding(
//               padding: EdgeInsets.symmetric(horizontal: 8.w),
//               child: SizedBox(
//                 width: Get.width * 0.12,
//                 child: ProductCard(product: products[index],isShowCarbonProduct: false),
//               ),
//             );
//           },
//         ),
//       );
//     });
//   }
// }
import 'package:ege_main_app/customer/mobile/screens/products_detail/products_detail_screen.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_custom_product_card.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_common_explore_more_card.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/common_tabs/common_tabs_filter_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';


class ProductRecommendationsView extends StatelessWidget {
  final CWebHomeController? cWebHomeController;
  final CartController? cartController;
  final WishListController? wishlistController;
  const ProductRecommendationsView({super.key, this.cWebHomeController, this.cartController, this.wishlistController, this.showLastWidget, this.isLoading,this.isAddToBagLoading, this.showHeader, this.productsOverride, this.showFavoriteAsFilled, this.onAddToBag, this.onFavorite, this.searchQuery,  this.isShowAddToBag, this.isShowSelection, this.onSelectionTap, this.onLongTap, this.isSelected});
  final bool? showLastWidget;
  final bool? showHeader;
  final bool? isLoading;
  final bool? isAddToBagLoading;
  final List<Map<String, String>>? productsOverride;
  final bool? showFavoriteAsFilled;
  final void Function(Map<String, String>)? onAddToBag;
  final void Function(Map<String, String>)? onFavorite;
  final String? searchQuery;
  final bool? isShowAddToBag;
  final RxBool? isShowSelection;
  final void Function(Map<String, String>)? onSelectionTap;
  final void Function()? onLongTap;
  final bool Function(Map<String, String>)? isSelected;

  @override
  Widget build(BuildContext context) {
    final isMobile = Get.width <= 600;
    final isTablet = Get.width > 600 && Get.width <= 1024;
    final isDesktop = Get.width > 1024;

    List<Map<String, String>> allProducts = productsOverride ?? cWebHomeController?.products ?? [];
    List<Map<String, String>> filteredProducts = allProducts;

    if (searchQuery != null && searchQuery!.isNotEmpty) {
      filteredProducts = allProducts.where((product) {
        final productName = product['name'] ?? '';
        return productName.toLowerCase().contains(searchQuery!.toLowerCase());
      }).toList();
    }

    if (filteredProducts.isEmpty && searchQuery != null && searchQuery!.isNotEmpty) {
      return SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if((showHeader ?? false) && cWebHomeController != null)
        _recommendationsHeaderBar(isMobile),
        Spacing.height(isMobile ? 16.h : 32.h),
        isMobile
            ? _mobileGridView(filteredProducts,isShowAddToBag: isShowAddToBag??true)
            : _recommendationsListView(isTablet, isDesktop, showLastWidget??false, filteredProducts),
      ],
    );
  }

  Widget _recommendationsHeaderBar(bool isMobile) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Obx(() => CommonTabsFilterBar(
              tabs: cWebHomeController!.deliveryHeaderList,
              selectedIndex: cWebHomeController!.selectRecommendationsIndex.value,
              isMobile:isMobile,
              onTap: (index) => cWebHomeController!.selectItem(index))),
        ),
        if (!isMobile) ...[
          Spacing.width(10),
          Expanded(
            flex: 1,
            child: Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
          ),
          Spacing.width(10),
          ArrowButton(icon: Icons.arrow_back_ios_new, color: AppColors.darkGray),
          Spacing.width(10),
          ArrowButton(icon: Icons.arrow_forward_ios, color: AppColors.buttonColor),
        ],
      ],
    );
  }

  Widget _recommendationsListView(bool isTablet, bool isDesktop, bool showLastWidget, List<Map<String, String>> filteredProducts) {
    final listHeight = Get.height * 0.30;
    final cardWidth  = isTablet ? Get.width * 0.18 : Get.width * 0.12;

    return isLoading == true ? CommonLoader() : SizedBox(
        height: listHeight,
        child: Row(
          children: [
            Expanded(
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: filteredProducts.length,
                itemBuilder: (context, index) {
                  final product = filteredProducts[index];
                  return Padding(
                    padding: EdgeInsets.only(left:  12.w,right: 12.w,bottom: 15),
                    child: SizedBox(
                      width: cardWidth,
                      child: CustomProductCard(
                        onTap: (){
                          print("product['id'].toString()v  ${product['id'].toString()}");
                          // Get.to(()=> ProductDetailScreen(productId: product['id'].toString(),));
                        },
                        onLongTap: onLongTap,
                        isShowSelection: isShowSelection,
                        onSelectionTap: onSelectionTap,
                        isSelected: isSelected,
                        product: product, 
                        isShowCarbonProduct: true,
                        isMobile: false,
                        isFavorite: showFavoriteAsFilled == true ? true : null,
                        isRatingShow: false,
                        isAddToBagLoading: isAddToBagLoading,
                        cartController: cartController,
                        wishlistController: wishlistController,
                        onAddToBag: () {
                          if(onAddToBag != null ) {
                            onAddToBag!(product);
                          }
                        },
                        onFavorite: () {
                          if(onFavorite != null) {
                            onFavorite!(product);
                          }
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
            if(showLastWidget)
            Padding(
              padding: EdgeInsets.only(left:  8.w,right: 8.w,bottom: 20),
              child: SizedBox(
                width: cardWidth,
                height: listHeight,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
                  child: ExploreMoreCardView(),
                ),
              ),
            ),
          ],
        ),
      );

  }

  Widget _mobileGridView(List<Map<String, String>> filteredProducts,
      {required bool isShowAddToBag}) {
    // return Obx(() {
      final products = productsOverride ?? cWebHomeController?.products ?? [];
      return isLoading == true ? CommonLoader() : GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: filteredProducts.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 8.w,
          crossAxisSpacing: 8.h,
          childAspectRatio: 0.65,
        ),
        itemBuilder: (context, index) {
          final product = filteredProducts[index];
          return CustomProductCard(
            onTap: (){
              print("product['id'] ${product['id'].toString()}");
              Get.to(()=> ProductDetailScreen(productId: product['id'].toString(),));
            },
            onLongTap: onLongTap,
            isShowSelection: isShowSelection,
            onSelectionTap: onSelectionTap,
            isSelected: isSelected,
            product: product,
            isShowCarbonProduct: false,
            isMobile: true,
            isFavorite: showFavoriteAsFilled == true ? true : null,
            isRatingShow: true,
            isAddToBagLoading: isAddToBagLoading,
            cartController: cartController,
            wishlistController: wishlistController,
            isShowAddToBag: isShowAddToBag,
            onAddToBag: () {
              if(onAddToBag != null ){
                onAddToBag!(product);
              }
            },
            onFavorite: () {
              if(onFavorite != null) {
                onFavorite!(product);
              }
            },
          );
        },
      );
    // });
  }
}
