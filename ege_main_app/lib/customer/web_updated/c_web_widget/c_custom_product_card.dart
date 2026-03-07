import 'package:ege_main_app/customer/controller/products_detail/products_detail_controller.dart';
import 'package:flutter/material.dart';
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
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';

class CustomProductCard extends StatelessWidget {
  final Map<String, String> product;
  final bool? isShowCarbonProduct;
  final bool? isShowAddToBag;
  final bool? isMobile;
  final bool? isFavorite;
  final bool? isShowFavorite;
  final bool isRatingShow;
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

  const CustomProductCard({super.key, required this.product, this.isShowCarbonProduct = false, this.isMobile, this.isFavorite, this.isRatingShow = true, this.onAddToBag, this.isAddToBagLoading, this.isNotifyMeLoading, this.cartController, this.wishlistController, this.onFavorite, this.onTap, this.isShowAddToBag = true, this.onLongTap,  this.isShowSelection, this.onSelectionTap, this.isSelected, this.productsDetailController, this.isShowFavorite});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CWebHomeController>();
    final imageHeight = isMobile! ? Get.width * 0.3 : Get.height * 0.18;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: (){
        if( isShowSelection != null  &&  isShowSelection!.value){
          if (onSelectionTap != null) {
            onSelectionTap!(product);
          }
        }else{
          if(onTap !=null ){
            onTap!();
          }
        }

      },
      onLongPress: (){
        if(onLongTap !=null){
          onLongTap!();
        }
      },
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
                  (isShowFavorite ?? true) ? Positioned(
                    top: 8.h,
                    right: 8.w,
                    child:  isShowSelection != null ? Obx(() => isShowSelection!.value
                        ? InkWell(
                      onTap: () {
                        if (onSelectionTap != null) {
                          onSelectionTap!(product);
                        }
                      },
                      child: getSvgImage(
                        isSelected != null && isSelected!(product)
                            ? ImagePath.checkboxFillSvg
                            : ImagePath.checkboxBlankSvg,
                      ),
                    )
                        : InkWell(
                      onTap: wishlistController?.loadingProductId.value == product['id']
                          ? null
                          : () {
                        if (onFavorite != null) {
                          onFavorite!();
                        }
                      },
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
                        size: isMobile! ? 16.sp : 20.sp,
                      ),
                    )):InkWell(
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
                  ) : SizedBox(),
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
          text: product['notify'] == 'true' ? AppTexts.notifyMe : AppTexts.addToBag,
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

  const CustomVerticalProductCard({super.key, required this.product, this.isShowCarbonProduct = false, this.isMobile, this.isFavorite, this.isRatingShow = true, this.onAddToBag, this.isAddToBagLoading, this.cartController, this.wishlistController, this.onFavorite, this.onTap, this.isShowAddToBag = true, this.isNotifyMeLoading, this.isShowFavorite});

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
                  (isShowFavorite ?? true) ? Positioned(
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
                  ) : SizedBox(),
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