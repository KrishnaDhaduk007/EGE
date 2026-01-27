// import 'package:ege_main_app/customer/controller/home/home_controller.dart';
// import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class SubscriptionListScreen extends StatefulWidget {
//   const SubscriptionListScreen({super.key});
//
//   @override
//   State<SubscriptionListScreen> createState() => _SubscriptionListScreenState();
// }
//
// class _SubscriptionListScreenState extends State<SubscriptionListScreen> {
//   final SubscriptionController controller = Get.put(SubscriptionController());
//   final HomeController homeController = Get.put(HomeController());
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           SingleChildScrollView(
//             child: Padding(
//               padding: AppDimensions.paddingHorizontalXMedium,
//               child: Column(
//                 children: [
//                   Spacing.height(20),
//                   Obx(
//                         () {
//                       return controller.planCheck.value == true
//                           ? Container(
//                         padding: EdgeInsets.symmetric(horizontal: 20.0.w, vertical: 16.0.h),
//                         decoration: BoxDecoration(
//                           color: AppColors.buttonColor,
//                           borderRadius: BorderRadius.circular(16.r),
//                         ),
//                         child: Row(
//                           children: [
//                             // Icon
//                             Container(
//                               padding: EdgeInsets.all(10.0.r),
//                               decoration: BoxDecoration(
//                                 color: Colors.white.withOpacity(0.1),
//                                 shape: BoxShape.circle,
//                               ),
//                               child:  Icon(
//                                 Icons.calendar_month,
//                                 color:AppColors.backGroundColor,
//                                 size: 20.0,
//                               ),
//                             ),
//                             Spacing.width(16),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   CommonText(
//                                     text: "Weekly plan",
//                                     color: AppColors.blueLightGray,
//                                     fontSize: AppDimensions.fontMedium,
//                                     fontWeight: AppFontWeights.medium,
//                                   ),
//                                   Spacing.height(4),
//                                   RichText(
//                                     text: TextSpan(
//                                       children: [
//                                         TextSpan(
//                                           text: '₹29.00',
//                                           style: TextStyle(
//                                             color: AppColors.backGroundColor,
//                                             fontSize: AppDimensions.fontXMedium,
//                                             fontWeight: AppFontWeights.semiBold,
//                                           ),
//                                         ),
//                                         TextSpan(
//                                           text: " per week",
//                                           style: TextStyle(
//                                             color: AppColors.backGroundColor,
//                                             fontSize: AppDimensions.fontMedium,
//                                             fontWeight: AppFontWeights.semiBold,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//
//                             // Cancel button
//                             TextButton(
//                               onPressed: () {
//                                 controller.planCheck.value = false;
//                               },
//                               style: TextButton.styleFrom(
//                                 backgroundColor: AppColors.backGroundColor,
//                                 foregroundColor:AppColors.backGroundColor,
//                                 padding: EdgeInsets.symmetric(
//                                   horizontal: 6.w,
//                                   vertical: 3.h,
//                                 ),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(6.r),
//                                 ),
//                               ),
//                               child: CommonText(
//                                 text: 'Cancel Plan',
//                                 fontSize: AppDimensions.fontSmall,
//                                 fontWeight: AppFontWeights.medium,
//                               ),
//                             ),
//                           ],
//                         ),
//                       )
//                           : SizedBox();
//                     },
//                   ),
//                   Spacing.height(20),
//                   Row(
//                     children: [
//                       CommonText(
//                         text: 'Vitamin A Deficiency',
//                         fontSize: AppDimensions.fontMedium,
//                         fontWeight: FontWeight.bold,
//                       ),
//                       Spacer(),
//                       getSvgImage("more.svg"),
//                     ],
//                   ),
//                   Spacing.height(20),
//                   /// N. Hide
//                   // GridView.builder(
//                   //   shrinkWrap: true,
//                   //   physics: NeverScrollableScrollPhysics(),
//                   //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   //     crossAxisCount: 2,
//                   //     crossAxisSpacing: 25.w,
//                   //     mainAxisSpacing: 25.h,
//                   //     childAspectRatio: 0.63,
//                   //   ),
//                   //   itemCount: homeController.products.length,
//                   //   itemBuilder: (context, index) {
//                   //     return InkWell(
//                   //       onTap: () {
//                   //         Get.to(ProductDetailScreen());
//                   //       },
//                   //       /// N. Hide
//                   //       child: RecommendedProductCard(
//                   //         product: homeController.products[index],
//                   //         onFavoriteToggle: () {
//                   //           setState(() {
//                   //             homeController.products[index].isFavorite = !homeController.products[index].isFavorite;
//                   //           });
//                   //         },
//                   //       ),
//                   //     );
//                   //   },
//                   // ),
//                   Spacing.height(100),
//                 ],
//               ),
//             ),
//           ),
//           SizedBox(height: MediaQuery.of(context).size.height),
//           Obx(
//                 () {
//               return controller.planCheck.value == true
//                   ? SizedBox()
//                   : Positioned(
//                 bottom: 15.h,
//                 left: 16.w,
//                 right: 16.w,
//                 child: CommonButton(
//                     width: double.infinity,
//                     text: 'Subscribe Vitamin A Pack',
//                     onPressed: () {
//                       controller.planCheck.value = true;
//                     }),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:ege_main_app/customer/controller/home/home_controller.dart';
import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/products_detail/products_detail_screen.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../widgets/common_loader/common_loader.dart';
import '../../../controller/cart/cart_controller.dart';
import '../../../controller/wishlist/wishlist_controller.dart';

class SubscriptionListScreen extends StatefulWidget {
  final String titleText;
  const SubscriptionListScreen({super.key, required this.titleText});

  @override
  State<SubscriptionListScreen> createState() => _SubscriptionListScreenState();
}

class _SubscriptionListScreenState extends State<SubscriptionListScreen> {
  final SubscriptionController controller = Get.put(SubscriptionController());
  final HomeController homeController = Get.put(HomeController());
  final CartController cartController = Get.put(CartController());
  final WishListController wishlistController = Get.put(WishListController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        showGradient: true,
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            Get.back();
            controller.planCheck.value=false;
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        title: "Subscription",
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Spacing.height(14),
                Padding(
                  padding: AppDimensions.paddingHorizontalXMedium,
                  child: InkWell(
                      onTap: () {
                        Get.to(()=> ProductDetailScreen(productId: "",));
                      },
                      child: Text("Details of Product")),
                ),
                Spacing.height(14),
                Padding(
                  padding: AppDimensions.paddingHorizontalXMedium,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium , vertical: AppDimensions.paddingMedium),
                    decoration: BoxDecoration(
                      color: AppColors.buttonColor,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(AppDimensions.paddingSmall),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: getSvgImage(
                            "plan_card.svg",
                            height: 30.h,
                            width: 30.w,
                            color: AppColors.backGroundColor,
                          ),
                        ),
                        Spacing.width(16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CommonText(
                                text: "Weekly plan",
                                color: AppColors.blueLightGray,
                                fontSize: AppDimensions.fontSmall - 3,
                                fontWeight: AppFontWeights.medium,
                              ),
                              Spacing.height(4),
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '₹29.00',
                                      style: TextStyle(
                                        color: AppColors.backGroundColor,
                                        fontSize: AppDimensions.fontMedium,
                                        fontWeight: AppFontWeights.medium,
                                      ),
                                    ),
                                    TextSpan(
                                      text: " per week",
                                      style: TextStyle(
                                        color: AppColors.backGroundColor,
                                        fontSize: AppDimensions.fontMedium,
                                        fontWeight: AppFontWeights.medium,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () {},
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingSmall, vertical: 4.h),
                            decoration: BoxDecoration(
                              color: AppColors.backGroundColor,
                              borderRadius: BorderRadius.circular(6.r),
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFFD3A244),
                                  Color(0xFFF6CF5E),
                                  Color(0xFFFAED9B),
                                  Color(0xFFCE9E48),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            child: CommonText(
                              text: 'Manage Plan',
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: AppFontWeights.bold,
                              color: AppColors.buttonColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Spacing.height(25),
                Padding(
                  padding: AppDimensions.paddingHorizontalMedium,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CommonText(
                        text: !controller.planCheck.value ? "${widget.titleText}":"${controller.allSubscriptionProducts.length} Products",
                        fontSize: 14.sp,
                        fontWeight: AppFontWeights.extraBold,
                        color: AppColors.buttonColor,
                      ),
                      getSvgImage("more.svg")
                    ],
                  ),
                ),
                Spacing.height(15),
                Obx(() {
                  final List<Map<String, String>> subscriptionProductData = controller.allSubscriptionProducts.isNotEmpty
                      ? controller.allSubscriptionProducts.map((product) => {
                          'id': product.product?.id ?? '',
                          'name': product.product?.name ?? '',
                          'image': (product.product?.images != null && product.product!.images!.isNotEmpty)
                              ? product.product!.images!.first
                              : '',
                          'weight': '${product.quantity ?? 1} kg',
                          'price': (product.product?.pricePerKg != null && product.product!.pricePerKg != 0)
                              ? '₹${product.product!.pricePerKg!.toStringAsFixed(2)}'
                              : '₹${product.price?.toStringAsFixed(2) ?? '0.00'}',
                          'mrp': product.product?.pricePerKg?.toStringAsFixed(2) ?? '00',
                          'discount': '00',
                          'offer': '00',
                          'rating': product.product?.averageRating?.toString() ?? '0.0',
                          'isLiked': 'false'
                        }).toList()
                      : <Map<String, String>>[];
                  return controller.isSubscriptionPlansLoading.value ? CommonLoader() : TrendingNowSection(
                    cartController: cartController,
                    wishlistController: wishlistController,
                    titleText: widget.titleText,isHeader: false,
                    isDurationWidget: false,fontSize: 12,
                    isGradient: false,
                    isAddToBagLoading: cartController.isAddToCartLoading.value,
                    showAll: false,
                    searchQuery: '',
                    productsOverride: subscriptionProductData,isShowAddToBag: false,
                    onAddToBag: (product) {
                      if (product['id'] != null && product['id'].toString().isNotEmpty) {
                        cartController.postCartData(productId: (product['id'] ?? ""));
                      }
                    },
                    onFavorite: (product) {
                      if (product['id'] != null && product['id'].toString().isNotEmpty) {
                        final productId = product['id']!;
                        if(product['isLiked'] == 'false') {
                          wishlistController.addToWishlist(productId, onSuccess: (wishlistItemId) {
                          });
                        } else {
                          wishlistController.removeFromWishList(productId: productId ?? '');
                        }
                      }
                    },
                    onSeeAll: () {
                    },
                  );
                },),
                Spacing.height(100),
              ],
            ),
          ),
          Obx(
                () {
              return controller.planCheck.value == true
                  ? SizedBox()
                  : Positioned(
                bottom: 15.h,
                left: 16.w,
                right: 16.w,
                child: CommonButton(
                    width: double.infinity,
                    text: 'Subscribe Vitamin A Pack',
                    onPressed: () {
                      controller.planCheck.value = true;
                      setState(() {});
                    }),
              );
            },
          ),
        ],
      ),
    );
  }
}
