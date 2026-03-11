import 'package:ege_main_app/customer/web/screen/wishlist/customer_web_wishlist_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/controller/my_order/my_order_controller.dart';
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_wishList_product_bag_card.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:intl/intl.dart';
import '../../../../widgets/common_loader/common_loader.dart';
import '../../../controller/cart/cart_controller.dart';
import '../../../controller/home/home_controller.dart';
import '../../../web_updated/c_web_widget/c-web_produc_recommendations.dart';
import '../../../web_updated/c_web_widget/c_web_common_header_widget.dart';
import '../../../web_updated/controller/home/c_web_home_controller.dart';
import '../../../web_updated/screens/screens/c_web_map.dart';
import '../invoice/customer_web_invoice_screen.dart';

class CustomerWebMyOrderDetailsScreen extends StatefulWidget {
  const CustomerWebMyOrderDetailsScreen({super.key, required this.orderId});

  final String orderId;

  @override
  State<CustomerWebMyOrderDetailsScreen> createState() =>
      _CustomerWebMyOrderDetailsScreenState();
}

class _CustomerWebMyOrderDetailsScreenState
    extends State<CustomerWebMyOrderDetailsScreen> {
  final MyOrderController myOrderController = Get.put(MyOrderController());
  final ProductSearchController searchController =
      Get.put(ProductSearchController());
  final WishListController wishListController = Get.put(WishListController());
  final HomeController homeController = Get.put(HomeController());
  final WishListController wishlistController = Get.put(WishListController());
  final CartController cartController = Get.put(CartController());
  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());

  @override
  void initState() {
    myOrderController.getOrderByIdDetails(orderId: widget.orderId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTabletOrMobile = constraints.maxWidth < 900;
        return Scaffold(
          backgroundColor: AppColors.backGroundColor,
          body: SingleChildScrollView(
            child: Center(
              child: Column(
                children: [
                  CommonHeaderWidget(
                    isTopBanner: true,
                    onPressed: () {
                      Get.to(CustomerWebWishlistScreen());
                    },
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonText(
                            text: AppTexts.orderDetail,
                            fontSize: AppDimensions.fontXLarge26,
                            fontWeight: AppFontWeights.bold,
                            color: AppColors.buttonColor),
                        Spacing.height(50),
                        isTabletOrMobile
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildLeftSection(),
                                  Spacing.height(24),
                                  _buildRightSection(),
                                ],
                              )
                            : Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(child: _buildLeftSection()),
                                  Spacing.width(50),
                                  Expanded(child: _buildRightSection()),
                                ],
                              ),
                        Spacing.height(90),
                        Obx(() {
                          final products = cWebHomeController.productTypeList
                              .map((p) => {
                                    'id': p.id ?? '',
                                    'name': p.name ?? '',
                                    'image': (p.images != null &&
                                            p.images!.isNotEmpty)
                                        ? p.images!.first
                                        : '',
                                    'weight': p.weight ?? '0 kg',
                                    'price': (p.displayPrice != null &&
                                            p.displayPrice != 0)
                                        ? '₹${p.displayPrice!.toStringAsFixed(2)}'
                                        : (p.pricePerKg != null &&
                                                p.pricePerKg != 0)
                                            ? '₹${p.pricePerKg!.toStringAsFixed(2)}'
                                            : '₹0.00',
                                    'mrp': p.mrp ?? '00',
                                    'discount': p.offer ?? '00',
                                    'offer': p.offer ?? '00',
                                    'rating':
                                        p.averageRating?.toString() ?? '0.0',
                                    'isLiked': p.isLiked?.toString() ?? 'false',
                                  })
                              .toList();

                          return ProductRecommendationsView(
                            cartController: cartController,
                            wishlistController: wishlistController,
                            cWebHomeController: cWebHomeController,
                            productsOverride: products,
                            showHeader: false,
                            showLastWidget: false,
                            searchQuery: homeController.searchQuery.value,
                            isLoading:
                                cWebHomeController.isProductTypeLoading.value,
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
                                        cWebHomeController
                                            .selectedProductType.value);
                                  });
                                } else {
                                  wishlistController.removeFromWishList(
                                      productId: product["id"] ?? '');
                                  cWebHomeController.getProductsByType(
                                      cWebHomeController
                                          .selectedProductType.value);
                                }
                              }
                            },
                          );
                        }),
                        Spacing.height(90),
                        if (!isTabletOrMobile)
                          Padding(
                            padding: EdgeInsets.only(
                                left: Get.width * 0.05,
                                right: Get.width * 0.05,
                                bottom: Get.width * 0.01),
                            child: CommonWebFooter(padding: EdgeInsets.zero),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLeftSection() {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(18.r),
          decoration: BoxDecoration(
            color: AppColors.lightXPick,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(14.r),
                decoration: BoxDecoration(
                  color: AppColors.darkOrange,
                  shape: BoxShape.circle,
                ),
                child: getSvgImage(ImagePath.deliveredSvg,
                    height: 34.h, width: 34.w),
              ),
              Spacing.width(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                        text: AppTexts.inProgress,
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.darkOrange),
                    Spacing.height(4),
                    CommonText(
                        text: AppTexts.ordersWillBeReceivedIn2Days,
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.medium),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: AppColors.buttonColor),
            ],
          ),
        ),
        Spacing.height(18),
        Container(
          padding: EdgeInsets.fromLTRB(24.r, 24.r, 24.r, 10.r),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: AppColors.lightGray),
          ),
          child: Column(
            children: [
              Obx(() {
                final orderData = myOrderController.orderDetailList.value;

                if (orderData == null || orderData.order.purchaseNumber == null) {
                  return const SizedBox();
                }

                return _buildOrderInfoRow(
                  AppTexts.purchaseNumber,
                  '${orderData.order.purchaseNumber}',
                );
              }),
              Divider(color: AppColors.lightXGray),

              Obx(() {
                final orderData = myOrderController.orderDetailList.value;

                if (orderData == null || orderData.order.createdAt.isEmpty) {
                  return const SizedBox();
                }

                return _buildOrderInfoRow(
                  AppTexts.orderDate,
                  formatDate(orderData.order.createdAt),
                );
              }),
              Divider(color: AppColors.lightXGray),
            ],
          ),
        ),
        Spacing.height(32),
        CommonButton(
          text: AppTexts.trackOrder,
          width: double.infinity,
          backgroundColor: AppColors.buttonColor,
          textColor: AppColors.backGroundColor,
          onPressed: () {
            Get.to(CWebMap(
              orderId: "",
            ));
          },
        ),
      ],
    );
  }

  String formatDate(String dateString) {
    DateTime dateTime = DateTime.parse(dateString).toLocal();
    return DateFormat('dd MMMM yyyy, hh:mm a').format(dateTime);
  }

  Widget _buildOrderInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.r),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          CommonText(
            text: label,
            fontSize: AppDimensions.fontXMedium + 2,
            fontWeight: AppFontWeights.medium,
            color: AppColors.buttonColor,
          ),
          const Spacer(),
          CommonText(
            text: value,
            fontSize: AppDimensions.fontXMedium-5,
            fontWeight: AppFontWeights.medium,
            color: AppColors.blueLightGray,
          ),
        ],
      ),
    );
  }

  Widget _buildRightSection() {
    return Obx(() {
      if (myOrderController.isOrderDetailLoading.value) {
        return Center(child: CommonLoader());
      }

      if (myOrderController.orderDetailList.value!.order.products.isEmpty) {
        return Center(
          child: CommonText(
              text: AppTexts.emptyCart,
              fontSize: AppDimensions.fontMedium,
              color: AppColors.grayColorWild),
        );
      }
      final orderProducts =
          myOrderController.orderDetailList.value!.order.products;

      return WishListProductListCard(
        height: 500,
        isShow: true,
        products: orderProducts
            .map((cartItem) => {
                  'netWorkImage': cartItem.product.images.isNotEmpty
                      ? cartItem.product.images.first
                      : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                  'name': cartItem.product.name,
                  'quantity': '${cartItem.quantity}kg',
                  'price':
                      '₹${(cartItem.product.pricePerKg * cartItem.quantity).toStringAsFixed(2)}',
                })
            .toList(),
        quantities: myOrderController.orderDetailList.value!.order.products
            .map((item) => item.quantity)
            .toList(),
        favorites:
            orderProducts.map((item) => item.product.isLiked ?? false).toList(),
        onQuantityIncrement: (index) {
        },
        onQuantityDecrement: (index) {
        },
        onFavoriteToWishlist: (index) {
          final orderItem = orderProducts[index];
          final product = orderItem.product;

          if (product.isLiked == true) {
            wishListController.removeFromWishList(productId: product.id);
          } else {
            wishListController.addToWishlist(product.id ?? '',
                onSuccess: (wishlistItemId) {
            });
          }
        },
        onDeleteToWishlist: (index) {
        },
      );
    });
  }
}
