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
import '../../../../utils/constant.dart';
import '../../../controller/subscription/subscription_controller.dart';
import '../../../widgets/common_text.dart';

class CustomerWebHomeScreen extends StatefulWidget {
  const CustomerWebHomeScreen({super.key});

  @override
  State<CustomerWebHomeScreen> createState() => _CustomerWebHomeScreenState();
}

class _CustomerWebHomeScreenState extends State<CustomerWebHomeScreen> {
  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());
  final HomeController homeController = Get.put(HomeController());
  final CartController cartController = Get.put(CartController());
  final WishListController wishlistController = Get.put(WishListController());
  final SubscriptionController subscriptionController = Get.put(SubscriptionController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      wishlistController.getWishlist();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonHeaderWidget(isTopBanner: true),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Spacing.height(24),
                  CWebOfferBannerView(),
                  Spacing.height(15),
                  CategoryCircles(),
                  Spacing.height(20),
                  TrendingNowSection(
                    isGridView: true,
                    isCarbonView: true,
                    isHeader: true,
                    titleText: "Trending right now",
                    lastRow: false,
                  ),
                  Spacing.height(15),
                  Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
                  Spacing.height(15),
                  BannerWithCategoriesSection(),
                  Spacing.height(15),
                  Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
                  Spacing.height(15),
                  OfferCardsListView(),
                  Spacing.height(35),
                  Obx(() {
                    final products = cWebHomeController.productTypeList
                        .map((p) => {
                              'id': p.id ?? '',
                              'name': p.name ?? '',
                              'image': (p.images != null && p.images!.isNotEmpty) ? p.images!.first : '',
                              'weight': p.weight ?? '0 kg',
                              'price': (p.displayPrice != null && p.displayPrice != 0) ? '₹${p.displayPrice!.toStringAsFixed(2)}' : (p.pricePerKg != null && p.pricePerKg != 0) ? '₹${p.pricePerKg!.toStringAsFixed(2)}' : '₹0.00',
                              'mrp': p.mrp ?? '00',
                              'discount': p.offer ?? '00',
                              'offer': p.offer ?? '00',
                              'rating': p.averageRating?.toString() ?? '0.0',
                              'isLiked': p.isLiked?.toString() ?? 'false'
                            })
                        .toList();

                    return ProductRecommendationsView(
                      cartController: cartController,
                      wishlistController: wishlistController,
                      cWebHomeController: cWebHomeController,
                      productsOverride: products,
                      showHeader: true,
                      showLastWidget: true,
                      isLoading: cWebHomeController.isProductTypeLoading.value,
                      isAddToBagLoading: cartController.isAddToCartLoading.value,
                      onAddToBag: (product) {
                        if (product['id'] != null && product['id'].toString().isNotEmpty) {
                          cartController.postCartData(productId: (product['id'] ?? ""));
                        }
                      },
                      onFavorite: (product) {
                        if (product['id'] != null && product['id'].toString().isNotEmpty) {
                          final productId = product['id']!;

                          if (product['isLiked'] == 'false') {
                            wishlistController.addToWishlist(productId, onSuccess: (wishlistItemId) {
                              cWebHomeController.getProductsByType(cWebHomeController.selectedProductType.value);
                            });
                          } else {
                            wishlistController.removeFromWishList(productId: product["id"] ?? '');
                            cWebHomeController.getProductsByType(cWebHomeController.selectedProductType.value);
                          }
                        }
                      },
                    );
                  }),
                  Spacing.height(15),
                  SubscriptionPackSection(
                    subscriptionController: subscriptionController,
                    showLastWidget: true,
                    buttonName: AppTexts.selectProducts,
                    cardTitle: AppTexts.subscribeYourOwnList,
                  ),
                  Spacing.height(40),
                  CommonText(text: AppTexts.recentView, fontSize: AppDimensions.fontSmall, fontWeight: AppFontWeights.extraBold, color: AppColors.buttonColor),
                  ProductRecommendationsView(cWebHomeController: cWebHomeController, showLastWidget: true),
                  Spacing.height(40),
                  CommonText(text: AppTexts.wishlistProducts, fontSize: AppDimensions.fontSmall, fontWeight: AppFontWeights.extraBold, color: AppColors.buttonColor),
                  Obx(() {
                    final wishlistProducts = wishlistController.wishlistItems.where((item) => item.product != null).map((item) {
                      final product = item.product!;

                      return {
                        'id': product.id,
                        'name': product.name,
                        'image': (product.images.isNotEmpty) ? product.images.first : '',
                        'weight': product.weight,
                        'price': (product.displayPrice != 0) ? '₹${product.displayPrice.toStringAsFixed(2)}' : (product.pricePerKg != 0) ? '₹${product.pricePerKg.toStringAsFixed(2)}' : '₹0.00',
                        'mrp': product.mrp,
                        'discount': product.offer,
                        'offer': product.offer,
                        'rating': product.averageRating.toString(),
                        'isLiked': product.isLiked.toString(),
                        'wishlistItemId': item.id,
                      };
                    }).toList();

                    return ProductRecommendationsView(
                      cWebHomeController: cWebHomeController,
                      cartController: cartController,
                      wishlistController: wishlistController,
                      isAddToBagLoading: cartController.isAddToCartLoading.value,
                      productsOverride: wishlistProducts,
                      showLastWidget: true,
                      showFavoriteAsFilled: true,
                      onAddToBag: (product) {
                        if (product['id'] != null && product['id'].toString().isNotEmpty) {
                          cartController.postCartData(productId: product['id'] ?? "");
                        }
                      },
                      onFavorite: (product) {
                        final wishlistItemId = product['wishlistItemId'] ?? '';
                        if (wishlistItemId.isNotEmpty) {
                          wishlistController.removeFromWishList(productId: product['id'] ?? '');
                        }
                      },
                    );
                  }),
                ],
              ),
            ),
            CommonWebFooter(),
          ],
        ),
      ),
    );
  }
}
