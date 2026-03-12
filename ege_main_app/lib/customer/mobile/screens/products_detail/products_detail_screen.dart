import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/home/home_controller.dart';
import 'package:ege_main_app/customer/controller/products_detail/products_detail_controller.dart';
import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/cart%20_checklist/customer_mobile_cart_checklist_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/products_detail/product_review_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_rating_bar.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProductDetailScreen extends StatefulWidget {
  final String productId;
  const ProductDetailScreen({super.key, required this.productId});

  @override
  ProductDetailScreenState createState() => ProductDetailScreenState();
}

class ProductDetailScreenState extends State<ProductDetailScreen> {
  final ProductsDetailController productsDetailController = Get.put(ProductsDetailController());
  final WishListController wishListController = Get.put(WishListController());
  final HomeController homeController = Get.put(HomeController());
  final ProfileController profileController = Get.put(ProfileController());
  final CartController cartController = Get.put(CartController());

  @override
  void initState() {
    productsDetailController.getProductById(widget.productId);
    cartController.getCartData();
    super.initState();
  }

  @override
  void dispose() {
    productsDetailController.pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: Obx(() {
        if (productsDetailController.isProductDetailsLoading.value) {
          return Center(child: CommonLoader());
        }

        if (productsDetailController.getIdByProductData.value == null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 64.sp, color: Colors.grey),
                Spacing.height(16),
                Text(AppTexts.productNotFound, style: TextStyle(fontSize: AppDimensions.fontXMedium + 2.sp, color: Colors.grey)),
              ],
            ),
          );
        }

        return Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: 360.h,
                    child: Stack(
                      children: [
                        PageView.builder(
                          controller: productsDetailController.pageController,
                          itemCount: productsDetailController.getIdByProductData.value?.images?.length,
                          onPageChanged: (index) {
                            productsDetailController.currentPage.value = index;
                          },
                          itemBuilder: (context, index) {
                            return Container(
                              width: double.infinity,
                              decoration: BoxDecoration(color: AppColors.lightPick),
                              child: Image.network(
                                productsDetailController.getIdByProductData.value?.images?[index] ?? '',
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(color: AppColors.blueGrey, child: const Icon(Icons.error));
                                },
                              ),
                            );
                          },
                        ),
                        Positioned(
                          top: 40.h,
                          left: 15.w,
                          right: 15.w,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                onTap: () {
                                  Get.back();
                                },
                                child: Icon(Icons.arrow_back, color: AppColors.backGroundColor),
                              ),
                              // Spacer(),
                              // getSvgImage(ImagePath.shareImageSvg, color: AppColors.backGroundColor),
                              // Spacing.width(16),
                              InkWell(
                                onTap: () {
                                  Get.to(() => CartChecklistScreen());
                                },
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    getSvgImage(ImagePath.bag, color: AppColors.backGroundColor),
                                    Positioned(
                                      top: -6.h,
                                      right: -4.h,
                                      child: Obx(() {
                                        final count = cartController.getCartList.length;
                                        if (count == 0) return SizedBox.shrink();
                                        return Container(
                                          padding: EdgeInsets.all(4.r),
                                          constraints: BoxConstraints(minWidth: 14.w, minHeight: 14.h),
                                          decoration: BoxDecoration(color: AppColors.alertRed, shape: BoxShape.circle, border: Border.all(color: AppColors.backGroundColor, width: 1.3.w)),
                                          alignment: Alignment.center,
                                          child: Text(
                                            '$count',
                                            style: TextStyle(
                                              color: AppColors.backGroundColor,
                                              fontSize: AppDimensions.fontSmall - 4.sp,
                                              fontWeight: AppFontWeights.bold,
                                            ),
                                          ),
                                        );
                                      }),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          bottom: 20.h,
                          left: 0.w,
                          right: 0.w,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              productsDetailController.getIdByProductData.value?.images?.length ?? 0,
                              (index) => Container(
                                width: productsDetailController.currentPage.value == index ? 30 : 8,
                                height: 4.h,
                                margin: EdgeInsets.symmetric(horizontal: 4.w),
                                decoration: BoxDecoration(
                                  color: productsDetailController.currentPage.value == index ? AppColors.backGroundColor : Colors.white.withOpacity(0.5),
                                  borderRadius: BorderRadius.circular(2.r),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Spacing.height(20),
                  Padding(
                    padding: AppDimensions.paddingHorizontalXMedium,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: CommonText(
                                text: productsDetailController.getIdByProductData.value?.name ?? '-',
                                fontSize: AppDimensions.fontXMedium + 2.sp,
                                fontWeight: AppFontWeights.extraBold,
                                color: AppColors.buttonColor,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                final product = productsDetailController.getIdByProductData.value;

                                print("productname=====+${product?.name}");
                                print("productid=====+${product?.id}");
                                if (product?.id == null) return;

                                final productId = product!.id!;

                                if (product.isLiked == true) {
                                  wishListController.removeFromWishList(productId: productId);
                                  product.isLiked = false;
                                } else {
                                  wishListController.addToWishlist(
                                    productId,
                                    onSuccess: (wishlistItemId) {
                                      product.isLiked = true;
                                      productsDetailController.getIdByProductData.refresh();
                                    },
                                  );
                                }
                              },
                              child: Obx(() {
                                final product = productsDetailController.getIdByProductData.value;
                                final isLiked = product?.isLiked ?? false;
                                final isLoading = wishListController.loadingProductId.value == product?.id;

                                return Container(
                                  padding: EdgeInsets.all(8.r),
                                  child: isLoading
                                      ? SizedBox(
                                          width: 24.r,
                                          height: 24.r,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2.w,
                                            valueColor: AlwaysStoppedAnimation<Color>(
                                              isLiked ? AppColors.pinkMagenta : AppColors.blueGrey,
                                            ),
                                          ),
                                        )
                                      : Icon(
                                          isLiked ? Icons.favorite : Icons.favorite_outline,
                                          color: isLiked ? AppColors.pinkMagenta : AppColors.blueGrey,
                                          size: 26.r,
                                        ),
                                );
                              }),
                            ),
                          ],
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                          decoration: BoxDecoration(
                            color: AppColors.pinkMagenta,
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              getSvgImage(ImagePath.carbon, height: 16.h, width: 16.w),
                              Spacing.width(4),
                              CommonText(
                                text: productsDetailController.getIdByProductData.value?.carbonFootprint?.tag ?? AppTexts.lowCarbon,
                                fontSize: AppDimensions.fontSmall - 2.sp,
                                fontWeight: AppFontWeights.bold,
                                color: AppColors.backGroundColor,
                              ),
                            ],
                          ),
                        ),
                        Spacing.height(16),
                        Row(
                          children: [
                            getSvgImage(ImagePath.carbon, color: AppColors.pinkMagenta, height: 20.h, width: 20.w),
                            Spacing.width(4),
                            CommonText(
                              text: '${AppTexts.carbonFootprintRating}: ${productsDetailController.getIdByProductData.value?.carbonFootprint?.rating}% ${AppTexts.cO2Saved}',
                              fontWeight: AppFontWeights.semiBold,
                              fontSize: AppDimensions.fontSmall + 1.sp,
                              color: AppColors.buttonColor,
                            ),
                          ],
                        ),
                        Spacing.height(14),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "${AppTexts.sourceLocation}: ",
                                style: TextStyle(
                                  fontSize: AppDimensions.fontMedium,
                                  fontWeight: AppFontWeights.medium,
                                  color: AppColors.buttonColor,
                                ),
                              ),
                              TextSpan(
                                text: productsDetailController.getIdByProductData.value?.sourceLocation ?? "-",
                                style: TextStyle(
                                  fontSize: AppDimensions.fontMedium,
                                  fontWeight: AppFontWeights.extraBold,
                                  color: AppColors.buttonColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Spacing.height(8),
                        InkWell(
                          onTap: () {
                            Get.to(ProductReviewScreen(reviewType: AppTexts.productReview,productId: widget.productId,averageRating: productsDetailController.getIdByProductData.value?.averageRating,));
                          },
                          child: Row(
                            children: [
                              CommonText(
                                text: '${AppTexts.productReview}: ',
                                fontSize: AppDimensions.fontSmall,
                                fontWeight: AppFontWeights.semiBold,
                                color: AppColors.buttonColor,
                              ),
                              Obx(
                                () {
                                  return Padding(
                                    padding: EdgeInsets.only(top: 3.h),
                                    child: CustomRatingBar(
                                      currentRating: productsDetailController.getIdByProductData.value?.averageRating,
                                      onRatingChanged: (rating) {
                                        // productsDetailController.rating2.value = rating;
                                      },
                                      allowHalfRating: true,
                                      isReadOnly: true,
                                      size: 18.r,
                                      activeColor: Colors.orange,
                                    ),
                                  );
                                },
                              ),
                              Spacing.width(4),
                              Padding(
                                padding: EdgeInsets.only(top: 2.h),
                                child: CommonText(
                                  text: "${productsDetailController.getIdByProductData.value?.averageRating}",
                                  fontSize: AppDimensions.fontSmall,
                                  fontWeight: AppFontWeights.medium,
                                  color: AppColors.buttonColor,
                                ),
                              ),
                              Spacing.width(4),
                              Container(
                                height: Get.height * 0.02,
                                width: Get.width * 0.004,
                                margin: EdgeInsets.symmetric(horizontal: Get.width * 0.015),
                                color: AppColors.darkGray.withOpacity(0.7),
                              ),
                              Spacing.width(4),
                              Padding(
                                padding: EdgeInsets.only(top: 2.h),
                                child: CommonText(
                                  text: '${productsDetailController.getIdByProductData.value?.soldKg} ${AppTexts.kgSold}',
                                  fontSize: AppDimensions.fontSmall,
                                  fontWeight: AppFontWeights.semiBold,
                                  color: AppColors.buttonColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Spacing.height(18),
                        Row(
                          children: [
                            Obx(() {
                              final customerType = profileController.profileData.value?.customerType ?? ApiParams.b2b;
                              final product = productsDetailController.getIdByProductData.value;
                              final price = Constant.calculatePriceByCustomerType(
                                customerType: customerType,
                                pricePerKg: product?.pricePerKg ?? 0,
                                retailMarkupPercent: product?.retailMarkupPercent ?? 0,
                              );
                              return CommonText(
                                text: "₹${price.toStringAsFixed(0)}",
                                fontSize: AppDimensions.fontSmall,
                                fontWeight: AppFontWeights.extraBold,
                                color: AppColors.buttonColor,
                              );
                            }),
                            CommonText(
                              text: " ${AppTexts.mRP} ",
                              fontSize: AppDimensions.fontSmall,
                              fontWeight: AppFontWeights.semiBold,
                              color: AppColors.blueLightGray,
                            ),
                            CommonText(
                              text: "₹${double.tryParse(productsDetailController.getIdByProductData.value?.mrp ?? '0')?.toStringAsFixed(0)}",
                              fontSize: AppDimensions.fontSmall,
                              fontWeight: AppFontWeights.semiBold,
                              color: AppColors.blueLightGray,decoration: TextDecoration.lineThrough,
                            ),
                            Spacing.width(5),
                            if (productsDetailController.getIdByProductData.value?.offer != null &&
                                productsDetailController.getIdByProductData.value!.offer != "0% OFF")
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                                decoration: BoxDecoration(
                                  color: AppColors.blue,
                                  borderRadius: BorderRadius.circular(4.r),
                                ),
                                child: CommonText(
                                  text: "${productsDetailController.getIdByProductData.value?.offer}",
                                  fontSize: AppDimensions.fontSmall - 2.sp,
                                  fontWeight: AppFontWeights.extraBold,
                                  color: AppColors.backGroundColor,
                                ),
                              ),
                            Spacer(),
                            Obx(
                              () {
                                return SizedBox(
                                  height: 36.h,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      final product = productsDetailController.getIdByProductData.value;
                                      if (product?.notify == true) {
                                        productsDetailController.customerNotifyMe();
                                      } else {
                                        if (product?.id != null) {
                                          cartController.postCartData(productId: product!.id!);
                                        }
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: (productsDetailController.getIdByProductData.value?.notify == true && productsDetailController.isNotifyLoading.value) || cartController.isAddToCartLoading.value ? AppColors.blueGrey : AppColors.pinkMagenta,
                                      padding: EdgeInsets.symmetric(horizontal: 16.h),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(18.r),
                                      ),
                                    ),
                                    child: (productsDetailController.getIdByProductData.value?.notify == true && productsDetailController.isNotifyLoading.value) || cartController.isAddToCartLoading.value
                                        ? CommonLoader(color: AppColors.backGroundColor, size: 15.sp, strokeWidth: 1.2.w)
                                        : CommonText(
                                            text: productsDetailController.getIdByProductData.value?.status == AppTexts.available ? (productsDetailController.getIdByProductData.value?.notify == true ? AppTexts.notifyMe : AppTexts.addToBag) : AppTexts.soldOut,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.backGroundColor,
                                            fontSize: AppDimensions.fontMedium,
                                          ),
                                  ),
                                );
                              },
                            )
                          ],
                        ),
                        Spacing.height(10),
                        CommonText(
                          text: "- ${productsDetailController.getIdByProductData.value?.description}",
                          color: AppColors.buttonColor,
                          fontSize: AppDimensions.fontSmall,
                          fontWeight: AppFontWeights.medium,
                        ),
                        Spacing.height(10),
                        Divider(color: AppColors.blueGrey),
                      ],
                    ),
                  ),
                  Spacing.height(100),
                ],
              ),
            ),
            // SizedBox(height: MediaQuery.of(context).size.height),
            // Positioned(
            //   bottom: 0,
            //   left: 0,
            //   right: 0,
            //   child: Container(
            //     color: AppColors.backGroundColor,
            //     padding: EdgeInsets.all(12),
            //     child: Row(
            //       children: [
            //         GestureDetector(
            //           onTap: () {
            //             setState(() {
            //               controller.isStar.value = !controller.isStar.value;
            //             });
            //           },
            //           child: Container(
            //             padding: EdgeInsets.all(12.r),
            //             decoration: BoxDecoration(
            //                 color: AppColors.backGroundColor,
            //                 border: Border.all(color: AppColors.buttonColor),
            //                 // borderRadius: BorderRadius.circular(12),
            //                 shape: BoxShape.circle),
            //             child: Icon(
            //               controller.isStar.value ? Icons.star : Icons.star_border,
            //               color: AppColors.buttonColor,
            //               size: 30,
            //             ),
            //           ),
            //         ),
            //         SizedBox(width: 16),
            //         Expanded(
            //           child: CommonButton(text: 'Add to Bag', onPressed: () {}),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
          ],
        );
      }),
    );
  }
}
