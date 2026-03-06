// import 'package:ege_main_app/customer/controller/search/search_controller.dart';
// import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/common_web_appbar.dart';
// import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class CWebSubscriptionScreen extends StatefulWidget {
//   const CWebSubscriptionScreen({super.key});
//
//   @override
//   State<CWebSubscriptionScreen> createState() => _CWebSubscriptionScreenState();
// }
//
// class _CWebSubscriptionScreenState extends State<CWebSubscriptionScreen> {
//   final ProductSearchController searchController = Get.put(ProductSearchController());
//   final SubscriptionController subscriptionController = Get.put(SubscriptionController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backGroundColor,
//       body: LayoutBuilder(
//         builder: (context, constraints) {
//           bool isDesktop = constraints.maxWidth > 900;
//           return SingleChildScrollView(
//             child: Center(
//               child: ConstrainedBox(
//                 constraints: BoxConstraints(maxWidth: 1300.w),
//                 child: Padding(
//                   padding: EdgeInsets.symmetric(
//                     horizontal: 40.w,
//                   ),
//                   child: Column(
//                     children: [
//                       CommonWebAppbar(
//                         controller: searchController.searchValueController,
//                         focusNode: searchController.searchFocusNode,
//                         padding: EdgeInsets.zero,
//                         onChanged: (val) {},
//                       ),
//                       Spacing.height(10),
//                       _buildWebSubscriptionSection(context),
//                       Spacing.height(90),
//                       CommonWebFooter(padding: EdgeInsets.zero),
//                       Spacing.height(50),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildWebSubscriptionSection(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         CommonText(
//           text: "Subscription",
//           fontSize: AppDimensions.fontXLarge32,
//           fontWeight: AppFontWeights.bold,
//           color: AppColors.buttonColor,
//         ),
//         Spacing.height(50),
//         Obx(
//           () => Row(
//             children: List.generate(
//               subscriptionController.subscriptionPlans.length,
//               (index) {
//                 final plan = subscriptionController.subscriptionPlans[index];
//                 final isSelected =
//                     subscriptionController.selectedPlans.contains(plan['id']);
//                 return Expanded(
//                   child: Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 6.w),
//                     child: _buildSubscriptionCard(
//                       price: plan['price'],
//                       letter: plan['letter'],
//                       bgColor: plan['color'],
//                       title: plan['title'],
//                       textColor: plan['textColor'],
//                       isFavorite: isSelected,
//                       onFavoriteTap: () {
//                         if (subscriptionController.selectedPlans
//                             .contains(plan['id'])) {
//                           subscriptionController.selectedPlans
//                               .remove(plan['id']);
//                         } else {
//                           subscriptionController.selectedPlans.add(plan['id']);
//                         }
//                       },
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildSubscriptionCard({
//     String? letter,
//     Color? bgColor,
//     String? title,
//     String? price,
//     Color? textColor,
//     final VoidCallback? onFavoriteTap,
//     required bool isFavorite,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           height: 322.h,
//           padding: AppDimensions.paddingAllXMedium,
//           decoration: BoxDecoration(
//             color: bgColor,
//             borderRadius: BorderRadius.circular(20.r),
//           ),
//           child: Column(
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   GestureDetector(
//                     onTap: onFavoriteTap,
//                     child: Container(
//                       padding: AppDimensions.paddingAllSmall,
//                       decoration: BoxDecoration(
//                         color: AppColors.buttonColor,
//                         shape: BoxShape.circle,
//                       ),
//                       child: Icon(
//                         isFavorite ? Icons.favorite : Icons.favorite_outline,
//                         color: AppColors.backGroundColor,
//                         size: 25.r,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               Spacing.height(23),
//               Center(
//                 child: CommonText(
//                   text: "$letter",
//                   fontSize: 80,
//                   fontWeight: AppFontWeights.bold,
//                   color: textColor ?? AppColors.blueLightGray,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         Spacing.height(12),
//         CommonText(
//           text: "$title",
//           fontSize: AppDimensions.fontXMedium + 2,
//           fontWeight: AppFontWeights.bold,
//           color: AppColors.buttonColor,
//         ),
//         Spacing.height(4),
//         CommonText(
//           text: "$price",
//           fontSize: AppDimensions.fontXMedium,
//           fontWeight: AppFontWeights.bold,
//           color: AppColors.buttonColor,
//         ),
//       ],
//     );
//   }
// }

///====================
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../farmer/controller/payment/farmer_payment_controller.dart';
import '../../../../utils/app_texts.dart';
import '../../../../widgets/common_loader/common_loader.dart';
import '../../../controller/cart/cart_controller.dart';
import '../../../controller/cart_checklist/cart_check_list_controller.dart';
import '../../../controller/check_out/check_out_controller.dart';
import '../../../controller/settings/settings_controller.dart';
import '../../../controller/wishlist/wishlist_controller.dart';
import '../../../models/subscription/subscribe_plan_request_model.dart';
import '../../../web_updated/c_web_widget/c-web_produc_recommendations.dart';
import '../../../web_updated/c_web_widget/c_subscription_pack_section.dart';
import '../../../web_updated/c_web_widget/c_web_common_header_widget.dart';
import '../../../web_updated/c_web_widget/c_web_trending_now_section.dart';
import '../../../web_updated/controller/home/c_web_home_controller.dart';
import '../../../web_updated/screens/screens/store/c_web_store_screen.dart';
import '../../../widgets/common_button_widget.dart';
import '../order/customer_web_order_screen.dart';
import '../setting/customer_web_setting_screen.dart';

class CustomerWebSubscriptionScreen extends StatefulWidget {
  const CustomerWebSubscriptionScreen({super.key});

  @override
  State<CustomerWebSubscriptionScreen> createState() =>
      _CustomerWebSubscriptionScreenState();
}

class _CustomerWebSubscriptionScreenState
    extends State<CustomerWebSubscriptionScreen> {
  final ProductSearchController searchController =
      Get.put(ProductSearchController());
  final SubscriptionController subscriptionController =
      Get.put(SubscriptionController());
  bool checkPlan = false;
  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());
  final CartCheckListController cartCheckListController =
      Get.put(CartCheckListController());
  final PaymentController paymentController = Get.put(PaymentController());
  final SettingsController settingsController = Get.put(SettingsController());
  final WishListController wishListController = Get.put(WishListController());
  final CheckOutController checkOutController = Get.put(CheckOutController());
  final CartController cartController = Get.put(CartController());
  final RxString selectedStartDate = ''.obs;

  final RxString selectedPlanName = ''.obs;

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isTablet = constraints.maxWidth > 600;
          final isDesktop = constraints.maxWidth > 1024;
          return SingleChildScrollView(
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonHeaderWidget(
                    isTopBanner: false,
                    onPressed: () {
                      Get.to(CWebStoreScreen());
                    },
                      notiflyOnTap: (){
                        Get.to(CustomerWebMyOrderScreen());
                      }
                  ),
                  Spacing.height(20),
                  Obx(
                    () {
                      if (!subscriptionController
                          .isSubscriptionDetailShow.value) {
                        return SizedBox();
                      }
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 100.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CommonText(
                              text: selectedPlanName.value,
                              fontSize: AppDimensions.fontLarge + 2,
                              letterSpacing: 0.1,
                              color: AppColors.buttonColor,
                              fontWeight: FontWeight.w600,
                            ),
                            Obx(
                              () {
                                return !subscriptionController
                                        .subscriptionPlansData
                                        .value!
                                        .subscriptionPlans!
                                        .first
                                        .purchased!
                                    ? CommonButton(
                                        backgroundColor: AppColors.buttonColor,
                                        height: 45,
                                        isLoading: subscriptionController
                                            .isSubscribeLoading.value,
                                        text: AppTexts.subscribeVitaminAPack,
                                        onPressed: () {
                                          if (subscriptionController
                                                  .subscriptionPlansData
                                                  .value
                                                  ?.subscriptionPlans
                                                  ?.isNotEmpty ==
                                              true) {
                                            final firstPlan =
                                                subscriptionController
                                                    .subscriptionPlansData
                                                    .value!
                                                    .subscriptionPlans!
                                                    .first;

                                            final subscriptionRequest =
                                                SubscribePlanRequestModel(
                                              startDate: selectedStartDate
                                                      .value.isNotEmpty
                                                  ? selectedStartDate.value
                                                  : "2024-03-01",
                                              deliveryAddress:
                                                  "123 Main St, City",
                                              pincode: "123456",
                                              customerContactNumber:
                                                  "9876543210",
                                              paymentMethod: "cash_on_delivery",
                                            );

                                            subscriptionController
                                                .subscribePlan(
                                              requestData: subscriptionRequest,
                                              subscriptionsId: firstPlan.id!,
                                            );
                                          } else {
                                            Constant().showCommonSnackBar(
                                                message:
                                                    "No subscription plans available",
                                                isError: true);
                                          }
                                        },
                                      )
                                    : SizedBox.shrink();
                              },
                            ),
                            if (subscriptionController
                                    .subscriptionPlansData
                                    .value!
                                    .subscriptionPlans!
                                    .first
                                    .purchased ??
                                false)
                              Obx(
                                () {
                                  return subscriptionController
                                              .subscriptionPlansData
                                              .value!
                                              .subscriptionPlans!
                                              .first
                                              .purchased ??
                                          false
                                      ? Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 20.0.w,
                                              vertical: 8.0.h),
                                          decoration: BoxDecoration(
                                            color: AppColors.buttonColor,
                                            borderRadius:
                                                BorderRadius.circular(16.r),
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                padding: EdgeInsets.all(5.0.r),
                                                decoration: BoxDecoration(
                                                  color: Colors.white
                                                      .withOpacity(0.1),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: const Icon(
                                                  Icons.calendar_month,
                                                  color:
                                                      AppColors.backGroundColor,
                                                  size: 20.0,
                                                ),
                                              ),
                                              Spacing.width(16),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  CommonText(
                                                    text: "Weekly plan",
                                                    color:
                                                        AppColors.blueLightGray,
                                                    fontSize: AppDimensions
                                                        .fontMedium,
                                                    fontWeight:
                                                        AppFontWeights.medium,
                                                  ),
                                                  Spacing.height(4),
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: '₹29.00',
                                                          style: TextStyle(
                                                            color: AppColors
                                                                .backGroundColor,
                                                            fontSize:
                                                                AppDimensions
                                                                    .fontXMedium,
                                                            fontWeight:
                                                                AppFontWeights
                                                                    .semiBold,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: " per ${subscriptionController.subscriptionPlansData.value!.subscriptionPlans!.first.interval}",
                                                          style: TextStyle(
                                                            color: AppColors
                                                                .backGroundColor,
                                                            fontSize:
                                                                AppDimensions
                                                                    .fontMedium,
                                                            fontWeight:
                                                                AppFontWeights
                                                                    .semiBold,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Spacing.width(16),
                                              TextButton(
                                                onPressed: () {
                                                 Get.to(CustomerWebSettingScreen());
                                                },
                                                style: TextButton.styleFrom(
                                                  backgroundColor:
                                                      AppColors.backGroundColor,
                                                  foregroundColor:
                                                      AppColors.backGroundColor,
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 6.w,
                                                    vertical: 3.h,
                                                  ),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            6.r),
                                                  ),
                                                ),
                                                child: CommonText(
                                                  text: 'Manage Plan',
                                                  fontSize:
                                                      AppDimensions.fontMedium,
                                                  fontWeight:
                                                      AppFontWeights.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      : SizedBox.shrink();
                                },
                              )
                          ],
                        ),
                      );
                    },
                  ),
                  Obx(
                    () {
                      if (!subscriptionController
                          .isSubscriptionDetailShow.value) {
                        return SizedBox();
                      }
                      return Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 100.w, vertical: 30.h),
                        child: SizedBox(
                          height: 625,
                          child: Row(
                            children: [
                              Expanded(
                                  flex: 7,
                                  child: Obx(
                                    () {
                                      final List<Map<String, String>>
                                          subscriptionProductData =
                                          subscriptionController
                                                  .allSubscriptionProducts
                                                  .isNotEmpty
                                              ? subscriptionController
                                                  .allSubscriptionProducts
                                                  .map((product) => {
                                                        'id': product
                                                                .product?.id ??
                                                            '',
                                                        'name': product.product
                                                                ?.name ??
                                                            '',
                                                        'image': (product
                                                                        .product
                                                                        ?.images !=
                                                                    null &&
                                                                product
                                                                    .product!
                                                                    .images!
                                                                    .isNotEmpty)
                                                            ? product.product!
                                                                .images!.first
                                                            : '',
                                                        'weight':
                                                            '${product.quantity ?? 1} kg',
                                                        'price': (product
                                                                        .product
                                                                        ?.pricePerKg !=
                                                                    null &&
                                                                product.product!
                                                                        .pricePerKg !=
                                                                    0)
                                                            ? '₹${product.product!.pricePerKg!.toStringAsFixed(2)}'
                                                            : '₹${product.price?.toStringAsFixed(2) ?? '0.00'}',
                                                        'mrp': product.product
                                                                ?.pricePerKg
                                                                ?.toStringAsFixed(
                                                                    2) ??
                                                            '00',
                                                        'discount': '00',
                                                        'offer': '00',
                                                        'rating': product
                                                                .product
                                                                ?.averageRating
                                                                ?.toString() ??
                                                            '0.0',
                                                        'isLiked': 'false'
                                                      })
                                                  .toList()
                                              : <Map<String, String>>[];
                                      return subscriptionController
                                              .isSubscriptionPlansLoading.value
                                          ? CommonLoader()
                                          : TrendingNowSection(
                                              cartController: cartController,
                                              wishlistController:
                                                  wishListController,
                                              titleText: selectedPlanName.value,
                                              isHeader: false,
                                              isDurationWidget: false,
                                              fontSize: AppDimensions.fontSmall,
                                              isGradient: false,
                                              isAddToBagLoading: cartController
                                                  .isAddToCartLoading.value,
                                              showAll: false,
                                              isGridView: subscriptionController
                                                  .isGridView.value,
                                              isVerticalList: true,
                                              searchQuery: '',
                                              productsOverride:
                                                  subscriptionProductData,
                                              isShowAddToBag: false,
                                              lastRow: false,
                                            );
                                    },
                                  )),
                              Spacing.width(10),
                              Expanded(
                                flex: isDesktop ? 3 : 2,
                                child: Container(
                                  height: Get.height,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(26.r),
                                    color: AppColors.darkGreen,
                                  ),
                                  padding: EdgeInsets.all(20.w),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Spacing.height(20),
                                      CommonText(
                                        text: "Subscribe your \nown list",
                                        fontSize: isDesktop
                                            ? 32.sp
                                            : isTablet
                                                ? 28.sp
                                                : 22.sp,
                                        fontWeight: AppFontWeights.bold,
                                        color: AppColors.backGroundColor,
                                        textAlign: TextAlign.center,
                                      ),
                                      Spacing.height(12),
                                      CommonText(
                                        text:
                                            "Fresh vegetables are an essential component of a healthy and wholesome diet.",
                                        fontSize: 12.sp,
                                        fontWeight: AppFontWeights.semiBold,
                                        color: AppColors.backGroundColor,
                                        textAlign: TextAlign.center,
                                      ),
                                      Spacing.height(16),
                                      ElevatedButton(
                                        onPressed: () {},
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Color(0xffFED700),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(30.r),
                                          ),
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 16.w,
                                            vertical: 20.h,
                                          ),
                                          minimumSize: Size.zero,
                                          tapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            CommonText(
                                                text: "Select Products",
                                                fontSize: Get.width * 0.010,
                                                color: AppColors.buttonColor,
                                                fontWeight:
                                                    AppFontWeights.medium),
                                            SizedBox(width: 2.w),
                                            Icon(
                                              Icons.arrow_forward,
                                              size: 16.sp,
                                              color: AppColors.buttonColor,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Spacing.height(60),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  Obx(() {
                    return subscriptionController
                            .isSubscriptionPlansLoading.value
                        ? CommonLoader()
                        : Padding(
                            padding: EdgeInsets.symmetric(horizontal: 100.w),
                            child: SubscriptionPackSection(
                              title: !subscriptionController
                                      .isSubscriptionDetailShow.value
                                  ? "Subscription pack"
                                  : 'Other packs',
                              subscriptionController: subscriptionController,
                              onTap: (name) async {
                                selectedPlanName.value = name ?? "";
                                subscriptionController.isSubscriptionDetailShow.value = true;
                                await  subscriptionController.getSubscriptionPlans();
                              },
                            ),
                          );
                  }),
                  Spacing.height(20),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 100.w),
                    child: Container(
                      // height: 266,
                      width: Get.width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        color: AppColors.mintCream,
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
                                  horizontal: 20.w, vertical: 5.h),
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
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 100.w),
                    child: Obx(() {
                      final products = cWebHomeController.productTypeList
                          .map((p) => {
                                'id': p.id ?? '',
                                'name': p.name ?? '',
                                'image':
                                    (p.images != null && p.images!.isNotEmpty)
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
                                'rating': p.averageRating?.toString() ?? '0.0',
                                'isLiked': p.isLiked?.toString() ?? 'false',
                              })
                          .toList();

                      return ProductRecommendationsView(
                        cartController: cartController,
                        wishlistController: wishListController,
                        cWebHomeController: cWebHomeController,
                        productsOverride: products,
                        showHeader: false,
                        showLastWidget: false,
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
                              wishListController.addToWishlist(productId,
                                  onSuccess: (wishlistItemId) {
                                cWebHomeController.getProductsByType(
                                    cWebHomeController
                                        .selectedProductType.value);
                              });
                            } else {
                              wishListController.removeFromWishList(
                                  productId: product["id"] ?? '');
                              cWebHomeController.getProductsByType(
                                  cWebHomeController.selectedProductType.value);
                            }
                          }
                        },
                      );
                    }),
                  ),
                  Spacing.height(80),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 200),
                    child: CommonWebFooter(padding: EdgeInsets.zero),
                  ),
                  Spacing.height(50),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildWebSubscriptionSection(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonText(
          text: "Subscription",
          fontSize: AppDimensions.fontXLarge32,
          fontWeight: AppFontWeights.bold,
          color: AppColors.buttonColor,
        ),
        Spacing.height(50),
        Obx(() {
          final plans = subscriptionController.subscriptionPlans;
          return isMobile
              ? Column(
                  children: List.generate(plans.length, (index) {
                    final plan = plans[index];
                    final isSelected = subscriptionController.selectedPlans
                        .contains(plan['id']);
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: _buildSubscriptionCard(
                        price: plan['price'],
                        letter: plan['letter'],
                        bgColor: plan['color'],
                        title: plan['title'],
                        textColor: plan['textColor'],
                        isFavorite: isSelected,
                        onFavoriteTap: () {
                          if (isSelected) {
                            subscriptionController.selectedPlans
                                .remove(plan['id']);
                          } else {
                            subscriptionController.selectedPlans
                                .add(plan['id']);
                          }
                        },
                      ),
                    );
                  }),
                )
              : Row(
                  children: List.generate(plans.length, (index) {
                    final plan = plans[index];
                    final isSelected = subscriptionController.selectedPlans
                        .contains(plan['id']);
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 6.w),
                        child: _buildSubscriptionCard(
                          price: plan['price'],
                          letter: plan['letter'],
                          bgColor: plan['color'],
                          title: plan['title'],
                          textColor: plan['textColor'],
                          isFavorite: isSelected,
                          onFavoriteTap: () {
                            if (isSelected) {
                              subscriptionController.selectedPlans
                                  .remove(plan['id']);
                            } else {
                              subscriptionController.selectedPlans
                                  .add(plan['id']);
                            }
                          },
                        ),
                      ),
                    );
                  }),
                );
        }),
      ],
    );
  }

  Widget _buildSubscriptionCard({
    String? letter,
    Color? bgColor,
    String? title,
    String? price,
    Color? textColor,
    final VoidCallback? onFavoriteTap,
    required bool isFavorite,
  }) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    double containerHeight =
        isMobile ? screenHeight * 0.28 : screenHeight * 0.40;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          // height: 322.h,
          height: containerHeight,
          padding: AppDimensions.paddingAllXMedium,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: onFavoriteTap,
                    child: Container(
                      padding: AppDimensions.paddingAllSmall,
                      decoration: BoxDecoration(
                        color: AppColors.buttonColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_outline,
                        color: AppColors.backGroundColor,
                        size: 25.r,
                      ),
                    ),
                  ),
                ],
              ),
              Spacing.height(23),
              Center(
                child: CommonText(
                  text: "$letter",
                  fontSize: 80,
                  fontWeight: AppFontWeights.bold,
                  color: textColor ?? AppColors.blueLightGray,
                ),
              ),
            ],
          ),
        ),
        Spacing.height(12),
        CommonText(
          text: "$title",
          fontSize: AppDimensions.fontXMedium + 2,
          fontWeight: AppFontWeights.bold,
          color: AppColors.buttonColor,
        ),
        Spacing.height(4),
        CommonText(
          text: "$price",
          fontSize: AppDimensions.fontXMedium,
          fontWeight: AppFontWeights.bold,
          color: AppColors.buttonColor,
        ),
      ],
    );
  }
}
