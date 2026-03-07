import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/cpmmon_filtersSidebar.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_category_circles.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_common_header_widget.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../utils/app_texts.dart';
import '../../../../../widgets/common_loader/common_loader.dart';
import '../../../../controller/cart/cart_controller.dart';
import '../../../../controller/home/home_controller.dart';
import '../../../../controller/speech/speech_controller.dart';
import '../../../../controller/wishlist/wishlist_controller.dart';
import '../../../../web/screen/wishlist/customer_web_wishlist_bag_screen.dart';

class CWebStoreScreen extends StatefulWidget {
  const CWebStoreScreen({super.key});

  @override
  State<CWebStoreScreen> createState() => _CWebStoreScreenState();
}

class _CWebStoreScreenState extends State<CWebStoreScreen> {
  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());
  final HomeController homeController = Get.put(HomeController());
  final CartController cartController = Get.put(CartController());
  final WishListController wishlistController = Get.put(WishListController());
  final SpeechController speechController = Get.put(SpeechController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonHeaderWidget(
              isTopBanner: true,
              onPressed: () {
                Get.to(CustomerWishlistBagScreen());
              },
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
              child: Column(
                children: [
                  Spacing.height(15),
                  Container(
                    // height: 266,
                    width: Get.width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: AppColors.backGroundColor,
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 35),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText(
                            text: "UPTO 25% OFF",
                            fontSize: AppDimensions.fontMedium,
                            fontWeight: AppFontWeights.medium,
                            color: AppColors.buttonColor,
                          ),
                          Spacing.height(10),
                          CommonText(
                            text: "The bounty of nature to \nyour doorstep",
                            fontSize: AppDimensions.fontLarge,
                            fontWeight: AppFontWeights.bold,
                            color: AppColors.buttonColor,
                          ),
                          Spacing.height(30),
                          Container(
                            height: 42,
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 10.h),
                            decoration: BoxDecoration(
                              color: Colors.amber,
                              borderRadius: BorderRadius.circular(25.r),
                            ),
                            child: Text(
                              "Shop Now →",
                              style: TextStyle(
                                  color: AppColors.buttonColor,
                                  fontSize: 14.sp),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Spacing.height(20),
                  CategoryCircles(),
                  Spacing.height(20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3,
                        child: ProductFilterWidget(),
                      ),
                      Spacing.width(20),
                      Expanded(
                          flex: 7,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Obx(
                                () {
                                  final flashSaleProductData = homeController
                                      .flashSaleList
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
                                                p.averageRating?.toString() ??
                                                    '0.0',
                                            'isLiked':
                                                p.isLiked?.toString() ?? 'false'
                                          })
                                      .toList();
                                  return homeController.isFlashSaleLoading.value
                                      ? CommonLoader()
                                      : TrendingNowSection(
                                    crossAxisCount: 5,
                                          cartController: cartController,
                                           wishlistController:
                                              wishlistController,
                                          titleText: AppTexts.buyFreshVegetables,
                                          isDurationWidget: false,
                                          isGradient: false,
                                          isGridView: true,
                                          lastRow: true,
                                          isShowLast: false,
                                          isAddToBagLoading: cartController
                                              .isAddToCartLoading.value,
                                          showAll: homeController
                                              .showAllFlashSale.value,
                                          searchQuery:
                                              homeController.searchQuery.value,
                                          productsOverride:
                                              flashSaleProductData,
                                          onAddToBag: (product) {
                                            if (product['id'] != null &&
                                                product['id']
                                                    .toString()
                                                    .isNotEmpty) {
                                              cartController.postCartData(
                                                  productId:
                                                      (product['id'] ?? ""));
                                            }
                                          },
                                          onFavorite: (product) {
                                            if (product['id'] != null &&
                                                product['id']
                                                    .toString()
                                                    .isNotEmpty) {
                                              final productId = product['id']!;
                                              if (product['isLiked'] ==
                                                  'false') {
                                                wishlistController
                                                    .addToWishlist(productId,
                                                        onSuccess:
                                                            (wishlistItemId) {
                                                  homeController.getFlashSale();
                                                });
                                              } else {
                                                wishlistController
                                                    .removeFromWishList(
                                                        productId:
                                                            productId ?? '');
                                                homeController.getFlashSale();
                                              }
                                            }
                                          },
                                          onSeeAll: () {
                                            homeController
                                                    .showAllFlashSale.value =
                                                !homeController
                                                    .showAllFlashSale.value;
                                          },
                                        );
                                },
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                // crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: SizedBox(
                                      height: 55,
                                      child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        itemCount:
                                            cWebHomeController.pageList.length,
                                        itemBuilder: (context, index) {
                                          final isSelected = index   ==
                                              cWebHomeController
                                                  .selectedIndex.value;
                                          return Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Container(
                                                width: 40,
                                                decoration: BoxDecoration(
                                                    color: isSelected
                                                        ? AppColors.greenColor
                                                        : AppColors
                                                            .backGroundColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.r)),
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Center(
                                                    child: CommonText(
                                                      fontWeight:
                                                          AppFontWeights.bold,
                                                      text: cWebHomeController
                                                          .pageList[index]
                                                          .toString(),
                                                      color: isSelected
                                                          ? AppColors
                                                              .backGroundColor
                                                          : AppColors
                                                              .blackColor,
                                                    ),
                                                  ),
                                                )),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                      flex: 4, child: Icon(Icons.more_horiz)),
                                  Expanded(
                                      flex: 4,
                                      child:
                                          Icon(Icons.arrow_right_alt_outlined))
                                ],
                              ),
                            ],
                          )),
                    ],
                  ),
                  Spacing.height(15),
                  Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
                  Spacing.height(15),
                  CommonWebFooter(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
