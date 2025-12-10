import 'package:ege_main_app/customer/controller/favorite/favorite_controller.dart';
import 'package:ege_main_app/customer/controller/home/home_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/cart%20_checklist/cart_checklist_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/checkout/checkout_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/profile/carbon_Impact_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/subscription/customer_manage_subscription_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/wishlish/filter_bottom_sheet.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c-web_produc_recommendations.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerMobileWishlistScreen extends StatefulWidget {
  const CustomerMobileWishlistScreen({super.key});

  @override
  State<CustomerMobileWishlistScreen> createState() => _CustomerMobileWishlistScreenState();
}

class _CustomerMobileWishlistScreenState extends State<CustomerMobileWishlistScreen> {
  final FavoriteController favoriteController = Get.put(FavoriteController());
  final WishListController wishListController = Get.put(WishListController());
  final HomeController homeController = Get.put(HomeController());

  @override
  void initState() {
    // TODO: implement initState
    favoriteController.productListCheck.value = false;
    wishListController.getWishlist();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        leading: InkWell(
          splashColor: AppColors.transparent,
          onTap: () {},
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        title: "Wishlist",
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: AppDimensions.paddingAllMedium,
              child: Container(
                decoration: BoxDecoration(
                  // color: Colors.grey[100],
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
                    hintText: 'Search',
                    hintStyle: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 16,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.grey[600],
                    ),
                    suffixIcon: Obx(() => wishListController.searchQuery.value.isNotEmpty
                        ? IconButton(
                            icon: Icon(
                              Icons.close,
                              color: Colors.grey[600],
                              size: 20,
                            ),
                            onPressed: () {
                              wishListController.clearSearch();
                            },
                          )
                        : SizedBox.shrink()),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  textInputAction: TextInputAction.search,
                ),
              ),
            ),
            Spacing.height(10),
            InkWell(
                onTap: () {
                  Get.to(()=> CartChecklistScreen());
                },
                child: Text("Checklist Screen")),
            Spacing.height(10),
            InkWell(
                onTap: () {
                  Get.to(()=> CustomerMobileCarbonImpactScreen());
                },
                child: Text("CManage Subscription Screen")),
            Spacing.height(10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              child: Row(
                children: favoriteController.filters.asMap().entries.map((entry) {
                  int index = entry.key;
                  var filter = entry.value;
                  return Padding(
                    padding: EdgeInsets.only(right: 8.0.w),
                    child: Obx(() => FilterButton(
                          label: filter['label'],
                          icon: filter['icon'],
                          isHighlighted: favoriteController.selectedFilterIndex.value == index,
                          onTap: () {
                            if (index == 1) {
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
            Spacing.height(10),
            Padding(
              padding: AppDimensions.paddingHorizontalMedium,
              child: Row(
                children: [
                  Obx(() => CommonText(
                    text: '${wishListController.filteredWishlistItems.length} Products',
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: FontWeight.bold,
                  )),
                  Spacer(),
                  Obx(
                    () {
                      return InkWell(
                        splashColor: AppColors.transparent,
                        onTap: () {
                          favoriteController.productListCheck.value = !favoriteController.productListCheck.value;
                          print("object====>${favoriteController.productListCheck.value}");
                        },
                        child: favoriteController.productListCheck.value ? getSvgImage("layout_list.svg") : getSvgImage("more.svg"),
                      );
                    },
                  )
                ],
              ),
            ),
            Spacing.height(5),
            Obx(
              () {
                if(wishListController.isLoadingWishlist.value){
                  return CommonLoader();
                }

                if (wishListController.filteredWishlistItems.isEmpty) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 50.h),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 60,
                            color: Colors.grey[400],
                          ),
                          Spacing.height(16),
                          NoDataFound(message:wishListController.searchQuery.value.isNotEmpty ? 'No products found' : 'Your wishlist is empty'),
                        ],
                      ),
                    ),
                  );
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
                          
                          final productName = product?.name ?? 'Unknown Product';
                          final productPrice = product != null 
                              ? '\$${product.pricePerKg.toStringAsFixed(2)} per kg'
                              : '\$0.00 per kg';
                          final productImage = (product?.images.isNotEmpty ?? false)
                              ? product!.images.first
                              : 'https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=300&h=200&fit=crop';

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
                                            color: Colors.grey[200],
                                            child: Center(
                                              child: CircularProgressIndicator(
                                                color: AppColors.buttonColor,
                                                strokeWidth: 2,
                                              ),
                                            ),
                                          );
                                        },
                                        errorBuilder: (context, error, stackTrace) {
                                          return Container(
                                            color: Colors.grey[300],
                                            child: Icon(
                                              Icons.image_not_supported_outlined,
                                              color: Colors.grey[400],
                                              size: 32,
                                            ),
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
                                        CommonText(
                                          text: productName,
                                          fontSize: AppDimensions.fontXMedium,
                                          fontWeight: AppFontWeights.medium,
                                        ),
                                        Spacing.height(5),
                                        CommonText(
                                          text: productPrice,
                                          fontSize: AppDimensions.fontXMedium,
                                          fontWeight: AppFontWeights.bold,
                                        ),
                                        Spacing.height(5),
                                      ],
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      wishListController.removeFromWishlist(item.id);
                                    },
                                    child: Icon(
                                      Icons.favorite_border ,
                                      color: AppColors.blueGrey,
                                      size: 24,
                                    ),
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
                    final products = wishListController.filteredWishlistItems
                        .where((item) => item.product != null)
                        .map((item) {
                      final p = item.product!;
                      return {
                        'name': p.name,
                        'image': (p.images.isNotEmpty) ? p.images.first : '',
                        'weight': '4kg',
                        'price': '₹${p.pricePerKg.toStringAsFixed(2)}',
                        'mrp': '₹${(p.pricePerKg * 1.2).toStringAsFixed(2)}',
                        'discount': '20% OFF',
                        'offer': (p.isMostSelling == true) ? '10%\noff' : '',
                        'rating': p.averageRating.toString() ?? '0.0',
                      };
                    }).toList();

                    return ProductRecommendationsView(
                      showHeader: false,
                      productsOverride: products,
                      showFavoriteAsFilled: true,
                    );
                  }),
                );
                // Padding(
                //   padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium.h),
                //   child: Obx(() {
                //     final products = wishListController.filteredWishlistItems
                //         .where((item) => item.product != null)
                //         .map((item) {
                //       final p = item.product!;
                //       return {
                //         'name': p.name ?? '',
                //         'image': (p.images != null && p.images.isNotEmpty) ? p.images.first : '',
                //         'weight': p.weight ?? '0 kg',
                //         'price': (p.displayPrice != null && p.displayPrice != 0)
                //             ? '₹${p.displayPrice!.toStringAsFixed(2)}'
                //             : (p.pricePerKg != null && p.pricePerKg != 0)
                //             ? '₹${p.pricePerKg!.toStringAsFixed(2)}'
                //             : '₹0.00',
                //         'mrp': p.mrp ?? '00',
                //         'discount': p.offer ?? '00',
                //         'offer': p.offer ?? '00',
                //         'rating': p.averageRating?.toString() ?? '0.0',
                //         'isLiked': p.isLiked?.toString() ?? 'false'
                //       };
                //     }).toList();
                //
                //     return ProductRecommendationsView(
                //       showHeader: false,
                //       productsOverride: products,
                //       showFavoriteAsFilled: true,
                //     );
                //   }),
                // );
              },
            ),
            Spacing.height(20),
          ],
        ),
      ),
    );
  }

  void _showSortBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.transparent,
      isScrollControlled: true, // Add this line
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              // Add constraints to prevent overflow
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
                        for (int i = 0; i < wishListController.filterOptions.length; i++) ...[
                          _buildSortOption(wishListController.filterOptions[i], setModalState),
                          if (i < wishListController.filterOptions.length - 1)
                            Divider(
                              height: 1,
                              thickness: 1,
                              color: AppColors.blueLightGray,
                              indent: 20,
                              endIndent: 20,
                            ),
                        ]
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0.h),
                      child: CommonButton(
                          width: double.infinity,
                          text: 'Save',
                          onPressed: () {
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
      if (result != null) {
        print('Selected filters: $result');
      }
    });
  }

  Widget _buildSortOption(String title, StateSetter setModalState) {
    bool isSelected = favoriteController.selectedSortOption == title;

    return GestureDetector(
      onTap: () {
        setModalState(() {
          favoriteController.selectedSortOption = title;
        });
        setState(() {
          favoriteController.selectedSortOption = title;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommonText(
              text: title,
              fontSize: AppDimensions.fontMedium,
              fontWeight: AppFontWeights.medium,
              color: AppColors.buttonColor,
            ),
            Container(
              width: 20.w,
              height: 20.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? Color(0xFF1A2B47) : AppColors.blueLightGray,
                  width: 1,
                ),
                // color: isSelected ? Color(0xFF1A2B47) : Colors.transparent,
              ),
              child: isSelected
                  ? Icon(
                      Icons.circle,
                      size: 12,
                      color: AppColors.buttonColor,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class FilterButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool isHighlighted;
  final VoidCallback onTap;

  const FilterButton({
    super.key,
    required this.label,
    this.icon,
    this.isHighlighted = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: BorderSide(
          color: isHighlighted ? AppColors.darkOrange : AppColors.borderColor,
        ),
        foregroundColor: AppColors.backGroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      ),
      onPressed: onTap,
      child: Row(
        children: [
          CommonText(
            text: label,
            color: isHighlighted ? AppColors.darkOrange : AppColors.buttonColor,
            fontSize: AppDimensions.fontSmall,
            fontWeight: AppFontWeights.medium,
          ),
          if (icon != null) ...[
            Spacing.width(4),
            Padding(
              padding: EdgeInsets.only(top: 4.h),
              child: Icon(
                icon,
                size: 20,
                color: isHighlighted ? AppColors.darkOrange : AppColors.buttonColor,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
