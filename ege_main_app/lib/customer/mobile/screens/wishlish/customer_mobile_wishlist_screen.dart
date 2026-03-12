import 'dart:convert';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/home/home_controller.dart';
import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/wishlish/filter_bottom_sheet.dart';
import 'package:ege_main_app/customer/models/wishlist/selected_product_model.dart';
import 'package:ege_main_app/customer/states/no_results_widget.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c-web_produc_recommendations.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../controller/favorite/favorite_controller.dart';

class CustomerMobileWishlistScreen extends StatefulWidget {
  const CustomerMobileWishlistScreen({super.key});

  @override
  State<CustomerMobileWishlistScreen> createState() => _CustomerMobileWishlistScreenState();
}

class _CustomerMobileWishlistScreenState extends State<CustomerMobileWishlistScreen> {
  final FavoriteController favoriteController = Get.put(FavoriteController());
  final WishListController wishListController = Get.put(WishListController());
  final CWebHomeController customerWebHomeController = Get.put(CWebHomeController());
  final HomeController homeController = Get.put(HomeController());
  final CartController cartController = Get.put(CartController());
  final ProfileController profileController = Get.put(ProfileController());

  @override
  void initState() {
    favoriteController.productListCheck.value = false;
    wishListController.getWishlist();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        showGradient: true,
        leading: InkWell(
          splashColor: AppColors.transparent,
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        title: AppTexts.wishlist,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: AppDimensions.paddingAllSmall,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.lightGray),
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    child: TextField(
                      controller: wishListController.searchController,
                      focusNode: wishListController.searchFocusNode,
                      onChanged: (value) {
                        wishListController.updateSearchQuery(value);
                      },
                      decoration: InputDecoration(
                        hintText: AppTexts.search,
                        hintStyle: TextStyle(color: AppColors.blueGrey, fontSize: AppDimensions.fontXMedium),
                        prefixIcon: Icon(Icons.search, color: AppColors.darkGray),
                        suffixIcon: Obx(() => wishListController.searchQuery.value.isNotEmpty
                            ? IconButton(
                                icon: Icon(Icons.close, color: AppColors.darkGray, size: 20.sp),
                                onPressed: () {
                                  wishListController.clearSearch();
                                },
                              )
                            : SizedBox.shrink()),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                      ),
                      textInputAction: TextInputAction.search,
                    ),
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                  child: Row(
                    children: favoriteController.filters.asMap().entries.where((entry) => entry.key != 3).map((entry) {
                      int index = entry.key;
                      var filter = entry.value;
                      return Padding(
                        padding: EdgeInsets.only(right: 8.0.w),
                        child: Obx(() => FilterButton(
                              label: filter['label'],
                              icon: filter['icon'],
                              isHighlighted: favoriteController.selectedFilterIndex.value == index,
                              onTap: () {
                                if (index == 0) {
                                  wishListController.getWishlist();
                                } else if (index == 1) {
                                  _showSortBottomSheet();
                                } else if (index == 3) {
                                  _showFilterBottomSheet(context);
                                }
                                favoriteController.selectedFilterIndex.value = index;
                              },
                            )),
                      );
                    }).toList(),
                  ),
                ),
                Spacing.height(15),
                Padding(
                  padding: AppDimensions.paddingHorizontalMedium,
                  child: Row(
                    children: [
                      Obx(
                        () => CommonText(text: '${wishListController.filteredWishlistItems.length} ${AppTexts.products}', fontSize: AppDimensions.fontXMedium, fontWeight: FontWeight.bold),
                      ),
                      Spacer(),
                      Obx(() => wishListController.isLongPressMode.value
                          ? InkWell(
                              onTap: () {
                                wishListController.isLongPressMode.value = false;
                                wishListController.selectedProducts.clear();
                              },
                              child: CommonText(text: AppTexts.cancel, color: AppColors.darkOrange, fontSize: AppDimensions.fontSmall, fontWeight: AppFontWeights.medium),
                            )
                          : InkWell(
                              splashColor: AppColors.transparent,
                              onTap: () {
                                favoriteController.productListCheck.value = !favoriteController.productListCheck.value;
                              },
                              child: favoriteController.productListCheck.value ? getSvgImage(ImagePath.layoutListSvg) : getSvgImage(ImagePath.more),
                            )),
                    ],
                  ),
                ),
                Spacing.height(5),
                Obx(
                  () {
                    if (wishListController.isLoadingWishlist.value) {
                      return CommonLoader();
                    }
            
                    if (wishListController.filteredWishlistItems.isEmpty) {
                      if (wishListController.searchQuery.value.isNotEmpty) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 50.h),
                          child: NoResultsWidget(
                            searchText: wishListController.searchQuery.value,
                            onTryAnotherKeyword: () {
                              wishListController.clearSearch();
                            },
                          ),
                        );
                      } else {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 50.h),
                          child: NoDataFound(message: AppTexts.emptyWishlist),
                        );
                      }
                    }
            
                    return favoriteController.productListCheck.value
                        ? ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.symmetric(vertical: 8.h),
                            itemCount: wishListController.filteredWishlistItems.length,
                            itemBuilder: (context, index) {
                              final item = wishListController.filteredWishlistItems[index];
                              final product = item.product;
            
                              final productName = product?.name ?? '-';
                              final productPrice = product != null ? '₹${product.pricePerKg.toStringAsFixed(2)} ${AppTexts.perKg}' : '₹0.00 ${AppTexts.perKg}';
                              final productImage = (product?.images.isNotEmpty ?? false) ? product!.images.first : 'https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=300&h=200&fit=crop';
            
                              return Padding(
                                padding: EdgeInsets.only(bottom: 15.h),
                                child: Container(
                                  padding: AppDimensions.paddingHorizontalLarge,
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height: 88.h,
                                        width: 88.w,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(8.r),
                                          color: Colors.grey[200],
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(8.r),
                                          child: Image.network(
                                            productImage,
                                            fit: BoxFit.cover,
                                            loadingBuilder: (context, child, loadingProgress) {
                                              if (loadingProgress == null) return child;
                                              return Container(
                                                color: AppColors.blueGrey,
                                                child: Center(
                                                  child: CommonLoader(),
                                                ),
                                              );
                                            },
                                            errorBuilder: (context, error, stackTrace) {
                                              return Image.network(
                                                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                                                width: double.infinity,
                                                fit: BoxFit.cover,
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                      Spacing.width(12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            CommonText(text: productName, fontSize: AppDimensions.fontXMedium, fontWeight: AppFontWeights.medium),
                                            Spacing.height(5),
                                            Obx(() {
                                              final customerType = profileController.profileData.value?.customerType ?? ApiParams.b2b;
                                              final price = Constant.calculatePriceByCustomerType(
                                                customerType: customerType,
                                                pricePerKg: product?.pricePerKg ?? 0,
                                                retailMarkupPercent: product?.retailMarkupPercent ?? 0,
                                              );
                                              return CommonText(
                                                text: '₹${price.toStringAsFixed(2)} ${AppTexts.perKg}',
                                                fontSize: AppDimensions.fontXMedium,
                                                fontWeight: AppFontWeights.bold,
                                              );
                                            }),
                                            Spacing.height(5),
                                          ],
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          wishListController.removeFromWishList(productId: item.product?.id);
                                        },
                                        child: Icon(Icons.favorite, color: AppColors.pinkMagenta, size: 24.sp),
                                        // child: Icon(Icons.favorite_border, color: AppColors.blueGrey, size: 24.sp),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          )
                        : Padding(
                            padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium.h),
                            child: Obx(() {
                              final customerType = profileController.profileData.value?.customerType ?? ApiParams.b2b;
                              final products = wishListController.filteredWishlistItems.where((item) => item.product != null).map((item) {
                                final p = item.product!;
                                final price = Constant.calculatePriceByCustomerType(
                                  customerType: customerType,
                                  pricePerKg: p.pricePerKg ?? 0,
                                  retailMarkupPercent: p.retailMarkupPercent ?? 0,
                                );
                                return {
                                  'id': p.id ?? '',
                                  'name': p.name,
                                  'image': (p.images.isNotEmpty) ? p.images.first : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                                  'weight': p.weight,
                                  'price': '₹${price.toStringAsFixed(2)}',
                                  'mrp': p.mrp,
                                  'discount': p.offer,
                                  'offer': p.offer,
                                  'rating': p.averageRating.toString(),
                                  'isLiked': p.isLiked.toString()
                                };
                              }).toList();
            
                              return ProductRecommendationsView(
                                cWebHomeController: customerWebHomeController,
                                onLongTap: () {
                                  print("fsdfsafsga");
                                  wishListController.isLongPressMode.value = true;
                                },
                                onSelectionTap: (product) {
                                  final productId = product['id'];
                                  if (productId != null) {
                                    final existingProduct = wishListController.selectedProducts.firstWhereOrNull((p) => p.id == productId);
                                    if (existingProduct != null) {
                                      wishListController.selectedProducts.remove(existingProduct);
                                    } else {
                                      /*
                                      final weightString = product['weight'] ?? '1';
                                      final parsedQty = double.tryParse(
                                        weightString.replaceAll(RegExp(r'[^0-9.]'), ''),
                                      ) ?? 1.0;
                                      final qty = parsedQty.toInt().clamp(1, 999);*/
            
                                      wishListController.selectedProducts.add(SelectedProduct(id: productId, quantity: 1));
                                    }
                                  }
                                },
                                isSelected: (product) => wishListController.selectedProducts.any((p) => p.id == product['id']),
                                isShowSelection: wishListController.isLongPressMode,
                                cartController: cartController,
                                wishlistController: wishListController,
                                showHeader: false,
                                productsOverride: products,
                                showFavoriteAsFilled: true,
                                isAddToBagLoading: cartController.isAddToCartLoading.value,
                                onAddToBag: (product) {
                                  print("Adding to bag: ${product['name']}");
                                  print("Adding to id: ${product['id']}");
                                  if (product['id'] != null && product['id'].toString().isNotEmpty) {
                                    cartController.postCartData(productId: (product['id'] ?? ""));
                                  }
                                },
                                onFavorite: (product) {
                                  print("product name: ${product['name']}");
                                  print("product id: ${product['id']}");
                                  if (product['id'] != null && product['id'].toString().isNotEmpty) {
                                    final productId = product['id']!;
            
                                    if (product['isLiked'] == 'false') {
                                      wishListController.addToWishlist(productId, onSuccess: (wishlistItemId) {
                                        customerWebHomeController.getProductsByType(customerWebHomeController.selectedProductType.value);
                                      });
                                    } else {
                                      wishListController.removeFromWishList(productId: productId ?? '');
                                      // wishListController.removeFromWishList(productId : product["wishlistItemId"] ?? '');
                                      customerWebHomeController.getProductsByType(customerWebHomeController.selectedProductType.value);
                                    }
                                  }
                                },
                              );
                            }),
                          );
                  },
                ),
                SizedBox(height: MediaQuery.of(context).size.height),
              ],
            ),
          ),
          Obx(
                () {
              return !wishListController.isLoadingWishlist.value
                  ? Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: AppDimensions.paddingAllLarge,
                  decoration: BoxDecoration(
                    color: AppColors.backGroundColor,
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: Offset(0, -2)),
                    ],
                  ),
                  child:  CommonButton(
                    width: double.infinity,
                    backgroundColor: AppColors.pinkMagenta,
                    text: AppTexts.subscribeItems,
                    isLoading: wishListController.isSubscribing.value,
                    onPressed: () {
                      if (wishListController.selectedProducts.isEmpty) {
                        Constant().showCommonSnackBar(message: "Please select products to subscribe", isError: false);
                        return;
                      }
                      if (wishListController.isSubscribing.value) return;
                      wishListController.isSubscribing.value = true;
                      wishListController.wishListSubcribeItem(wishListController.selectedProducts);
                    },
                  ),
                ),
              )
                  : SizedBox.shrink();
            },
          )
        ],
      ),
    );
  }

  void _showSortBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.transparent,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.8,
              ),
              decoration: BoxDecoration(
                color: AppColors.backGroundColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      margin: EdgeInsets.only(top: 12.h),
                      width: 40.w,
                      height: 4.h,
                      decoration: BoxDecoration(
                        color: AppColors.blueLightGray,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(20.r),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Icon(
                              Icons.close,
                              color: AppColors.blueLightGray,
                              size: 24,
                            ),
                          ),
                          Spacer(),
                          CommonText(
                            text: 'Sort By',
                            fontSize: AppDimensions.fontMedium,
                            fontWeight: AppFontWeights.bold,
                          ),
                          Spacer(),
                        ],
                      ),
                    ),
                    // Column(
                    //   children: sortOptions.map((option) => _buildSortOption(option, setModalState)).toList(),
                    // ),
                    Column(
                      children: [
                        for (int i = 0; i < wishListController.sortOptions.length; i++) ...[
                          _buildSortOption(wishListController.sortOptions[i], setModalState),
                          if (i < wishListController.sortOptions.length - 1) Divider(height: 1, thickness: 1, color: AppColors.blueLightGray, indent: 20, endIndent: 20),
                        ]
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0.h),
                      child: CommonButton(
                          width: double.infinity,
                          text: AppTexts.save,
                          onPressed: () {
                            wishListController.getWishlistWithSort();
                            Get.back();
                          }),
                    ),
                    SizedBox(height: MediaQuery.of(context).padding.bottom + 20),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
      ),
      builder: (context) => const FilterBottomSheet(),
    ).then((result) {
      if (result != null) {}
    });
  }

  Widget _buildSortOption(String title, StateSetter setModalState) {
    return Obx(() {
      bool isSelected = wishListController.selectedSortOption.value == title;

      return GestureDetector(
        onTap: () {
          setModalState(() {
            wishListController.updateSortOption(title);
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(text: title, fontSize: AppDimensions.fontMedium, fontWeight: AppFontWeights.medium, color: AppColors.buttonColor),
              Container(
                  width: 20.w,
                  height: 20.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: isSelected ? Color(0xFF1A2B47) : AppColors.blueLightGray, width: 1.w),
                  ),
                  child: isSelected ? Icon(Icons.circle, size: 12.sp, color: AppColors.buttonColor) : null),
            ],
          ),
        ),
      );
    });
  }
}

class FilterButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool isHighlighted;
  final VoidCallback onTap;

  const FilterButton({super.key, required this.label, this.icon, this.isHighlighted = false, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: isHighlighted ? AppColors.darkOrange : AppColors.borderColor),
        foregroundColor: AppColors.backGroundColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      ),
      onPressed: onTap,
      child: Row(
        children: [
          CommonText(text: label, color: isHighlighted ? AppColors.darkOrange : AppColors.buttonColor, fontSize: AppDimensions.fontSmall, fontWeight: AppFontWeights.medium),
          if (icon != null) ...[
            Spacing.width(4),
            Padding(
              padding: EdgeInsets.only(top: 4.h),
              child: Icon(icon, size: 20.sp, color: isHighlighted ? AppColors.darkOrange : AppColors.buttonColor),
            ),
          ],
        ],
      ),
    );
  }
}
