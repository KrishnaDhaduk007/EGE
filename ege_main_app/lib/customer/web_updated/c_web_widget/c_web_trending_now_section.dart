import 'dart:async';

import 'package:ege_main_app/customer/web_updated/c_web_widget/c_custom_product_card.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_common_explore_more_card.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/web_updated/screens/screens/product/c_web_product_screen.dart';
import 'package:ege_main_app/customer/widgets/custom_rating_bar.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:flutter/material.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';

import '../../controller/products_detail/products_detail_controller.dart';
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
  final bool? isShowFavorite;
  final bool? isNotifyMeLoading;
  final Function(Map<String, String> product)? onFavorite;
  final Function(Map<String, String> product)? onAddToBag;
  final Function()? onSeeAll;
  final bool showAll;
  final CartController? cartController;
  final WishListController? wishlistController;
  final ProductsDetailController? productsDetailController;
  final String? searchQuery;
  final double? fontSize;
  final bool isVerticalList;
  final bool? isShowLast;
  final bool? isWishListTrue;
  final int? crossAxisCount;

  TrendingNowSection({super.key, this.titleText, this.isGridView = true, this.isCarbonView, this.isHeader = true, this.isDurationWidget = false, this.isGradient = false, this.lastRow, this.productsOverride, this.onFavorite, this.onAddToBag, this.onSeeAll, this.showAll = false, this.cartController, this.wishlistController, this.isAddToBagLoading, this.searchQuery, this.isShowAddToBag, this.fontSize, this.isVerticalList = false, this.isShowLast, this.crossAxisCount, this.isWishListTrue, this.isShowFavorite, this.isNotifyMeLoading, this.productsDetailController});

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

        if (filteredProducts.isEmpty && filteredProducts.length > 0&& searchQuery != null && searchQuery!.isNotEmpty) {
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
                  // final totalCount = isMobile ? (showAll ? products.length : (products.length >= maxItems ? maxItems : products.length)) : (showPromoAtEnd ? products.length + 1 : products.length);
                  final itemHeight = isMobile ? 200.0.h : (isDesktop ? 230.0 : 300.0);
                  final totalCount = isMobile
                      ? (showAll
                      ? products.length
                      : (products.length >= maxItems ? maxItems : products.length))
                      : products.length + ((isShowLast ?? false) ? 1 : 0);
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
                        crossAxisCount: isMobile ? 3 : (isDesktop ? crossAxisCount ??7 : 6),
                        mainAxisExtent: itemHeight,
                        mainAxisSpacing: isMobile ? 8.h : 12.h,
                        crossAxisSpacing: isMobile ? 8.w : 12.w,
                      ),
                      itemBuilder: (context, index) {
                        if ((isShowLast ?? false) && !isMobile && showPromoAtEnd && index == products.length) {
                          return SizedBox(
                            height: 230,
                            child: filteredProducts.length >0 ?ExploreMoreCardView(
                              productsList: products,
                              lastRow: lastRow,
                            ):SizedBox.shrink(),
                          );
                        }
                        return CustomProductCard(
                          isWishListTrue: isWishListTrue ??false,
                          onTap: () {
                            if(kIsWeb){
                              Get.to(() => CWebProductScreen(
                                productId: products[index]['id'].toString(),
                              ));
                            }else{
                              Get.to(() => ProductDetailScreen(
                                productId: products[index]['id'].toString(),
                              ));
                            }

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
                          isNotifyMeLoading: isNotifyMeLoading,
                          wishlistController: wishlistController,
                          productsDetailController: productsDetailController,
                          isShowFavorite: isShowFavorite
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
                            child: CustomVerticalProductCard(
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
                              isNotifyMeLoading: isNotifyMeLoading,
                              isShowFavorite: isShowFavorite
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
                            child: CustomProductCard(
                              isWishListTrue: isWishListTrue ??false,
                              onTap: () {},
                              product: products[index],
                              isShowCarbonProduct: isCarbonView,
                              isMobile: isMobile,
                              isRatingShow: false,
                              onFavorite: () => onFavorite?.call(products[index]),
                              onAddToBag: () => onAddToBag?.call(products[index]),
                              cartController: cartController,
                              isNotifyMeLoading: isNotifyMeLoading,
                              wishlistController: wishlistController,
                              productsDetailController: productsDetailController,
                              isShowFavorite: isShowFavorite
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
