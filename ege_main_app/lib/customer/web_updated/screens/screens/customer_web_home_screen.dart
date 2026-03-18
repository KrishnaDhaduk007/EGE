import 'dart:convert';

import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/home/home_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c-web_produc_recommendations.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_subscription_pack_section.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_banner_ctegories.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_category_circles.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_common_header_widget.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_offer_List_view.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_offer_banner_view.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api_service/api_params.dart';
import '../../../../utils/constant.dart';
import '../../../../utils/storage.dart';
import '../../../../widgets/common_loader/common_loader.dart';
import '../../../controller/profile/profile_controller.dart';
import '../../../controller/search/search_controller.dart';
import '../../../controller/subscription/subscription_controller.dart';
import '../../../web/screen/order/customer_web_order_screen.dart';
import '../../../widgets/common_text.dart';
import 'all_product_screen.dart';

class CustomerWebHomeScreen extends StatefulWidget {
  const CustomerWebHomeScreen({super.key});

  @override
  State<CustomerWebHomeScreen> createState() => _CustomerWebHomeScreenState();
}

class _CustomerWebHomeScreenState extends State<CustomerWebHomeScreen> {
  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());
  final HomeController homeController = Get.put(HomeController());
  final CartController cartController = Get.put(CartController());
  final ProfileController profileController = Get.put(ProfileController());
  final WishListController wishlistController = Get.put(WishListController());
  final SubscriptionController subscriptionController = Get.put(SubscriptionController());
  final ProductSearchController productSearchController = Get.put(ProductSearchController());


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      cWebHomeController.checkAuthStatus();
      final storedToken = GetStorageData().getStorage(GetStorageData.authToken);
      if(storedToken != null){
        wishlistController.getWishlist();
        productSearchController.getRecentSearches();
      }

    });
  }

  EdgeInsets _pagePadding(double w) {
    if (w >= 1440) return EdgeInsets.symmetric(horizontal: w * 0.09);
    if (w >= 1024) return EdgeInsets.symmetric(horizontal: w * 0.06);
    if (w >= 600) return EdgeInsets.symmetric(horizontal: w * 0.04);
    return const EdgeInsets.symmetric(horizontal: 16);
  }

  @override
  Widget build(BuildContext context) {
    final profile = profileController.profileData.value;
    final customerType = profile?.customerType ?? ApiParams.b2b;
    final w = MediaQuery.of(context).size.width;
    final isMobile = w < 600;

    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonHeaderWidget(
              notiflyOnTap: () {
                Get.to(CustomerWebMyOrderScreen());
              },
              isShowSearchBar: true,
              isTopBanner: true,
              controller: homeController.searchController,
              onChanged: (value) => homeController.onSearchChanged(
                value,
              ),
              bagOnTap: () {
              },
            ),
            Padding(
              padding: _pagePadding(w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Spacing.height(isMobile ? 16 : 24),
                  const CWebOfferBannerView(),
                  Spacing.height(isMobile ? 12 : 15),
                  const CategoryCircles(),
                  Spacing.height(isMobile ? 16 : 20),
                  Obx(
                    () {
                      final flashSaleProductData = homeController.flashSaleList
                          .map((p) => {
                                'id': p.id ?? '',
                                'name': p.name ?? '',
                                'image':
                                    (p.images != null && p.images!.isNotEmpty)
                                        ? p.images!.first
                                        : '',
                                'weight': p.weight ?? '0 kg',
                        'price': (p.pricePerKg != null && p.pricePerKg != 0)
                            ? '₹${Constant.calculatePriceByCustomerType(
                          customerType: customerType,pricePerKg: p.pricePerKg!, retailMarkupPercent: p.retailMarkupPercent ?? 0,).toStringAsFixed(2)}'
                            : '₹0.00',
                                'mrp': p.mrp ?? '00',
                                'discount': p.offer ?? '00',
                                'offer': p.offer ?? '00',
                                'rating': p.averageRating?.toString() ?? '0.0',
                                'isLiked': p.isLiked?.toString() ?? 'false'
                              })
                          .toList();
                      return homeController.isFlashSaleLoading.value
                          ? CommonLoader() :
                      homeController.flashSaleList.isEmpty ? const SizedBox.shrink()
                          : TrendingNowSection(
                              cartController: cartController,
                              wishlistController: wishlistController,
                              isGridView: true,
                              isCarbonView: true,
                              isHeader: true,
                              titleText: "Trending right now",
                              isShowAddToBag: true,
                              lastRow: false,
                              searchQuery: homeController.searchQuery.value,
                              productsOverride: flashSaleProductData,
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
                                    wishlistController.addToWishlist(productId,
                                        onSuccess: (wishlistItemId) {
                                      homeController.getFlashSale();
                                    });
                                  } else {
                                    wishlistController.removeFromWishList(
                                        productId: productId ?? '');
                                    homeController.getFlashSale();
                                  }
                                }
                              },
                            );
                    },
                  ),
                  Spacing.height(isMobile ? 12 : 15),
                  Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
                  Spacing.height(isMobile ? 12 : 15),
                  Obx(() => homeController.isBestSellersLoading.value
                      ? CommonLoader()
                      :
                  homeController.bestSellersList.isEmpty ? const SizedBox.shrink()
                      : BannerWithCategoriesSection(
                          products: homeController.bestSellersList,
                        )),
                  Spacing.height(isMobile ? 12 : 15),
                  Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
                  Spacing.height(isMobile ? 12 : 15),
                  const OfferCardsListView(),
                  Spacing.height(isMobile ? 24 : 35),
                  Obx(() {
                    if(subscriptionController
                        .isSubscriptionPlansLoading.value){
                      return CommonLoader();
                    }
                    final products = cWebHomeController.productTypeList
                        .map((p) => {
                              'id': p.id ?? '',
                              'name': p.name ?? '',
                              'image':
                                  (p.images != null && p.images!.isNotEmpty)
                                      ? p.images!.first
                                      : '',
                              'weight': p.weight ?? '0 kg',
                      'price': (p.pricePerKg != null && p.pricePerKg != 0)
                          ? '₹${Constant.calculatePriceByCustomerType(
                        customerType: customerType,pricePerKg: p.pricePerKg!, retailMarkupPercent: p.retailMarkupPercent ?? 0,).toStringAsFixed(2)}'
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
                      wishlistController: wishlistController,
                      cWebHomeController: cWebHomeController,
                      productsOverride: products,
                      showHeader: true,
                      showLastWidget: true,
                      searchQuery: homeController.searchQuery.value,
                      isLoading: cWebHomeController.isProductTypeLoading.value,
                      onPressed: (){
                        Get.to(() => AllProductScreen(isLoading: cWebHomeController.isProductTypeLoading,productList: cWebHomeController.productTypeList,type: ProductListType.productType,));
                      },
                      isAddToBagLoading:
                          cartController.isAddToCartLoading.value,
                      onAddToBag: (product) {
                        if (!cWebHomeController.isLoggedIn.value){
                          Constant().showCommonSnackBar(message: "Please login to continue",isError: false);
                        }else{
                          if (product['id'] != null &&
                              product['id'].toString().isNotEmpty) {
                            cartController.postCartData(
                                productId: (product['id'] ?? ""));
                          }
                        }

                      },
                      onFavorite: (product) {
                        if (!cWebHomeController.isLoggedIn.value){
                          Constant().showCommonSnackBar(message: "Please login to continue",isError: false);
                        }else{
                          if (product['id'] != null &&
                              product['id'].toString().isNotEmpty) {
                            final productId = product['id']!;
                            if (product['isLiked'] == 'false') {
                              wishlistController.addToWishlist(productId,
                                  onSuccess: (wishlistItemId) {
                                    cWebHomeController.getProductsByType(
                                        cWebHomeController.selectedProductType.value);
                                  });
                            } else {
                              wishlistController.removeFromWishList(
                                  productId: product["id"] ?? '');
                              cWebHomeController.getProductsByType(
                                  cWebHomeController.selectedProductType.value);
                            }
                          }
                        }
                      },
                    );
                  }),
                  Obx(() {
                    if( subscriptionController
                        .isSubscriptionPlansLoading.value){
                      return CommonLoader();
                    }
                    if (subscriptionController.subscriptionPlansData.value?.subscriptionPlans?.isEmpty ?? true) {
                      return const SizedBox.shrink();
                    }
                     return SubscriptionPackSection(
                      managePlan: false,
                            title: 'Subscription pack',
                            subscriptionController: subscriptionController,
                            searchQuery: homeController.searchQuery.value,
                            onTap: (name,id) {},
                            seeAllOnTap: () {},
                          );
                  }),
                  Obx(() {
                    if(productSearchController.isRecentSearchesLoading.value){
                      return CommonLoader();
                    }
                    if (wishlistController.wishlistItems.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    final products = productSearchController.recentProductList
                        .map((p) => {
                      'id': p.id ?? '',
                      'name': p.name ?? '',
                      'image':
                      (p.images.isNotEmpty)
                          ? p.images.first
                          : '',
                      'weight': p.pricePerKg.toString() ?? '0 kg',
                      'price': (p.pricePerKg != 0)
                          ? '₹${Constant.calculatePriceByCustomerType(
                        customerType: customerType,pricePerKg: p.pricePerKg, retailMarkupPercent: p.retailMarkupPercent ?? 0,).toStringAsFixed(2)}'
                          : '₹0.00',
                      'mrp': p.displayPrice.toString() ?? '00',
                      'discount':  p.displayPrice.toString()  ?? '00',
                      'offer': p.displayPrice.toString() ?? '00',
                      'rating': p.averageRating.toString() ?? '0.0',
                      'isLiked': p.isLiked.toString() ?? 'false',
                    })
                        .toList();
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Spacing.height(isMobile ? 24 : 40),
                        CommonText(
                          text: AppTexts.recentView,
                          fontSize: AppDimensions.fontSmall,
                          fontWeight: AppFontWeights.extraBold,
                          color: AppColors.buttonColor,
                        ),
                        ProductRecommendationsView(
                          cartController: cartController,
                          wishlistController: wishlistController,
                          cWebHomeController: cWebHomeController,
                          productsOverride: products,
                          showHeader: false,
                          showLastWidget: true,
                          searchQuery: homeController.searchQuery.value,
                          isLoading: cWebHomeController.isProductTypeLoading.value,
                          isAddToBagLoading:
                          cartController.isAddToCartLoading.value,
                          onPressed: (){
                            Get.to(() => AllProductScreen(isLoading: cWebHomeController.isProductTypeLoading,productList: productSearchController.recentProductList,type: ProductListType.recent,));
                          },
                          onAddToBag: (product) {
                            if (!cWebHomeController.isLoggedIn.value){
                              Constant().showCommonSnackBar(message: "Please login to continue",isError: false);
                            }else{
                              if (product['id'] != null &&
                                  product['id'].toString().isNotEmpty) {
                                cartController.postCartData(
                                    productId: (product['id'] ?? ""));
                              }                            }

                          },
                          onFavorite: (product) {
                            if (!cWebHomeController.isLoggedIn.value){
                              Constant().showCommonSnackBar(message: "Please login to continue",isError: false);
                            }else{
                              if (product['id'] != null &&
                                  product['id'].toString().isNotEmpty) {
                                final productId = product['id']!;
                                if (product['isLiked'] == 'false') {
                                  wishlistController.addToWishlist(productId,
                                      onSuccess: (wishlistItemId) {
                                        cWebHomeController.getProductsByType(
                                            cWebHomeController.selectedProductType.value);
                                      });
                                } else {
                                  wishlistController.removeFromWishList(
                                      productId: product["id"] ?? '');
                                  cWebHomeController.getProductsByType(
                                      cWebHomeController.selectedProductType.value);
                                }
                              }
                            }

                          },
                        ),
                      ],
                    );
                  }),
                  Obx(() {
                    if(wishlistController.wishlistItems.isEmpty){
                      return SizedBox.shrink();
                    }
                    final wishlistProducts = wishlistController.wishlistItems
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
                        'price': (product.pricePerKg != null && product.pricePerKg != 0)
                            ? '₹${Constant.calculatePriceByCustomerType(
                          customerType: customerType,pricePerKg: product.pricePerKg, retailMarkupPercent: product.retailMarkupPercent ?? 0,).toStringAsFixed(2)}'
                            : '₹0.00',
                        'mrp': product.mrp,
                        'discount': product.offer,
                        'offer': product.offer,
                        'rating': product.averageRating.toString(),
                        'isLiked': product.isLiked.toString(),
                        'wishlistItemId': item.id,
                      };
                    }).toList();

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Spacing.height(isMobile ? 24 : 40),

                        CommonText(
                          text: AppTexts.wishlistProducts,
                          fontSize: AppDimensions.fontSmall,
                          fontWeight: AppFontWeights.extraBold,
                          color: AppColors.buttonColor,
                        ),
                        ProductRecommendationsView(
                          cWebHomeController: cWebHomeController,
                          cartController: cartController,
                          wishlistController: wishlistController,
                          isAddToBagLoading:
                              cartController.isAddToCartLoading.value,
                          productsOverride: wishlistProducts,
                          isRatingShow: false,
                          showLastWidget: true,
                          showFavoriteAsFilled: true,
                          searchQuery: homeController.searchQuery.value,
                          onAddToBag: (product) {
                            if (product['id'] != null &&
                                product['id'].toString().isNotEmpty) {
                              cartController.postCartData(
                                  productId: product['id'] ?? "");
                            }
                          },
                          onPressed: (){
                            Get.to(() => AllProductScreen(isLoading: cartController.isAddToCartLoading,productList: wishlistController.wishlistItems,type: ProductListType.wishlist,));
                          },
                          onFavorite: (product) {
                            final wishlistItemId = product['wishlistItemId'] ?? '';
                            if (wishlistItemId.isNotEmpty) {
                              wishlistController.removeFromWishList(
                                  productId: product['id'] ?? '');
                            }
                          },
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
            Spacing.height(40),
            CommonWebFooter(),
          ],
        ),
      ),
    );
  }
}
