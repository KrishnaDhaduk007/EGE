import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/web/screen/subscription/customer_web_subscription_screen.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_common_header_widget.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_rating_bar.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../api_service/api_params.dart';
import '../../../../../utils/app_texts.dart';
import '../../../../../widgets/common_loader/common_loader.dart';
import '../../../../controller/cart/cart_controller.dart';
import '../../../../controller/home/home_controller.dart';
import '../../../../controller/products_detail/products_detail_controller.dart';
import '../../../../controller/review/customer_review_contoller.dart';
import '../../../../controller/wishlist/wishlist_controller.dart';
import '../../../../models/home/get_all_product_model.dart';
import '../../../../models/review/co2_review_model.dart';
import '../../../c_web_widget/c-web_produc_recommendations.dart';


class CWebProductScreen extends StatefulWidget {
  final String productId;

  const CWebProductScreen({super.key, required this.productId});

  @override
  State<CWebProductScreen> createState() => _CWebProductScreenState();
}

class _CWebProductScreenState extends State<CWebProductScreen> {
  final ProductSearchController searchController =
      Get.put(ProductSearchController());
  final ProfileController profileController = Get.put(ProfileController());
  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());
  final CartController cartController = Get.put(CartController());
  final ProductsDetailController productsDetailController = Get.put(ProductsDetailController());
  final WishListController wishlistController = Get.put(WishListController());
   final CustomerReviewController customerReviewController = Get.put(CustomerReviewController());
  final HomeController homeController = Get.put(HomeController());

  bool isRating =false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      productsDetailController.getProductById(widget.productId);
      cartController.getCartData();
      customerReviewController.getCO2ReviewsByProduct(productId: widget.productId, type: ApiParams.review);
      customerReviewController.getCO2ReviewsByProduct(productId:  widget.productId, type: ApiParams.co2Review);
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return  Obx(() {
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
            return SingleChildScrollView(
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonHeaderWidget(
                      isTopBanner: false,
                      onPressed: (){
                        Get.to(CustomerWebSubscriptionScreen());
                      },
                    ),
                    _buildDesktopLayout(productsDetailController.getIdByProductData),
                    Obx(() {
                      final products = cWebHomeController.productTypeList
                          .map((p) => {
                        'id': p.id ?? '',
                        'name': p.name ?? '',
                        'image': (p.images != null && p.images!.isNotEmpty) ? p.images!.first : '',
                        'weight': p.weight ?? '0 kg',
                        'price': (p.displayPrice != null && p.displayPrice != 0)
                            ? '₹${p.displayPrice!.toStringAsFixed(2)}'
                            : (p.pricePerKg != null && p.pricePerKg != 0)
                            ? '₹${p.pricePerKg!.toStringAsFixed(2)}'
                            : '₹0.00',
                        'mrp': p.mrp ?? '00',
                        'discount': p.offer ?? '00',
                        'offer': p.offer ?? '00',
                        'rating': p.averageRating?.toString() ?? '0.0',
                        'isLiked': p.isLiked?.toString() ?? 'false',
                      })
                          .toList();

                      return Padding(
                        padding: EdgeInsets.symmetric(        horizontal: 70.w,),
                        child: ProductRecommendationsView(
                          cartController: cartController,
                          wishlistController: wishlistController,
                          cWebHomeController: cWebHomeController,
                          productsOverride: products,
                          showHeader: false,
                          showLastWidget: false,
                          searchQuery: homeController.searchQuery.value,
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
                        ),
                      );
                    }),
                    Spacing.height(80),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 150),
                      child: CommonWebFooter(
                        padding: EdgeInsets.zero,
                        onSubmit: () {
                          Get.to(CustomerWebSubscriptionScreen());
                        },
                      ),
                    ),
                    Spacing.height(20),
                  ],
                ),
              ),
            );
          },);
        },
      ),
    );
  }

  Widget _buildDesktopLayout(Rxn<GetAllProductModel> getIdByProductData) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 100.w,
      ),
      child: Column(
        children: [
          Spacing.height(34),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: _buildProductImagesReviewSection(productsDetailController.getIdByProductData),
              ),
              Spacing.width(50),
              Expanded(
                flex: 1,
                child: _buildProductInfo(productsDetailController.getIdByProductData),
              ),
            ],
          ),
          Spacing.height(60),
          _buildCustomerReviews(productsDetailController.getIdByProductData),
        ],
      ),
    );
  }

  Widget _buildProductImagesReviewSection(Rxn<GetAllProductModel> getIdByProductData) {
    return Column(
      children: [
        Container(
          height: 600.h,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18.r),
            child: Image.network(
              getIdByProductData.value!.images!.first,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Center(
                  child: Icon(
                    Icons.image,
                    size: 100,
                  ),
                );
              },
            ),
          ),
        ),
        Spacing.height(12),
        Row(
          children: List.generate(3, (index) {
            if (getIdByProductData.value?.images == null ||
                index >= getIdByProductData.value!.images!.length) {
              return  Expanded(child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: Container(
                  height: 143.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18.r),
                    border: Border.all(
                      color: profileController.selectedImageIndex == index
                          ? AppColors.pinkMagenta
                          : Colors.transparent,
                      width: 1.w,
                    ),
                    image: DecorationImage(
                      image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnZBhMH7F0jDDfVW7pa9aa0O7i8dKhd3ZHyQ&s"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              )); // Empty placeholder
            }

            final imageData = getIdByProductData.value!.images![index];
            return Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      profileController.selectedImageIndex = index;
                    });
                  },
                  child: Container(
                    height: 143.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18.r),
                      border: Border.all(
                        color: profileController.selectedImageIndex == index
                            ? AppColors.pinkMagenta
                            : Colors.transparent,
                        width: 1.w,
                      ),
                      image: DecorationImage(
                        image: NetworkImage(imageData),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildProductInfo(Rxn<GetAllProductModel> getIdByProductData) {
    final WishListController wishListController = Get.put(WishListController());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CommonText(
              text: "Home/${getIdByProductData.value!.category!.name}/",
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
            ),
            CommonText(
              text: "${getIdByProductData.value!.name}",
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.medium,
              color: AppColors.buttonColor.withOpacity(0.5),
            ),
          ],
        ),
        Spacing.height(11),
        Row(
          children: [
            CommonText(
              text: "${getIdByProductData.value!.name}",
              fontSize: AppDimensions.fontXLarge32,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
            ),
            Spacing.width(12),
            Container(
              height: 44.h,
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingSmall,
              ),
              decoration: BoxDecoration(
                // color: AppColors.pinkMagenta,
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF0DAC5F),
                    Color(0xFF006031),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  getSvgImage("carbon.svg"),
                  Spacing.width(4),
                  CommonText(
                    text: "${getIdByProductData.value!.carbonFootprint?.tag}",
                    fontSize: AppDimensions.fontSmall - 2,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.backGroundColor,
                  ),

                ],
              ),
            ),
            Spacer(),
            Obx(() => GestureDetector(
                  onTap: () {
                    if (  getIdByProductData.value!.isLiked??false) {
                      final wishlistItem = wishListController.wishlistItems.where((wishlistItem) => wishlistItem.product?.id == getIdByProductData.value!.id).firstOrNull;
                        wishListController.removeFromWishList(productId: getIdByProductData.value!.id);
                      productsDetailController.getProductById(widget.productId);
                    } else {
                      wishListController.addToWishlist(getIdByProductData.value!.id.toString(), onSuccess: (wishlistItemId) {
                        productsDetailController.getProductById(widget.productId);
                      });
                    }
                  },
                  child: Container(
                    padding: AppDimensions.paddingAllSmall,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.lightGray),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      getIdByProductData.value!.isLiked ??false
                          ? Icons.favorite
                          : Icons.favorite_outline,
                      color:  getIdByProductData.value!.isLiked ??false
                          ? AppColors.pinkMagenta
                          : Colors.grey[600],
                    ),
                  ),
                )),
          ],
        ),
        Spacing.height(15),
        Row(
          children: [
            getSvgImage(
              "low_carbon_green.svg",
              height: 34.h,
              width: 34.w,
              color: AppColors.greenColor,
            ),
            Spacing.width(4),
            CommonText(
              text: "Carbon footprint rating: ${getIdByProductData.value?.carbonFootprint?.rating}/5 leaves",
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.medium,
              color: AppColors.buttonColor,
            ),
          ],
        ),
        Spacing.height(11),
        Row(
          children: [
            CommonText(
              text: "Source location: ",
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.medium,
              color: AppColors.buttonColor,
            ),
            CommonText(
              text: getIdByProductData.value?.sourceLocation ?? "Central Asia",
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
            ),
          ],
        ),
        Spacing.height(11),
        Row(
          children: [
            CommonText(
              text: "Product review: ",
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.semiBold,
              color: AppColors.buttonColor,
            ),
            Spacing.width(6),
            CustomRatingBar(
              currentRating: getIdByProductData.value?.ratingCount,
              // currentRating: profileController.rating2.value,
              onRatingChanged: (rating) {
                setState(() {
                  profileController.rating2.value = rating;
                });
              },
              allowHalfRating: true,
              size: 23.r,
              activeColor: AppColors.darkOrange,
              isReadOnly: true,
              inactiveColor: Colors.amber,
            ),
            Spacing.width(6),
            CommonText(
              text: "${getIdByProductData.value?.ratingCount}",
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.semiBold,
              color: AppColors.buttonColor,
            ),
            Spacing.width(12),
            Container(
                height: 25.h,
                width: 1.5.w,
                decoration: BoxDecoration(
                  color: AppColors.lightGray,
                )),
            Spacing.width(12),
            CommonText(
              text: "${getIdByProductData.value?.soldKg} kg sold",
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.semiBold,
              color: AppColors.buttonColor,
            ),
          ],
        ),
        Spacing.height(14),
        Divider(color: AppColors.blueLightGray.withOpacity(0.2), height: 1.h),
        Spacing.height(14),
        CommonText(
          text: "${getIdByProductData.value?.description}",
          fontSize: AppDimensions.fontXMedium,
          fontWeight: AppFontWeights.normal,
          color: AppColors.buttonColor,
        ),
        Spacing.height(18),
        Divider(color: AppColors.blueLightGray.withOpacity(0.2), height: 1.h),
        Spacing.height(12),
        CommonText(
          text: "Nutrition Information",
          fontSize: AppDimensions.fontXMedium + 2,
          fontWeight: AppFontWeights.semiBold,
          color: AppColors.buttonColor,
        ),
        Spacing.height(12),
        CommonText(
          text:
              "Energy (kJ)${getIdByProductData.value?.nutritionInfo?.energyKj}, Protein (g)${getIdByProductData.value?.nutritionInfo?.proteinG}, Available carbohydrate (g)${getIdByProductData.value?.nutritionInfo?.carbohydrateG}, - sugars (g)${getIdByProductData.value?.nutritionInfo?.sugarsG}, Dietary Fiber (g)${getIdByProductData.value?.nutritionInfo?.dietaryFiberG}, Sodium (mg)${getIdByProductData.value?.nutritionInfo?.sodiumMg}",
          fontSize: AppDimensions.fontXMedium,
          fontWeight: AppFontWeights.normal,
          color: AppColors.buttonColor,
        ),
        Spacing.height(30),
        CommonText(
          text: "(${getIdByProductData.value?.totalStockKg}) g",
          fontSize: AppDimensions.fontMedium,
          fontWeight: AppFontWeights.semiBold,
          color: AppColors.buttonColor,
        ),
        Spacing.height(8),
        Row(
          children: [
            CommonText(
              text: "₹${getIdByProductData.value?.basePrice}",
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.semiBold,
              color: AppColors.buttonColor,
            ),
            CommonText(
              text: "MRP ₹${getIdByProductData.value?.mrp}",
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.semiBold,
              color: AppColors.buttonColor.withOpacity(0.5),
            ),
            Spacing.width(5),
            Container(
              decoration: BoxDecoration(
                  color: AppColors.blue,
                  borderRadius: BorderRadius.circular(5)),
              padding: EdgeInsets.all(4),
              child: Center(
                child: CommonText(
                  text: "${getIdByProductData.value?.offer}",
                  fontSize: AppDimensions.marginSmall + 2,
                  fontWeight: AppFontWeights.bold,
                  color: AppColors.backGroundColor,
                ),
              ),
            )
          ],
        ),
        Spacing.height(8),
        CommonText(
          text: "(Inclusive of all taxes)",
          fontSize: AppDimensions.fontSmall,
          fontWeight: AppFontWeights.semiBold,
          color: AppColors.buttonColor,
        ),
        Row(
          children: [
            /*     Obx(() => GestureDetector(
              onTap: () {
                profileController.toggleStar();
              },
              child: Container(
                padding: AppDimensions.paddingAllSmall,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.lightGray),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  profileController.isStarred.value
                      ? Icons.star
                      : Icons.star_border,
                  color: AppColors.buttonColor,
                ),
              ),
            )),*/
            // Spacing.width(12),

            Expanded(
              child: CommonButton(
                text: 'Add to Bag',
                fontSize: AppDimensions.fontMedium,
                backgroundColor: AppColors.greenColor,
                isLoading: cartController.isAddToCartLoading.value,
                textColor: AppColors.backGroundColor,
                onPressed: () {
                  if (widget.productId != null && widget.productId .toString().isNotEmpty) {
                    cartController.postCartData(productId: (widget.productId  ?? ""));
                  }
                },
              ),
            ),
            Spacing.width(12),
            Container(
              padding: AppDimensions.paddingAllMedium,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30.r),
                border: Border.all(color: AppColors.lightGray),
              ),
              child: Row(
                children: [
                  getSvgImage(
                    "share_image.svg",
                    color: AppColors.buttonColor,
                    height: 30.h,
                    width: 30.w,
                  ),
                  Spacing.width(10),
                  CommonText(
                    text: "Share",
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.buttonColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCustomerReviews(Rxn<GetAllProductModel> getIdByProductData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              // mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CommonText(
                  text: AppTexts.customerReviews,
                  fontSize: AppDimensions.fontXLarge32 - 2,
                  fontWeight: AppFontWeights.bold,
                  color: AppColors.buttonColor,
                ),
                Spacing.width(5),
                Container(height: 1.h,color: AppColors.iconGrayColor.withOpacity(0.4),width: MediaQuery.of(context).size.width/1.8,),
                GestureDetector(onTap:() {
                  setState(() {
                    isRating = !isRating;
                  });

                },child: Icon( !isRating ? Icons.keyboard_arrow_up:Icons.keyboard_arrow_down ,size: 30,))
              ],
            ),

          ],
        ),
        Spacing.height(30),
        !isRating ?Row(
          crossAxisAlignment: CrossAxisAlignment.start,
         // mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Obx(
              () {
                return Container(
                  padding: AppDimensions.paddingAllLarge,
                  decoration: BoxDecoration(
                      border: Border.all(color: AppColors.lightGray),
                      borderRadius: BorderRadius.circular(16.r)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CommonText(
                                text: "${customerReviewController.co2ReviewsList.value.length?? 0}",
                                fontSize: AppDimensions.fontXLarge32 + 2,
                                fontWeight: AppFontWeights.bold,
                                color: AppColors.buttonColor,
                              ),
                              CommonText(
                                text: "/5",
                                fontSize: AppDimensions.fontXMedium + 2,
                                fontWeight: AppFontWeights.normal,
                                color: AppColors.buttonColor,
                              ),
                            ],
                          ),
                          Spacing.height(4),
                          CommonText(
                            text: "${customerReviewController.co2ReviewsList.length} Rating: ${customerReviewController.co2ReviewsList.length} Reviews",
                            fontSize: AppDimensions.fontXMedium,
                            fontWeight: AppFontWeights.medium,
                            color: AppColors.blueLightGray,
                          ),
                          Spacing.height(12),
                          CustomRatingBar(
                            currentRating: profileController.rating2.value,
                            onRatingChanged: (rating) {
                              setState(() {
                                profileController.rating2.value = rating;
                              } );
                            },
                            allowHalfRating: true,
                            size: 23.r,
                            activeColor:
                                profileController.selectedReviewTab.value ==
                                        'product'
                                    ? AppColors.darkOrange
                                    : AppColors.pinkMagenta,
                            isReadOnly: true,
                            inactiveColor: Colors.transparent,
                          ),
                        ],
                      ),
                      Spacing.width(24),
                      SizedBox(
                        width: 300.w,
                        child: Column(
                          children: [
                            Obx(() {
                              final percentages = _calculateRatingPercentages(customerReviewController.productReviewsList);
                              return Column(
                                children: [
                                  _ratingSection('5 ${AppTexts.star}', percentages[5] ?? 0.0, AppColors.pinkMagenta),
                                  _ratingSection('4 ${AppTexts.star}', percentages[4] ?? 0.0, AppColors.darkOrange),
                                  _ratingSection('3 ${AppTexts.star}', percentages[3] ?? 0.0, AppColors.darkOrange),
                                  _ratingSection('2 ${AppTexts.star}', percentages[2] ?? 0.0, AppColors.darkOrange),
                                  _ratingSection('1 ${AppTexts.star}', percentages[1] ?? 0.0, AppColors.darkOrange),
                                ],
                              );
                            }),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            Spacer(),
            Obx(
                  () {
                return Row(
                  children: [
                    Container(
                      height: 63.h,
                      decoration: BoxDecoration(
                          color: AppColors.lightXXGray,
                          borderRadius: BorderRadius.circular(50.r)),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: AppDimensions.paddingSmall - 2,
                            vertical: AppDimensions.paddingSmall - 2),
                        child: Row(
                          children: [
                            CommonButton(
                              text: 'Product Reviews',
                              fontSize: AppDimensions.fontXMedium,
                              textStyle: TextStyle(
                                fontWeight: AppFontWeights.bold,
                                fontSize: AppDimensions.fontXMedium,
                              ),
                              backgroundColor:
                              profileController.selectedReviewTab.value ==
                                  'product'
                                  ? AppColors.backGroundColor
                                  : Colors.transparent,
                              textColor:
                              profileController.selectedReviewTab.value ==
                                  'product'
                                  ? AppColors.buttonColor
                                  : AppColors.blueLightGray,
                              onPressed: () {
                                profileController.selectedReviewTab.value =
                                'product';
                              },
                            ),
                            CommonButton(
                              text: 'CO₂ Review',
                              fontSize: AppDimensions.fontXMedium,
                              textStyle: TextStyle(
                                fontWeight: AppFontWeights.medium,
                                fontSize: AppDimensions.fontXMedium,
                              ),
                              backgroundColor:
                              profileController.selectedReviewTab.value ==
                                  'co2'
                                  ? AppColors.backGroundColor
                                  : Colors.transparent,
                              textColor:
                              profileController.selectedReviewTab.value ==
                                  'co2'
                                  ? AppColors.buttonColor
                                  : AppColors.blueLightGray,
                              onPressed: () {
                                profileController.selectedReviewTab.value =
                                'co2';
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            )
          ],
        ):SizedBox(),
        !isRating ? Spacing.height(50):SizedBox(),
        !isRating ?Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommonText(
              text: "User Reviews",
              fontSize: AppDimensions.fontXLarge,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
            ),
            getSvgImage("top_bottom_arrow.svg", height: 26.h, width: 26.w),
          ],
        ):SizedBox(),
        !isRating ?Spacing.height(16):SizedBox(),
        !isRating ? Divider(color: AppColors.blueLightGray.withOpacity(0.2), height: 1.h):SizedBox(),
        !isRating ?Spacing.height(32):SizedBox(),
        !isRating ? Obx(() {
          return Column(
            children:
                List.generate(customerReviewController.co2ReviewsList.value.length, (index) {
              final review = customerReviewController.co2ReviewsList[index];
              return _buildReviewItem(
                  getIdByProductData,
                review.userName,
                review.review,
                review.rating.toDouble(),
                review.createdAt
              );
            }),
          );
        }):SizedBox.fromSize()

      ],
    );
  }

  Map<int, double> _calculateRatingPercentages(List<CO2ReviewModel> reviewList) {
    if (reviewList.isEmpty) {
      return {5: 0.0, 4: 0.0, 3: 0.0, 2: 0.0, 1: 0.0};
    }

    final totalReviews = reviewList.length;
    final ratingCounts = {5: 0, 4: 0, 3: 0, 2: 0, 1: 0};

    for (final review in reviewList) {
      final rating = review.rating.round() ?? 0;
      if (rating >= 1 && rating <= 5) {
        ratingCounts[rating] = (ratingCounts[rating] ?? 0) + 1;
      }
    }

    return ratingCounts.map((rating, count) => MapEntry(rating, totalReviews > 0 ? (count / totalReviews) * 100 : 0.0));
  }

  Widget _ratingSection(String label, double percentage, Color color) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          SizedBox(
            width: 40.w,
            child: CommonText(
              text: label,
              fontSize: AppDimensions.fontSmall,
              color: AppColors.blueLightGray,
            ),
          ),
          Spacing.width(8),
          Expanded(
            child: LinearProgressIndicator(
              value: percentage / 100,
              backgroundColor: AppColors.blueLightGray,
              valueColor: AlwaysStoppedAnimation<Color>( profileController.selectedReviewTab.value == 'product'
                  ? AppColors.darkOrange
                  : AppColors.pinkMagenta,),
              borderRadius: BorderRadius.circular(2),
              minHeight: 7.h,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewItem(Rxn<GetAllProductModel> getIdByProductData,String name, String review, double rating,DateTime time) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CommonText(
                text: name,
                fontSize: AppDimensions.fontXLarge - 2,
                fontWeight: AppFontWeights.bold,
                color: AppColors.buttonColor,
              ),
              Spacer(),
              Obx(
                () {
                  return CustomRatingBar(
                    currentRating: rating,
                    onRatingChanged: (rating) {
                      setState(() {
                        profileController.rating2.value = rating;
                      });
                    },
                    allowHalfRating: true,
                    size: 23.r,
                    activeColor:
                        profileController.selectedReviewTab.value == 'product'
                            ? AppColors.darkOrange
                            : AppColors.pinkMagenta,
                    isReadOnly: true,
                    inactiveColor: Colors.transparent,
                  );
                },
              )
            ],
          ),
          Spacing.height(4),
          CommonText(
            text: timeAgo(time),
            fontSize: AppDimensions.fontXMedium,
            fontWeight: AppFontWeights.medium,
            color: AppColors.blueLightGray,
          ),
          Spacing.height(8),
          CommonText(
            text: review,
            fontSize: AppDimensions.fontXMedium,
            fontWeight: AppFontWeights.medium,
            color: AppColors.lightXGray1,
          ),
          Spacing.height(25),
          Divider(color: AppColors.blueLightGray.withOpacity(0.2), height: 1.h),
        ],
      ),
    );
  }
  String timeAgo(DateTime dateTime) {
    final now = DateTime.now().toUtc();
    final difference = now.difference(dateTime.toUtc());

    if (difference.inSeconds < 60) {
      return "Just now";
    } else if (difference.inMinutes < 60) {
      return "${difference.inMinutes}m ago";
    } else if (difference.inHours < 24) {
      return "${difference.inHours}h ago";
    } else if (difference.inDays < 7) {
      final days = difference.inDays;
      final hours = difference.inHours % 24;

      if (hours == 0) {
        return "${days}d ago";
      } else {
        return "${days}d ${hours}h ago";
      }
    } else {
      return "${difference.inDays}d ago";
    }
  }
}
