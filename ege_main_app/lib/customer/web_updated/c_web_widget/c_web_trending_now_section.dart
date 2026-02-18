import 'dart:async';

import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_common_explore_more_card.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/widgets/custom_rating_bar.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:flutter/material.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';

import '../../mobile/screens/products_detail/products_detail_screen.dart';

class TrendingNowSection extends StatelessWidget {
  final String? titleText;
  final bool isGridView;
  final bool? isCarbonView;
  final bool? isHeader;
  final bool? isDurationWidget;
  final bool isGradient;
  final bool? lastRow;
  final bool? isShowAddToBag;
  final List<Map<String, String>>? productsOverride;
  final bool? isAddToBagLoading;
  final Function(Map<String, String> product)? onFavorite;
  final Function(Map<String, String> product)? onAddToBag;
  final Function()? onSeeAll;
  final bool showAll;
  final CartController? cartController;
  final WishListController? wishlistController;
  final String? searchQuery;
  final double? fontSize;
  final bool isVerticalList;

  TrendingNowSection({super.key, this.titleText, this.isGridView = true, this.isCarbonView, this.isHeader = true, this.isDurationWidget = false, this.isGradient = false, this.lastRow, this.productsOverride, this.onFavorite, this.onAddToBag, this.onSeeAll, this.showAll = false, this.cartController, this.wishlistController, this.isAddToBagLoading, this.searchQuery, this.isShowAddToBag, this.fontSize, this.isVerticalList = false});

  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (ctx, constraints) {
        final isMobile = constraints.maxWidth <= 600;
        final isDesktop = constraints.maxWidth > 1024;

        List<Map<String, String>> allProducts = productsOverride ?? cWebHomeController.products.value;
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
            if (isHeader!) _buildHeader(isMobile, titleText, fontSize ?? 14.sp),
            // SizedBox(height: isMobile ? 10.h : 15.h),
            Builder(
              builder: (context) {
                final products = filteredProducts;

                if (isGridView) {
                  final showPromoAtEnd = true;
                  final maxItems = 5;
                  final totalCount = isMobile ? (showAll ? products.length : (products.length >= maxItems ? maxItems : products.length)) : (showPromoAtEnd ? products.length + 1 : products.length);
                  final itemHeight = isMobile ? 200.0.h : (isDesktop ? 260.0 : 300.0);

                  return Container(
                    padding: EdgeInsets.only(left: AppDimensions.paddingMedium.w, right: AppDimensions.paddingMedium.w, top: AppDimensions.paddingMedium.h),
                    decoration: BoxDecoration(
                      gradient: isGradient
                          ? LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color(0xffFF815A),
                                Color(0xffFF815A),
                                Color(0xffFF916E),
                                Color(0xffFF916E),
                                Color(0xffFF916E),
                                Color(0xffFFC4B1),
                                Color(0xffFFD4C7),
                                Color(0xffFFD4C7),
                                Color(0xffFFE4DC),
                                Color(0xffFFFEFE),
                                Color(0xffFFFEFE),
                              ],
                            )
                          : null,
                    ),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: totalCount,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: isMobile ? 3 : (isDesktop ? 7 : 6),
                        mainAxisExtent: itemHeight,
                        mainAxisSpacing: isMobile ? 8.h : 12.h,
                        crossAxisSpacing: isMobile ? 8.w : 12.w,
                      ),
                      itemBuilder: (context, index) {
                        if (!isMobile && showPromoAtEnd && index == products.length) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 0),
                            child: ExploreMoreCardView(
                              lastRow: lastRow,
                            ),
                          );
                        }
                        return ProductCard(
                          onTap: () {
                            Get.to(() => ProductDetailScreen(
                                  productId: products[index]['id'].toString(),
                                ));
                          },
                          product: products[index],
                          isShowCarbonProduct: isCarbonView,
                          isMobile: isMobile,
                          isRatingShow: false,
                          isShowAddToBag: isShowAddToBag,
                          onFavorite: () => onFavorite?.call(products[index]),
                          onAddToBag: () => onAddToBag?.call(products[index]),
                          cartController: cartController,
                          isAddToBagLoading: isAddToBagLoading,
                          wishlistController: wishlistController,
                        );
                      },
                    ),
                  );
                } else {
                  if (isVerticalList) {
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium.w),
                      child: ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: products.length,
                        separatorBuilder: (context, index) => SizedBox(height: 12.h),
                        itemBuilder: (context, index) {
                          return SizedBox(
                            height: isMobile ? Get.width * 0.58 : 120.h,
                            child: VerticalProductCard(
                              onTap: () {
                                Get.to(() => ProductDetailScreen(productId: products[index]['id'].toString()));
                              },
                              product: products[index],
                              isShowCarbonProduct: isCarbonView,
                              isMobile: isMobile,
                              isRatingShow: false,
                              isShowAddToBag: isShowAddToBag,
                              onFavorite: () => onFavorite?.call(products[index]),
                              onAddToBag: () => onAddToBag?.call(products[index]),
                              cartController: cartController,
                              isAddToBagLoading: isAddToBagLoading,
                              wishlistController: wishlistController,
                            ),
                          );
                        },
                      ),
                    );
                  } else {
                    return SizedBox(
                      height: isMobile ? Get.width * 0.45 : Get.height * 0.35,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: products.length,
                        separatorBuilder: (context, index) => SizedBox(width: 12.w),
                        itemBuilder: (context, index) {
                          return SizedBox(
                            width: isMobile ? Get.width * 0.35 : Get.width * 0.1,
                            child: ProductCard(
                              onTap: () {},
                              product: products[index],
                              isShowCarbonProduct: isCarbonView,
                              isMobile: isMobile,
                              isRatingShow: false,
                              onFavorite: () => onFavorite?.call(products[index]),
                              onAddToBag: () => onAddToBag?.call(products[index]),
                              cartController: cartController,
                              wishlistController: wishlistController,
                            ),
                          );
                        },
                      ),
                    );
                  }
                }
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildHeader(bool isMobile, String? titleText, double fontSize) {
    return isMobile
        ? Padding(
            padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium.h),
            child: Row(
              children: [
                CommonText(
                  text: titleText ?? "",
                  fontSize: fontSize ?? 14.sp,
                  fontWeight: AppFontWeights.extraBold,
                  color: AppColors.buttonColor,
                ),
                Spacing.width(8),
                isDurationWidget == true ? DurationWidget() : SizedBox.shrink(),
                Spacer(),
                GestureDetector(
                  onTap: onSeeAll,
                  child: CommonText(
                    text: showAll ? "Show Less" : "See All",
                    fontSize: 12.sp,
                    fontWeight: AppFontWeights.semiBold,
                    color: AppColors.blueLightGray,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          )
        : Row(
            children: [
              CommonText(
                text: titleText ?? "",
                fontSize: AppDimensions.fontXLarge,
                fontWeight: AppFontWeights.semiBold,
                color: AppColors.buttonColor,
              ),
              SizedBox(width: Get.width * 0.05),
              Expanded(
                child: Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
              ),
              Spacing.width(10),
              ArrowButton(icon: Icons.arrow_back_ios_new, color: AppColors.darkGray),
              Spacing.width(10),
              ArrowButton(icon: Icons.arrow_forward_ios, color: AppColors.buttonColor),
            ],
          );
  }
}

class ProductCard extends StatelessWidget {
  final Map<String, String> product;
  final bool? isShowCarbonProduct;
  final bool? isShowAddToBag;
  final bool? isMobile;
  final bool? isFavorite;
  final bool isRatingShow;
  final void Function()? onAddToBag;
  final bool? isAddToBagLoading;
  final CartController? cartController;
  final WishListController? wishlistController;
  final void Function()? onFavorite;
  final void Function()? onTap;

  const ProductCard({super.key, required this.product, this.isShowCarbonProduct = false, this.isMobile, this.isFavorite, this.isRatingShow = true, this.onAddToBag, this.isAddToBagLoading, this.cartController, this.wishlistController, this.onFavorite, this.onTap, this.isShowAddToBag = true});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CWebHomeController>();
    final imageHeight = isMobile! ? Get.width * 0.3 : Get.height * 0.18;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          // color: AppColors.backGroundColor,
        ),
        child: SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: Image.network(
                      (product['image']?.isNotEmpty == true) ? product['image']! : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                      height: imageHeight,
                      // height: imageHeight,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Image.network(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                          height: imageHeight,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        );
                      },
                    ),
                  ),
                  if ((product['offer']?.isNotEmpty ?? false) && product['offer'] != "0% OFF") Positioned(top: 0, left: 0, child: _offerTag()),
                  Positioned(
                    top: 8.h,
                    right: 8.w,
                    child: InkWell(
                      onTap: wishlistController?.loadingProductId.value == product['id']
                          ? null
                          : () {
                              if (onFavorite != null) {
                                onFavorite!();
                              }
                            },
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Icon(
                            (product['isLiked'] == 'true') || (isFavorite != null ? isFavorite! : controller.isFavorite(product['name'] ?? "")) ? Icons.favorite : Icons.favorite_border,
                            color: (product['isLiked'] == 'true') || (isFavorite != null ? isFavorite! : controller.isFavorite(product['name'] ?? "")) ? AppColors.pinkMagenta : AppColors.darkGray,
                            size: isMobile! ? 16.sp : 20.sp,
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Positioned(
                  //   top: 8.h,
                  //   right: 25.w,
                  //   child: InkWell(
                  //     onTap:() {},
                  //     child: Stack(
                  //       alignment: Alignment.center,
                  //       children: [
                  //         Container(
                  //           decoration: BoxDecoration(
                  //               shape: BoxShape.circle,
                  //               color: AppColors.buttonColor,
                  //               border: Border.all(color: AppColors.buttonColor,width: 1.5.w),
                  //           ),
                  //           child: Icon(Icons.check,size: 14.sp,color: AppColors.backGroundColor),
                  //         )
                  //       ],
                  //     ),
                  //   ),
                  // ),
                  // if(isCarbonView??false)
                  if (isShowCarbonProduct ?? false && !isMobile!)
                    Positioned(
                      bottom: isMobile! ? 50.h : 45.h,
                      left: 20.w,
                      right: 20.w,
                      child: _lowCarbonBadge(),
                    ),
                  if (isShowAddToBag ?? false && !isMobile!)
                    Positioned(
                      bottom: 12.h,
                      left: 12.w,
                      right: 12.w,
                      child: InkWell(
                        onTap: isAddToBagLoading == true
                            ? null
                            : () {
                                print("Product: ${product['name']}");
                                if (onAddToBag != null) {
                                  onAddToBag!();
                                }
                              },
                        child: _addToBagButton(),
                      ),
                    ),
                ],
              ),
              Padding(
                padding: EdgeInsets.all(isMobile! ? 4.w : 8.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: CommonText(
                            text: product['name'] ?? "",
                            fontSize: (isMobile ?? false) ? AppDimensions.fontSmall - 3.sp : AppDimensions.fontMedium,
                            fontWeight: AppFontWeights.extraBold,
                            color: AppColors.buttonColor,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Spacing.width(4),
                        getSvgImage("carbon.svg", color: AppColors.darkGreen, height: 8.h, width: 8.w),

                        /// temp: hide this section
                        // Spacer(),
                        // CommonText(
                        //   text: product['weight'] ?? "",
                        //   fontSize: (isMobile ?? false)
                        //       ? AppDimensions.fontSmall - 8
                        //       : AppDimensions.fontMedium,
                        //   fontWeight: AppFontWeights.extraBold,
                        //   color: AppColors.buttonColor,
                        // ),
                      ],
                    ),
                    SizedBox(height: (isMobile ?? false) ? 0.w : 4.h),
                    CommonText(
                      text: product['weight'] ?? "",
                      fontSize: (isMobile ?? false) ? AppDimensions.fontSmall - 4.sp : AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.extraBold,
                      color: AppColors.buttonColor,
                    ),
                    SizedBox(height: (isMobile ?? false) ? 0.w : 4.h),
                    if (isRatingShow)
                      Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 3.h),
                            child: CustomRatingBar(
                              currentRating: double.tryParse(product['rating'] ?? "0") ?? 4,
                              onRatingChanged: (rating) {},
                              allowHalfRating: true,
                              size: 8.sp,
                              activeColor: AppColors.darkOrange,
                              isReadOnly: true,
                            ),
                          ),
                          Spacing.width(2),
                          CommonText(
                            text: product['rating'] ?? "0",
                            fontSize: (isMobile ?? false) ? AppDimensions.fontSmall - 5 : AppDimensions.fontMedium,
                            fontWeight: AppFontWeights.semiBold,
                            color: AppColors.buttonColor,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    SizedBox(height: (isMobile ?? false) ? 0.w : 4.h),
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              CommonText(
                                text: product['price'] ?? "",
                                fontSize: (isMobile ?? false) ? AppDimensions.fontSmall - 6 : AppDimensions.fontSmall,
                                fontWeight: AppFontWeights.bold,
                                color: AppColors.buttonColor,
                              ),
                              Spacing.width((isMobile ?? false) ? 0 : 4),
                              Flexible(
                                child: CommonText(
                                  text: "MRP ${product['mrp'] ?? ""}",
                                  fontSize: (isMobile ?? false) ? AppDimensions.fontSmall - 8 : AppDimensions.fontSmall,
                                  fontWeight: AppFontWeights.medium,
                                  color: AppColors.buttonColor,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if ((product['offer']?.isNotEmpty ?? false) && product['offer'] != "0% OFF")
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: (isMobile ?? false) ? 4.w : 6.w, vertical: (isMobile ?? false) ? 2.h : 4.h),
                          decoration: BoxDecoration(
                            color: AppColors.blue,
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          child: CommonText(
                            text: product['offer'] ?? "",
                            // text: product['discount'] ?? "",
                            fontSize: (isMobile ?? false) ? AppDimensions.fontSmall - 6.sp : AppDimensions.fontSmall - 2.sp,
                            fontWeight: AppFontWeights.extraBold,
                            color: AppColors.backGroundColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _addToBagButton() {
    final isLoading = isAddToBagLoading == true && cartController?.loadingProductId.value == product['id'];
    return Container(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      decoration: BoxDecoration(
        color: AppColors.blue,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Center(
        child: isLoading
            ? CommonLoader(color: AppColors.backGroundColor, size: 14.sp, strokeWidth: 2.w)
            : CommonText(
                text: AppTexts.addToBag,
                fontSize: isMobile! ? 10.sp : AppDimensions.fontNenoSmall - 1.sp,
                fontWeight: AppFontWeights.bold,
                color: AppColors.backGroundColor,
              ),
      ),
    );
  }

  Widget _lowCarbonBadge() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: isMobile! ? 2.h : 4.h),
      decoration: BoxDecoration(
        color: AppColors.darkGreen,
        borderRadius: BorderRadius.circular(20.r),
        gradient: LinearGradient(colors: [Color(0xFF009F51), Color(0xFF006031)]),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          getSvgImage(ImagePath.carbon, color: AppColors.backGroundColor, height: isMobile! ? 14.h : 16.h, width: isMobile! ? 14.w : 16.w),
          Spacing.width(2),
          CommonText(
            text: AppTexts.lowCarbonProduct,
            fontSize: isMobile! ? 5.sp : AppDimensions.fontSmall - 4.sp,
            fontWeight: AppFontWeights.semiBold,
            color: AppColors.backGroundColor,
          ),
        ],
      ),
    );
  }

  Widget _offerTag() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(bottomRight: Radius.circular(12.r), topLeft: Radius.circular(12.r)),
        gradient: LinearGradient(colors: [Color(0xFF009F51), Color(0xFF006031)]),
      ),
      child: CommonText(
        text: product['offer'] ?? "",
        fontSize: isMobile! ? 8.sp : AppDimensions.fontSmall - 4.sp,
        fontWeight: AppFontWeights.extraBold,
        color: AppColors.backGroundColor,
      ),
    );
  }
}

class VerticalProductCard extends StatelessWidget {
  final Map<String, String> product;
  final bool? isShowCarbonProduct;
  final bool? isShowAddToBag;
  final bool? isMobile;
  final bool? isFavorite;
  final bool isRatingShow;
  final void Function()? onAddToBag;
  final bool? isAddToBagLoading;
  final CartController? cartController;
  final WishListController? wishlistController;
  final void Function()? onFavorite;
  final void Function()? onTap;

  const VerticalProductCard({super.key, required this.product, this.isShowCarbonProduct = false, this.isMobile, this.isFavorite, this.isRatingShow = true, this.onAddToBag, this.isAddToBagLoading, this.cartController, this.wishlistController, this.onFavorite, this.onTap, this.isShowAddToBag = true});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CWebHomeController>();
    final imageHeight = isMobile! ? Get.width * 0.4 : Get.height * 0.18;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          // color: AppColors.backGroundColor,
        ),
        child: SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: Image.network(
                      (product['image']?.isNotEmpty == true) ? product['image']! : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                      height: imageHeight,
                      // height: imageHeight,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Image.network(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                          height: imageHeight,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        );
                      },
                    ),
                  ),
                  if ((product['offer']?.isNotEmpty ?? false) && product['offer'] != "0% OFF") Positioned(top: 0, left: 0, child: _offerTag()),
                  Positioned(
                    top: 8.h,
                    right: 8.w,
                    child: InkWell(
                      onTap: wishlistController?.loadingProductId.value == product['id']
                          ? null
                          : () {
                              if (onFavorite != null) {
                                onFavorite!();
                              }
                            },
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Icon(
                            (product['isLiked'] == 'true') || (isFavorite != null ? isFavorite! : controller.isFavorite(product['name'] ?? "")) ? Icons.favorite : Icons.favorite_border,
                            color: (product['isLiked'] == 'true') || (isFavorite != null ? isFavorite! : controller.isFavorite(product['name'] ?? "")) ? AppColors.pinkMagenta : AppColors.darkGray,
                            size: isMobile! ? 16.sp : 20.sp,
                          ),
                        ],
                      ),
                    ),
                  ),
                  // if(isCarbonView??false)
                  if (isShowCarbonProduct ?? false && !isMobile!)
                    Positioned(
                      bottom: isMobile! ? 50.h : 45.h,
                      left: 20.w,
                      right: 20.w,
                      child: _lowCarbonBadge(),
                    ),
                  if (isShowAddToBag ?? false && !isMobile!)
                    Positioned(
                      bottom: 12.h,
                      left: 12.w,
                      right: 12.w,
                      child: InkWell(
                        onTap: isAddToBagLoading == true
                            ? null
                            : () {
                                print("Product: ${product['name']}");
                                if (onAddToBag != null) {
                                  onAddToBag!();
                                }
                              },
                        child: _addToBagButton(),
                      ),
                    ),
                ],
              ),
              Padding(
                padding: EdgeInsets.all(isMobile! ? 4.w : 8.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonText(
                          text: product['name'] ?? "",
                          fontSize: (isMobile ?? false) ? AppDimensions.fontSmall : AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.extraBold,
                          color: AppColors.buttonColor,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Spacing.width(4),
                        getSvgImage(ImagePath.carbon, color: AppColors.darkGreen, height: 12.h, width: 12.w),
                      ],
                    ),
                    Spacing.height((isMobile ?? false) ? 0.w : 4.h),
                    Row(
                      children: [
                        CommonText(
                          text: "${product['weight']} / " ?? "",
                          fontSize: (isMobile ?? false) ? AppDimensions.fontSmall - 2.sp : AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.extraBold,
                          color: AppColors.buttonColor,
                        ),
                        Spacing.width(4),
                        Expanded(
                          child: Row(
                            children: [
                              CommonText(
                                text: product['price'] ?? "",
                                fontSize: (isMobile ?? false) ? AppDimensions.fontSmall - 2.sp : AppDimensions.fontSmall,
                                fontWeight: AppFontWeights.bold,
                                color: AppColors.buttonColor,
                              ),
                              Spacing.width((isMobile ?? false) ? 2 : 4),
                              Flexible(
                                child: CommonText(
                                  text: "MRP ${product['mrp'] ?? ""}",
                                  fontSize: (isMobile ?? false) ? AppDimensions.fontSmall - 4.sp : AppDimensions.fontSmall,
                                  fontWeight: AppFontWeights.medium,
                                  color: AppColors.buttonColor,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if ((product['offer']?.isNotEmpty ?? false) && product['offer'] != "0% OFF")
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: (isMobile ?? false) ? 4.w : 6.w, vertical: (isMobile ?? false) ? 2.h : 4.h),
                            decoration: BoxDecoration(
                              color: AppColors.blue,
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            child: CommonText(
                              text: "${product['offer']}",
                              fontSize: (isMobile ?? false) ? AppDimensions.fontSmall - 2.sp : AppDimensions.fontSmall - 2,
                              fontWeight: AppFontWeights.extraBold,
                              color: AppColors.backGroundColor,
                            ),
                          ),
                        // if (product['discount'] != null && product['discount']!.isNotEmpty && product['discount'] != "00" && product['discount'] != "0")
                        //   Container(
                        //     padding: EdgeInsets.symmetric(horizontal: (isMobile ?? false) ? 4.w : 6.w, vertical: (isMobile ?? false) ? 2.h : 4.h),
                        //     decoration: BoxDecoration(
                        //       color: AppColors.blue,
                        //       borderRadius: BorderRadius.circular(4.r),
                        //     ),
                        //     child: CommonText(
                        //       text: "${product['discount']}% OFF",
                        //       fontSize: (isMobile ?? false) ? AppDimensions.fontSmall - 2.sp : AppDimensions.fontSmall - 2,
                        //       fontWeight: AppFontWeights.extraBold,
                        //       color: AppColors.backGroundColor,
                        //     ),
                        //   ),
                      ],
                    ),
                    SizedBox(height: (isMobile ?? false) ? 0.w : 4.h),
                    if (isRatingShow)
                      Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 3.h),
                            child: CustomRatingBar(
                              currentRating: double.tryParse(product['rating'] ?? "0") ?? 4,
                              onRatingChanged: (rating) {},
                              allowHalfRating: true,
                              size: 15.sp,
                              activeColor: AppColors.darkOrange,
                              isReadOnly: true,
                            ),
                          ),
                          Spacing.width(2),
                          CommonText(
                            text: product['rating'] ?? "0",
                            fontSize: (isMobile ?? false) ? AppDimensions.fontSmall - 0.sp : AppDimensions.fontMedium,
                            fontWeight: AppFontWeights.semiBold,
                            color: AppColors.buttonColor,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    Spacing.height((isMobile ?? false) ? 0.w : 4.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _addToBagButton() {
    final isLoading = isAddToBagLoading == true && cartController?.loadingProductId.value == product['id'];
    return Container(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      decoration: BoxDecoration(
        color: AppColors.blue,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Center(
        child: isLoading
            ? CommonLoader(color: AppColors.backGroundColor, size: 14.sp, strokeWidth: 2.w)
            : CommonText(
                text: AppTexts.addToBag,
                fontSize: isMobile! ? 10.sp : AppDimensions.fontNenoSmall - 1.sp,
                fontWeight: AppFontWeights.bold,
                color: AppColors.backGroundColor,
              ),
      ),
    );
  }

  Widget _lowCarbonBadge() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: isMobile! ? 2.h : 4.h),
      decoration: BoxDecoration(
        color: AppColors.darkGreen,
        borderRadius: BorderRadius.circular(20.r),
        gradient: LinearGradient(colors: [Color(0xFF009F51), Color(0xFF006031)]),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          getSvgImage(ImagePath.carbon, color: AppColors.backGroundColor, height: isMobile! ? 14.h : 16.h, width: isMobile! ? 14.w : 16.w),
          Spacing.width(2),
          CommonText(
            text: AppTexts.lowCarbonProduct,
            fontSize: isMobile! ? 5.sp : AppDimensions.fontSmall - 4.sp,
            fontWeight: AppFontWeights.semiBold,
            color: AppColors.backGroundColor,
          ),
        ],
      ),
    );
  }

  Widget _offerTag() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(bottomRight: Radius.circular(12.r), topLeft: Radius.circular(12.r)),
        gradient: LinearGradient(colors: [Color(0xFF009F51), Color(0xFF006031)]),
      ),
      child: CommonText(
        text: product['offer'] ?? "",
        fontSize: isMobile! ? 8.sp : AppDimensions.fontSmall - 4.sp,
        fontWeight: AppFontWeights.extraBold,
        color: AppColors.backGroundColor,
      ),
    );
  }
}

class ArrowButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  const ArrowButton({super.key, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: EdgeInsets.all(AppDimensions.paddingSmall - 2),
        decoration: BoxDecoration(
          border: Border.all(color: color),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(icon, size: 22.r, color: color),
      ),
    );
  }
}

class DurationWidget extends StatefulWidget {
  const DurationWidget({super.key});

  @override
  State<DurationWidget> createState() => _DurationWidgetState();
}

class _DurationWidgetState extends State<DurationWidget> {
  Duration duration = Duration.zero;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        duration += const Duration(seconds: 1);
      });
    });
  }

  String twoDigits(int n) => n.toString().padLeft(2, "0");

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));

    return Container(
      decoration: BoxDecoration(
        color: AppColors.buttonColor,
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.0.r, vertical: 8.r),
        child: Row(
          children: [
            Icon(Icons.watch_later_outlined, color: AppColors.darkOrange, size: 18.sp),
            Spacing.width(4),
            CommonText(
              text: "$hours:$minutes:$seconds",
              fontSize: AppDimensions.fontSmall - 2.sp,
              fontWeight: AppFontWeights.bold,
              color: AppColors.darkOrange,
            ),
          ],
        ),
      ),
    );
  }
}
