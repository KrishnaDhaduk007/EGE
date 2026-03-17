import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api_service/api_params.dart';
import '../../../../utils/colors.dart';
import '../../../../utils/constant.dart';
import '../../../../widgets/common_loader/common_loader.dart';
import '../../../controller/cart/cart_controller.dart';
import '../../../controller/home/home_controller.dart';
import '../../../controller/search/search_controller.dart';
import '../../../controller/subscription/subscription_controller.dart';
import '../../../web/screen/order/customer_web_order_screen.dart';
import '../../../widgets/common_web_footer.dart';
import '../../../widgets/spacing_widget.dart';
import '../../c_web_widget/c-web_produc_recommendations.dart';
import '../../c_web_widget/c_web_common_header_widget.dart';
import '../../controller/home/c_web_home_controller.dart';

class AllProductScreen extends StatefulWidget {
  const AllProductScreen({super.key, required this.isLoading, required this.productList, required this.type});
  final RxBool isLoading;
  final RxList<dynamic>  productList;
  final ProductListType type;

  @override
  State<AllProductScreen> createState() => _AllProductScreenState();
}

class _AllProductScreenState extends State<AllProductScreen> {
  EdgeInsets _pagePadding(double w) {
    if (w >= 1440) return EdgeInsets.symmetric(horizontal: w * 0.09);
    if (w >= 1024) return EdgeInsets.symmetric(horizontal: w * 0.06);
    if (w >= 600) return EdgeInsets.symmetric(horizontal: w * 0.04);
    return const EdgeInsets.symmetric(horizontal: 16);
  }
  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());
  final HomeController homeController = Get.put(HomeController());
  final CartController cartController = Get.put(CartController());
  final ProfileController profileController = Get.put(ProfileController());
  final WishListController wishlistController = Get.put(WishListController());
  final SubscriptionController subscriptionController = Get.put(SubscriptionController());
  final ProductSearchController productSearchController = Get.put(ProductSearchController());


  @override
  Widget build(BuildContext context) {
    final profile = profileController.profileData.value;
    final customerType = profile?.customerType ?? ApiParams.b2b;
    final w = MediaQuery.of(context).size.width;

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
                  Spacing.height(24),
                  Obx(() {
                    if(
                    widget.isLoading.value){
                      return CommonLoader();
                    }
                   dynamic  products;
                    if(widget.type == ProductListType.wishlist){
                      Map<String, String> mapToProductMap(dynamic p, String customerType) {
                        final product = (p.product != null) ? p.product : p;

                        return {
                          'id': product?.id?.toString() ?? '',
                          'name': product?.name ?? '',
                          'image': (product?.images != null && product.images.isNotEmpty)
                              ? product.images.first.toString()
                              : '',
                          'weight': product?.pricePerKg?.toString() ?? '0 kg',
                          'price': (product?.pricePerKg != null && product.pricePerKg != 0)
                              ? '₹${Constant.calculatePriceByCustomerType(
                            customerType: customerType,
                            pricePerKg: product.pricePerKg!,
                            retailMarkupPercent: product.retailMarkupPercent ?? 0,
                          ).toStringAsFixed(2)}'
                              : '₹0.00',
                          'mrp': product?.displayPrice?.toString() ?? '00',
                          'discount': product?.displayPrice?.toString() ?? '00',
                          'offer': product?.displayPrice?.toString() ?? '00',
                          'rating': product?.averageRating?.toString() ?? '0.0',
                          'isLiked': product?.isLiked?.toString() ?? 'false',
                        };
                      }
                       products = widget.productList
                          .map((p) => mapToProductMap(p, customerType))
                          .toList();
                    } else if(widget.type == ProductListType.recent){
                       products = productSearchController.recentProductList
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
                          customerType: customerType,pricePerKg: p.pricePerKg!, retailMarkupPercent: p.retailMarkupPercent ?? 0,).toStringAsFixed(2)}'
                            : '₹0.00',
                        'mrp': p.displayPrice.toString() ?? '00',
                        'discount':  p.displayPrice.toString()  ?? '00',
                        'offer': p.displayPrice.toString() ?? '00',
                        'rating': p.averageRating.toString() ?? '0.0',
                        'isLiked': p.isLiked.toString() ?? 'false',
                      })
                          .toList();
                    }else if(widget.type == ProductListType.productType){
                     products = cWebHomeController.productTypeList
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

                    }

                    return ProductRecommendationsView(
                      cartController: cartController,
                      isGridView: true,
                      wishlistController: wishlistController,
                      cWebHomeController: cWebHomeController,
                      productsOverride: products,
                      showHeader: false,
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
                      },
                    );
                  }),
                ],
              ),
            ),
            Spacing.height(40),
            CommonWebFooter(
            ),
          ],
        ),
      )
    );
  }
}
enum ProductListType {
  normal,
  recent,
  wishlist,
  search,
  productType,
}