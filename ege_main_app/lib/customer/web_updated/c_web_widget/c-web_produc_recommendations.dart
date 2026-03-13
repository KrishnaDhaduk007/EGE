import 'package:ege_main_app/customer/mobile/screens/products_detail/products_detail_screen.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_custom_product_card.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_common_explore_more_card.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/common_tabs/common_tabs_filter_bar.dart';
import 'package:ege_main_app/customer/web_updated/widgets/safe_product_card_wrapper.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';

import '../../controller/products_detail/products_detail_controller.dart';
import '../screens/screens/product/c_web_product_screen.dart';

class ProductRecommendationsView extends StatelessWidget {
  final CWebHomeController? cWebHomeController;
  final CartController? cartController;
  final WishListController? wishlistController;
  final ProductsDetailController? productsDetailController;
  final bool? showLastWidget;
  final bool? showHeader;
  final bool? isLoading;
  final bool? isAddToBagLoading;
  final bool? isNotifyMeLoading;
  final List<Map<String, String>>? productsOverride;
  final bool? showFavoriteAsFilled;
  final void Function(Map<String, String>)? onAddToBag;
  final void Function(Map<String, String>)? onFavorite;
  final String? searchQuery;
  final bool? isShowAddToBag;
  final bool? isRatingShow;
  final RxBool? isShowSelection;
  final void Function(Map<String, String>)? onSelectionTap;
  final void Function()? onLongTap;
  final bool Function(Map<String, String>)? isSelected;
  final EdgeInsetsGeometry? padding;

  const ProductRecommendationsView({
    super.key,
    this.cWebHomeController,
    this.cartController,
    this.wishlistController,
    this.showLastWidget,
    this.showHeader,
    this.isLoading,
    this.isAddToBagLoading,
    this.isNotifyMeLoading,
    this.productsOverride,
    this.showFavoriteAsFilled,
    this.onAddToBag,
    this.onFavorite,
    this.searchQuery,
    this.isShowAddToBag,
    this.isShowSelection,
    this.onSelectionTap,
    this.onLongTap,
    this.isSelected,this.productsDetailController,
    this.isRatingShow, this.padding,
  });

  double _cardWidth(double w, bool isTablet) {
    if (w >= 1440) return w * 0.11;
    if (w >= 1024) return w * 0.13;
    if (isTablet) return w * 0.18;
    return w * 0.12;
  }

  int _mobileCrossAxisCount(double w) {
    if (w >= 500) return 3;
    if (w >= 350) return 3;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isMobile = w < 600;
    final isTablet = w >= 600 && w < 1024;

    List<Map<String, String>> allProducts = productsOverride ?? cWebHomeController?.products ?? [];
    List<Map<String, String>> filteredProducts = allProducts;

    if (searchQuery != null && searchQuery!.isNotEmpty) {
      filteredProducts = allProducts.where((product) {
        final productName = product['name'] ?? '';
        return productName.toLowerCase().contains(searchQuery!.toLowerCase());
      }).toList();
    }

    if (filteredProducts.isEmpty && searchQuery != null && searchQuery!.isNotEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if ((showHeader ?? false) && cWebHomeController != null)
          _recommendationsHeaderBar(isMobile),
        Spacing.height(isMobile ? 16 : 32),
        isMobile
            ? _mobileGridView(filteredProducts, w, isShowAddToBag: isShowAddToBag ?? true)
            : _desktopListView(filteredProducts, w, isTablet, context, isRatingShow: isRatingShow ?? true),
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
            isMobile: isMobile,
            onTap: (index) => cWebHomeController!.selectItem(index),
          )),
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
  Widget _desktopListView(List<Map<String, String>> filteredProducts, double w, bool isTablet, BuildContext context, {bool isRatingShow = true}) {
    final listHeight = w >= 1024 
        ? (isRatingShow ? MediaQuery.of(context).size.height * 0.36 : MediaQuery.of(context).size.height * 0.3 + 27)
        : 260.0;
    final cardWidth = _cardWidth(w, isTablet);

    return isLoading == true
        ? const CommonLoader()
        : SizedBox(
      height: listHeight,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                final product = filteredProducts[index];
                return Padding(
                  padding: padding ?? const EdgeInsets.only(left: 12, right: 0, bottom: 15),
                  child: SizedBox(
                    width: cardWidth,
                    child: SafeProductCardWrapper(
                      child: CustomProductCard(
                        isWishListTrue: false,
                        onTap: () {
                          if(kIsWeb){
                            Get.to(() => CWebProductScreen(
                              productId: product['id'].toString(),
                            ));
                          }else{
                            Get.to(() => ProductDetailScreen(productId: product['id'].toString()));
                          }
                        },
                        onLongTap: onLongTap,
                        isShowSelection: isShowSelection,
                        onSelectionTap: onSelectionTap,
                        isSelected: isSelected,
                        product: product,
                        isShowCarbonProduct: true,
                        isMobile: false,
                        isFavorite: showFavoriteAsFilled == true ? true : null,
                        isRatingShow: isRatingShow,
                        isAddToBagLoading: isAddToBagLoading,
                        cartController: cartController,
                        wishlistController: wishlistController,
                        onAddToBag: () {
                          if (onAddToBag != null) onAddToBag!(product);
                        },
                        onFavorite: () {
                          if (onFavorite != null) onFavorite!(product);
                        },
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          if (showLastWidget ?? false)
            SizedBox(
              height: listHeight/1.2,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 70),
                child:  ExploreMoreCardView(productsList: filteredProducts),
              ),
            ),
        ],
      ),
    );
  }

  Widget _mobileGridView(List<Map<String, String>> filteredProducts, double w,
      {required bool isShowAddToBag}) {
    return isLoading == true
        ? const CommonLoader()
        : GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: filteredProducts.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _mobileCrossAxisCount(w),
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 0.65,
      ),
      itemBuilder: (context, index) {
        final product = filteredProducts[index];
        return SafeProductCardWrapper(
          child: CustomProductCard(
            isWishListTrue: false,
            onTap: () {
              Get.to(() => ProductDetailScreen(productId: product['id'].toString()));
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
              if (onAddToBag != null) onAddToBag!(product);
            },
            onFavorite: () {
              if (onFavorite != null) onFavorite!(product);
            },
          ),
        );
      },
    );
  }
}