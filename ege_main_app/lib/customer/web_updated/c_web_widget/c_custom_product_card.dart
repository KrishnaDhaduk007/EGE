import 'package:flutter/material.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/widgets/custom_rating_bar.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';

import '../../controller/products_detail/products_detail_controller.dart';
import '../../controller/profile/profile_controller.dart';
import '../../widgets/spacing_widget.dart';


class CustomProductCard extends StatelessWidget {
  final Map<String, String> product;
  final bool? isShowCarbonProduct;
  final bool? isShowAddToBag;
  final bool? isMobile;
  final bool? isFavorite;
  final bool? isShowFavorite;
  final bool isRatingShow;
  final bool isWishListTrue;
  final RxBool? isShowSelection;
  final void Function()? onAddToBag;
  final bool? isAddToBagLoading;
  final bool? isNotifyMeLoading;
  final CartController? cartController;
  final WishListController? wishlistController;
  final ProductsDetailController? productsDetailController;
  final void Function()? onFavorite;
  final void Function()? onTap;
  final void Function(Map<String, String>)? onSelectionTap;
  final void Function()? onLongTap;
  final bool Function(Map<String, String>)? isSelected;

  const CustomProductCard({
    super.key,
    required this.product,
    this.isShowCarbonProduct = false,
    this.isMobile,
    this.isFavorite,
    this.isRatingShow = true,
    this.onAddToBag,
    this.isAddToBagLoading,
    this.cartController,
    this.wishlistController,
    this.onFavorite,
    this.onTap,
    this.isShowAddToBag = true,
    this.onLongTap,
    this.isShowSelection,
    this.onSelectionTap,
    this.isSelected, required this.isWishListTrue, this.isShowFavorite, this.isNotifyMeLoading, this.productsDetailController,
  });

  @override
  Widget build(BuildContext context) {
    print("product['image']--> ${product['image']}");
    final controller = Get.find<CWebHomeController>();
    final w = MediaQuery.of(context).size.width;
    final mobile = isMobile ?? (w < 600);

    final imageHeight = mobile ? w * 0.28 : (w >= 1024 ? 170.0 : 140.0);
    final nameFontSize = mobile ? 10.0 : 12.0;
    final weightFontSize = mobile ? 9.0 : 11.0;
    final priceFontSize = mobile ? 9.0 : 11.0;
    final iconSize = mobile ? 15.0 : 20.0;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        if (isShowSelection != null && isShowSelection!.value) {
          onSelectionTap?.call(product);
        } else {
          onTap?.call();
        }
      },
      onLongPress: () => onLongTap?.call(),
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      (product['image']?.isNotEmpty == true)
                          ? product['image']!
                          : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                      height: imageHeight,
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
                  if ((product['offer']?.isNotEmpty ?? false) && product['offer'] != "0% OFF")
                    Positioned(top: 0, left: 0, child: _offerTag()),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: isShowSelection != null
                        ? Obx(() => isShowSelection!.value
                        ? InkWell(
                      onTap: () => onSelectionTap?.call(product),
                      child: getSvgImage(
                        isSelected != null && isSelected!(product)
                            ? ImagePath.checkboxFillSvg
                            : ImagePath.checkboxBlankSvg,
                      ),
                    )
                        : _favoriteIcon(controller, mobile, iconSize))
                        : _favoriteIcon(controller, mobile, iconSize),
                  ),
            /*      if (isShowCarbonProduct == true && !mobile)
                    Positioned(
                      bottom: 40,
                      left: 12,
                      right: 12,
                      child: _lowCarbonBadge(),
                    ),*/
                  if ((isShowAddToBag ?? false) && !mobile)
                    Positioned(
                      bottom: 12.h,
                      left: 12.w,
                      right: 12.w,
                      child: InkWell(
                        onTap: (product['notify'] == 'true')
                            ? (isNotifyMeLoading == true && productsDetailController?.notifyLoadingProductId.value == product['id'])
                            ? null : () {
                          print("Notify me: ${product['name']}");
                          if (onAddToBag != null) {
                            onAddToBag!();
                          }
                        } : (isAddToBagLoading == true && cartController?.loadingProductId.value == product['id'])
                            ? null : () {
                          print("Adding to bag: ${product['name']}");
                          if (onAddToBag != null) {
                            onAddToBag!();
                          }
                        },
                        // onTap: isAddToBagLoading == true
                        //     ? null
                        //     : () {
                        //   print("Product: ${product['name']}");
                        //   if (onAddToBag != null) {
                        //     onAddToBag!();
                        //   }
                        // },
                        child: _addToBagButton(isWishListTrue),
                      ),
                    ),
                ],
              ),
              Padding(
                padding: EdgeInsets.all(mobile ? 4 : 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: CommonText(
                            text: product['name'] ?? "",
                            fontSize: nameFontSize,
                            fontWeight: AppFontWeights.extraBold,
                            color: AppColors.buttonColor,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 2),
                        getSvgImage("carbon.svg", color: AppColors.darkGreen),
                        SizedBox(height: mobile ? 2 : 4),
                        CommonText(
                          text: product['weight'] ?? "",
                          fontSize: weightFontSize,
                          fontWeight: AppFontWeights.extraBold,
                          color: AppColors.buttonColor,
                        ),
                      ],
                    ),
                    // SizedBox(height: mobile ? 2 : 4),
                    // CommonText(
                    //   text: product['weight'] ?? "",
                    //   fontSize: weightFontSize,
                    //   fontWeight: AppFontWeights.extraBold,
                    //   color: AppColors.buttonColor,
                    // ),
                    // if (isRatingShow)
                    //   Row(
                    //     children: [
                    //       CustomRatingBar(
                    //         currentRating: double.tryParse(product['rating'] ?? "0") ?? 4,
                    //         onRatingChanged: (rating) {},
                    //         allowHalfRating: true,
                    //         size: mobile ? 8 : 10,
                    //         activeColor: AppColors.darkOrange,
                    //         isReadOnly: true,
                    //       ),
                    //       const SizedBox(width: 2),
                    //       CommonText(
                    //         text: product['rating'] ?? "0",
                    //         fontSize: mobile ? 8 : 10,
                    //         fontWeight: AppFontWeights.semiBold,
                    //         color: AppColors.buttonColor,
                    //         overflow: TextOverflow.ellipsis,
                    //       ),
                    //     ],
                    //   ),
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Flexible(
                                child: CommonText(
                                  text: product['price'] ?? "",
                                  fontSize: priceFontSize,
                                  fontWeight: AppFontWeights.bold,
                                  color: AppColors.buttonColor,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 2),
                              Flexible(
                                child: CommonText(
                                  text: "MRP ${product['mrp'] ?? ""}",
                                  fontSize: mobile ? 7 : 9,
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
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.blue,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: CommonText(
                              text: product['offer'] ?? "",
                              // text: product['discount'] ?? "",
                              maxLines: 1,
                              fontSize: (isMobile ?? false) ? AppDimensions.fontSmall - 6.sp : AppDimensions.fontSmall - 2.sp,
                              fontWeight: AppFontWeights.extraBold,
                              color: AppColors.backGroundColor,
                            ),
                          ),
                        SizedBox(height: 3,)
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

  Widget _favoriteIcon(CWebHomeController controller, bool mobile, double iconSize) {
    return InkWell(
      onTap: wishlistController?.loadingProductId.value == product['id']
          ? null
          : () => onFavorite?.call(),
      child: Icon(
        (product['isLiked'] == 'true') ||
            (isFavorite != null ? isFavorite! : controller.isFavorite(product['name'] ?? ""))
            ? Icons.favorite
            : Icons.favorite_border,
        color: (product['isLiked'] == 'true') ||
            (isFavorite != null ? isFavorite! : controller.isFavorite(product['name'] ?? ""))
            ? AppColors.pinkMagenta
            : AppColors.darkGray,
        size: iconSize,
      ),
    );
  }

  Widget _addToBagButton(isWishListTrue) {
    final isLoading = (product['notify'] == 'true')
        ? (isNotifyMeLoading == true && productsDetailController?.notifyLoadingProductId.value == product['id'])
        : (isAddToBagLoading == true && cartController?.loadingProductId.value == product['id']);

    return Container(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      decoration: BoxDecoration(
        color: product['notify'] == 'true' ? AppColors.pinkMagenta : AppColors.blue,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Center(
        child: isLoading
            ? CommonLoader(color: AppColors.backGroundColor, size: 14.sp, strokeWidth: 2.w)
            : CommonText(
          text: product['notify'] == 'true' ? AppTexts.notifyMe : !isWishListTrue  ?AppTexts.addToBag :AppTexts.removeFromWishlists,
          fontSize: isWishListTrue  ? 8:isMobile! ? 10.sp : AppDimensions.fontNenoSmall - 1.sp,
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

class CustomVerticalProductCard extends StatelessWidget {
  final Map<String, String> product;
  final bool? isShowCarbonProduct;
  final bool? isShowAddToBag;
  final bool? isMobile;
  final bool? isFavorite;
  final bool? isShowFavorite;
  final bool isRatingShow;
  final void Function()? onAddToBag;
  final bool? isAddToBagLoading;
  final bool? isNotifyMeLoading;
  final CartController? cartController;
  final WishListController? wishlistController;
  final void Function()? onFavorite;
  final void Function()? onTap;

  const CustomVerticalProductCard({
    super.key,
    required this.product,
    this.isShowCarbonProduct = false,
    this.isMobile,
    this.isFavorite,
    this.isRatingShow = true,
    this.onAddToBag,
    this.isAddToBagLoading,
    this.cartController,
    this.wishlistController,
    this.onFavorite,
    this.onTap,
    this.isShowAddToBag = true, this.isShowFavorite, this.isNotifyMeLoading,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CWebHomeController>();
    final w = MediaQuery.of(context).size.width;
    final mobile = isMobile ?? (w < 600);
    final imageHeight = mobile ? w * 0.35 : (w >= 1024 ? 160.0 : 130.0);
    final nameFontSize = mobile ? 11.0 : 13.0;
    final priceFontSize = mobile ? 10.0 : 12.0;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      (product['image']?.isNotEmpty == true)
                          ? product['image']!
                          : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                      height: imageHeight,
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
                  if ((product['offer']?.isNotEmpty ?? false) && product['offer'] != "0% OFF")
                    Positioned(top: 0, left: 0, child: _offerTag(mobile)),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: InkWell(
                      onTap: wishlistController?.loadingProductId.value == product['id']
                          ? null
                          : () => onFavorite?.call(),
                      child: Icon(
                        (product['isLiked'] == 'true') ||
                            (isFavorite != null
                                ? isFavorite!
                                : controller.isFavorite(product['name'] ?? ""))
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: (product['isLiked'] == 'true') ||
                            (isFavorite != null
                                ? isFavorite!
                                : controller.isFavorite(product['name'] ?? ""))
                            ? AppColors.pinkMagenta
                            : AppColors.darkGray,
                        size: mobile ? 16 : 20,
                      ),
                    ),
                  ),
                  if (isShowCarbonProduct == true && !mobile)
                    Positioned(
                      bottom: 40,
                      left: 12,
                      right: 12,
                      child: _lowCarbonBadge(mobile),
                    ),
                  if ((isShowAddToBag ?? false) && !mobile)
                    Positioned(
                      bottom: 10,
                      left: 10,
                      right: 10,
                      child: InkWell(
                        onTap: isAddToBagLoading == true ? null : () => onAddToBag?.call(),
                        child: _addToBagButton(mobile),
                      ),
                    ),
                ],
              ),
              Padding(
                padding: EdgeInsets.all(mobile ? 4 : 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: CommonText(
                            text: product['name'] ?? "",
                            fontSize: nameFontSize,
                            fontWeight: AppFontWeights.extraBold,
                            color: AppColors.buttonColor,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 4),
                        getSvgImage(ImagePath.carbon, color: AppColors.darkGreen, height: 12, width: 12),
                      ],
                    ),
                    SizedBox(height: mobile ? 2 : 4),
                    Row(
                      children: [
                        CommonText(
                          text: "${product['weight']} / ",
                          fontSize: mobile ? 10 : 12,
                          fontWeight: AppFontWeights.extraBold,
                          color: AppColors.buttonColor,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Row(
                            children: [
                              CommonText(
                                text: product['price'] ?? "",
                                fontSize: priceFontSize,
                                fontWeight: AppFontWeights.bold,
                                color: AppColors.buttonColor,
                              ),
                              const SizedBox(width: 2),
                              Flexible(
                                child: CommonText(
                                  text: "MRP ${product['mrp'] ?? ""}",
                                  fontSize: mobile ? 9 : 11,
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
                            padding: EdgeInsets.symmetric(
                              horizontal: mobile ? 3 : 5,
                              vertical: mobile ? 1 : 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.blue,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: CommonText(
                              text: "${product['offer']}",
                              fontSize: mobile ? 8 : 10,
                              fontWeight: AppFontWeights.extraBold,
                              color: AppColors.backGroundColor,
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: mobile ? 2 : 4),
                    if (isRatingShow)
                      Row(
                        children: [
                          CustomRatingBar(
                            currentRating: double.tryParse(product['rating'] ?? "0") ?? 4,
                            onRatingChanged: (rating) {},
                            allowHalfRating: true,
                            size: mobile ? 12 : 15,
                            activeColor: AppColors.darkOrange,
                            isReadOnly: true,
                          ),
                          const SizedBox(width: 2),
                          CommonText(
                            text: product['rating'] ?? "0",
                            fontSize: mobile ? 10 : 12,
                            fontWeight: AppFontWeights.semiBold,
                            color: AppColors.buttonColor,
                            overflow: TextOverflow.ellipsis,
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

  Widget _addToBagButton(bool mobile) {
    final isLoading =
        isAddToBagLoading == true && cartController?.loadingProductId.value == product['id'];
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.blue,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: isLoading
            ? CommonLoader(color: AppColors.backGroundColor, size: 12, strokeWidth: 1.5)
            : CommonText(
          text: AppTexts.addToBag,
          fontSize: mobile ? 9 : 10,
          fontWeight: AppFontWeights.bold,
          color: AppColors.backGroundColor,
        ),
      ),
    );
  }

  Widget _lowCarbonBadge(bool mobile) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2, vertical: mobile ? 2 : 4),
      decoration: BoxDecoration(
        color: AppColors.darkGreen,
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(colors: [Color(0xFF009F51), Color(0xFF006031)]),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          getSvgImage(ImagePath.carbon,
              color: AppColors.backGroundColor, height: mobile ? 12 : 14, width: mobile ? 12 : 14),
          const SizedBox(width: 2),
          CommonText(
            text: AppTexts.lowCarbonProduct,
            fontSize: mobile ? 7 : 9,
            fontWeight: AppFontWeights.semiBold,
            color: AppColors.backGroundColor,
          ),
        ],
      ),
    );
  }

  Widget _offerTag(bool mobile) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          bottomRight: Radius.circular(12),
          topLeft: Radius.circular(12),
        ),
        gradient: const LinearGradient(colors: [Color(0xFF009F51), Color(0xFF006031)]),
      ),
      child: CommonText(
        text: product['offer'] ?? "",
        fontSize: mobile ? 7 : 9,
        fontWeight: AppFontWeights.extraBold,
        color: AppColors.backGroundColor,
      ),
    );
  }
}