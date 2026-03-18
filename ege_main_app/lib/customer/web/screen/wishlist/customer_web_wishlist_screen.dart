import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/web/screen/order/customer_web_order_screen.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_filter_bar.dart';
import 'package:ege_main_app/customer/widgets/common_web_appbar.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../utils/constant.dart';
import '../../../controller/cart/cart_controller.dart';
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

class CustomerWebWishlistScreen extends StatefulWidget {
  const CustomerWebWishlistScreen({super.key});

  @override
  State<CustomerWebWishlistScreen> createState() => _CustomerWebWishlistScreenState();
}

class _CustomerWebWishlistScreenState extends State<CustomerWebWishlistScreen> {
  final HomeController homeController = Get.put(HomeController());
  final ProductSearchController searchController = Get.put(ProductSearchController());
  final WishListController wishListController = Get.put(WishListController());
  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());
  final CartController cartController = Get.put(CartController());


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
                Get.to(CustomerWebMyOrderScreen());
              },
            ),
           Padding(
             padding:  EdgeInsets.symmetric(horizontal:  100.w),
             child: Column(
               children: [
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
                           filters: ["All Wishlist", "Sort By"],
                           filterOptionsList: [[], ["Latest Saved", "Most Reviews", "Highest Price", 'Lowest Price', 'Most Purchases'], [], [],],
                           selectedIndex: wishListController.selectedIndex.value,
                           selectedSortOption: wishListController.selectedWishListOption.value,
                           onFilterTap: (index) {
                             wishListController.selectedIndex.value = index;
                             if(index==0){
                               wishListController.clearAllFilters();
                             }
                             },
                           onOptionSelected: (filterIndex, optionIndex) {
                             wishListController.selectedWishListOption.value = optionIndex;
                             if (filterIndex == 1) {
                               wishListController.applySort(optionIndex);
                             }

                             if (filterIndex == 2) {
                               wishListController.applyCategoryFilter(optionIndex);
                             }

                             if (filterIndex == 3) {
                               wishListController.applyDiscountFilter(optionIndex);
                              }
                             },
                         );
                       },
                     )
                   ],
                 ),
                 Spacing.height(50),


                 Obx(() {

                   final wishlistProducts = wishListController.filteredWishlistItems
                       .where((item) => item.product != null)
                       .map((item) {
                     final product = item.product!;
                     return {
                       'id': product.id,
                       'name': product.name,
                       'image': (product.images.isNotEmpty)
                           ? product.images.first
                           : '',
                       'weight': product.weight,
                       'price': (product.displayPrice != 0)
                           ? '₹${product.displayPrice.toStringAsFixed(2)}'
                           : (product.pricePerKg != 0)
                           ? '₹${product.pricePerKg.toStringAsFixed(2)}'
                           : '₹0.00',
                       'mrp': product.mrp,
                       'discount': product.offer,
                       'offer': product.offer,
                       'rating': product.averageRating.toString(),
                       'isLiked': product.isLiked.toString(),
                       'wishlistItemId': item.id,
                     };
                   }).toList();

                   return TrendingNowSection(
                     isWishListTrue: true,
                     cartController: cartController,
                     wishlistController: wishListController,
                     isGridView: true,
                     isCarbonView: false,
                     isHeader: false,
                     titleText: "",isShowLast: false,
                     isShowAddToBag: true,
                     lastRow: false,crossAxisCount: 7,
                     searchQuery: homeController.searchQuery.value,
                     productsOverride: wishlistProducts,
                     onAddToBag: (product) {
                       if (product['id'] != null &&
                           product['id'].toString().isNotEmpty) {
                         cartController.postCartData(
                             productId: (product['id'] ?? ""));
                       }
                     },
                     onFavorite: (product) {
                       if (product['id'] != null &&
                           product['id'].toString().isNotEmpty) {
                         final productId = product['id']!;
                         if (product['isLiked'] == 'false') {
                           wishListController.addToWishlist(productId,
                               onSuccess: (wishlistItemId) {
                                 homeController.getFlashSale();
                               });
                         } else {
                           // wishListController.addToWishlist(productId,
                           //         .removeFromWishList(
                           //     productId: productId ?? '');
                           // homeController.getFlashSale();
                         }
                       }
                     },
                   );
                 }),
                 Spacing.height(35),

                 // TrendingNowSection(titleText: "Wishlist",isGridView: true,isHeader: false,),
                 Spacing.height(20),
                 OfferCardsListView(),
                 Spacing.height(35),
                 Obx(() {
                   final products = cWebHomeController.productTypeList
                       .map((p) => {
                     'id': p.id ?? '',
                     'name': p.name ?? '',
                     'image':
                     (p.images != null && p.images!.isNotEmpty)
                         ? p.images!.first
                         : '',
                     'weight': p.weight ?? '0 kg',
                     'price': (p.displayPrice != null &&
                         p.displayPrice != 0)
                         ? '₹${p.displayPrice!.toStringAsFixed(2)}'
                         : (p.pricePerKg != null && p.pricePerKg != 0)
                         ? '₹${p.pricePerKg!.toStringAsFixed(2)}'
                         : '₹0.00',
                     'mrp': p.mrp ?? '00',
                     'discount': p.offer ?? '00',
                     'offer': p.offer ?? '00',
                     'rating': p.averageRating?.toString() ?? '0.0',
                     'isLiked': p.isLiked?.toString() ?? 'false',
                   })
                       .toList();

                   return ProductRecommendationsView(
                     cartController: cartController,
                     wishlistController: wishListController,
                     cWebHomeController: cWebHomeController,
                     productsOverride: products,
                     showHeader: true,
                     showLastWidget: false,
                     searchQuery: homeController.searchQuery.value,
                     isLoading: cWebHomeController.isProductTypeLoading.value,
                     isAddToBagLoading:
                     cartController.isAddToCartLoading.value,
                     onAddToBag: (product) {
                       if (product['id'] != null &&
                           product['id'].toString().isNotEmpty) {
                         cartController.postCartData(
                             productId: (product['id'] ?? ""));
                       }
                     },
                     onFavorite: (product) {
                       if (product['id'] != null &&
                           product['id'].toString().isNotEmpty) {
                         final productId = product['id']!;
                         if (product['isLiked'] == 'false') {
                           wishListController.addToWishlist(productId,
                               onSuccess: (wishlistItemId) {
                                 cWebHomeController.getProductsByType(
                                     cWebHomeController.selectedProductType.value);
                               });
                         } else {
                           wishListController.removeFromWishList(
                               productId: product["id"] ?? '');
                           cWebHomeController.getProductsByType(
                               cWebHomeController.selectedProductType.value);
                         }
                       }
                     },
                   );
                 }),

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
