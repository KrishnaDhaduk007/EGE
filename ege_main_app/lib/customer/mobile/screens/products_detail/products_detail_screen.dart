// import 'package:ege_main_app/customer/controller/products_detail/products_detail_controller.dart';
// import 'package:ege_main_app/customer/mobile/screens/products_detail/product_review_screen.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/custom_rating_bar.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class ProductDetailScreen extends StatefulWidget {
//   const ProductDetailScreen({super.key});
//
//   @override
//   _ProductDetailScreenState createState() => _ProductDetailScreenState();
// }
//
// class _ProductDetailScreenState extends State<ProductDetailScreen> {
//   // void _showReviewsBottomSheet(String reviewType) {
//   //   showModalBottomSheet(
//   //     context: context,
//   //     backgroundColor: Colors.transparent,
//   //     isScrollControlled: true,
//   //     builder: (BuildContext context) {
//   //       return ReviewsBottomSheet(reviewType: reviewType);
//   //     },
//   //   );
//   // }
//
//   final ProductsDetailController controller = Get.put(ProductsDetailController());
//   @override
//   void dispose() {
//     controller.pageController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backGroundColor,
//       body: Stack(
//         children: [
//           SingleChildScrollView(
//             child: Column(
//               children: [
//                 Container(
//                   height: 400.h,
//                   child: Stack(
//                     children: [
//                       PageView.builder(
//                         controller: controller.pageController,
//                         itemCount: controller.imageUrls.length,
//                         onPageChanged: (index) {
//                           controller.currentPage.value = index;
//                         },
//                         itemBuilder: (context, index) {
//                           return Container(
//                             width: double.infinity,
//                             decoration: BoxDecoration(
//                               color: Color(0xFFF5F5F5),
//                             ),
//                             child: Image.network(
//                               controller.imageUrls[index],
//                               fit: BoxFit.cover,
//                               errorBuilder: (context, error, stackTrace) {
//                                 return Container(
//                                   color: Color(0xFFE8F5E8),
//                                   child: Center(
//                                     child: Icon(
//                                       Icons.eco,
//                                       size: 80,
//                                       color: Colors.green[300],
//                                     ),
//                                   ),
//                                 );
//                               },
//                             ),
//                           );
//                         },
//                       ),
//                       Positioned(
//                         top: 40.h,
//                         left: 15.w,
//                         right: 15.w,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             InkWell(
//                               onTap: () {
//                                 Get.back();
//                               },
//                               child: const Icon(Icons.arrow_back, color: AppColors.buttonColor),
//                             ),
//                             Spacer(),
//                             getSvgImage('share_image.svg'),
//                             const SizedBox(width: 12),
//                             getSvgImage('bag.svg'),
//                           ],
//                         ),
//                       ),
//
//                       // Page Indicator
//                       Positioned(
//                         bottom: 20,
//                         left: 0,
//                         right: 0,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: List.generate(
//                             controller.imageUrls.length,
//                             (index) => Container(
//                               width: controller.currentPage.value == index ? 30 : 8,
//                               height: 4,
//                               margin: EdgeInsets.symmetric(horizontal: 4),
//                               decoration: BoxDecoration(
//                                 color: controller.currentPage.value == index ? AppColors.backGroundColor: Colors.white.withOpacity(0.5),
//                                 borderRadius: BorderRadius.circular(2),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Spacing.height(24),
//                 Padding(
//                   padding: AppDimensions.paddingHorizontalXMedium,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Title and Badge
//                       Row(
//                         children: [
//                           CommonText(
//                             text: 'White onions 100kg',
//                             fontSize: AppDimensions.fontXMedium,
//                             fontWeight: AppFontWeights.bold,
//                             color: AppColors.buttonColor,
//                           ),
//                           Spacing.width(8),
//                           Padding(
//                             padding: EdgeInsets.only(top: 7.h),
//                             child: Container(
//                               padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
//                               decoration: BoxDecoration(
//                                 color: AppColors.pinkMagenta,//Colors.green,
//                                 borderRadius: BorderRadius.circular(6.r),
//                               ),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   getSvgImage("carbon.svg"),
//                                   SizedBox(width: 4),
//                                   Text(
//                                     "Low Carbon",
//                                     style: TextStyle(
//                                       color: AppColors.backGroundColor,
//                                       fontSize: 10,
//                                       fontWeight: FontWeight.w500,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           Spacer(),
//                           GestureDetector(
//                             onTap: () {
//                               setState(() {
//                                 controller.isFavorite.value = !controller.isFavorite.value;
//                               });
//                             },
//                             child: Icon(
//                               controller.isFavorite.value ? Icons.favorite : Icons.favorite_outline,
//                               color: controller.isFavorite.value ? AppColors.buttonColor : Colors.grey[600],
//                             ),
//                           ),
//                         ],
//                       ),
//                       Spacing.height(10),
//                       Row(
//                         children: [
//                           getSvgImage("carbon.svg", color: AppColors.pinkMagenta),
//                           Spacing.width(4),
//                           CommonText(
//                             text: 'Carbon Footprint: 3/5 leaves',
//                             // color: AppColors.blueLightGray,
//                             fontSize: AppDimensions.fontMedium,
//                           ),
//                         ],
//                       ),
//                       Spacing.height(8),
//                       Row(
//                         children: [
//                           CommonText(
//                             text: 'Source location:',
//                             fontSize: AppDimensions.fontMedium,
//                           ),
//                           Padding(
//                             padding: EdgeInsets.only(top: 2.h),
//                             child: CommonText(
//                               text: ' Central Asia',
//                               fontSize: AppDimensions.fontMedium,
//                               fontWeight: AppFontWeights.bold,
//                             ),
//                           ),
//                         ],
//                       ),
//                       Spacing.height(4),
//
//                       InkWell(
//                         onTap: () {
//                           Get.to(ProductReviewScreen(reviewType: "Product Review"));
//                         },
//                         child: Row(
//                           children: [
//                             CommonText(
//                               text: 'Product review: ',
//                               color: AppColors.buttonColor,
//                               fontSize: AppDimensions.fontMedium,
//                             ),
//                             Obx(
//                               () {
//                                 return Padding(
//                                   padding: EdgeInsets.only(top: 3.h),
//                                   child: CustomRatingBar(
//                                     currentRating: controller.rating2.value,
//                                     onRatingChanged: (rating) {
//                                       setState(() {
//                                         controller.rating2.value = rating;
//                                       });
//                                     },
//                                     allowHalfRating: true,
//                                     size: 16,
//                                     activeColor: Colors.orange,
//                                   ),
//                                 );
//                               },
//                             ),
//                             SizedBox(width: 4),
//                             Padding(
//                               padding: EdgeInsets.only(top: 2.h),
//                               child: CommonText(
//                                 text: controller.rating2.value.toStringAsFixed(1),
//                                 color: AppColors.buttonColor,
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                             SizedBox(width: 8),
//                             Padding(
//                               padding: EdgeInsets.only(top: 2.h),
//                               child: CommonText(
//                                 text: '260 kg sold',
//                                 color: AppColors.buttonColor,
//                                 fontSize: AppDimensions.fontMedium,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Divider(
//                         color: AppColors.lightGray,
//                       ),
//                       // Description
//                       CommonText(
//                         text:
//                             'White onions tend to be more pungent than brown onions and have white papery skin. They can be used in place of other onions in savoury dishes or finely chopped and served raw in salads and salsas.',
//                         color: AppColors.buttonColor,
//                         fontSize: AppDimensions.fontMedium,
//                       ),
//                       Divider(
//                         color: AppColors.lightGray,
//                       ),
//                       // Description
//                       CommonText(
//                         text:
//                             'White onions tend to be more pungent than brown onions and have white papery skin. They can be used in place of other onions in savoury dishes or finely chopped and served raw in salads and salsas.',
//                         color: AppColors.buttonColor,
//                         fontSize: AppDimensions.fontMedium,
//                       ),
//                     ],
//                   ),
//                 ),
//                 Spacing.height(100),
//               ],
//             ),
//           ),
//           SizedBox(height: MediaQuery.of(context).size.height),
//           Positioned(
//             bottom: 0,
//             left: 0,
//             right: 0,
//             child: Container(
//               color: AppColors.backGroundColor,
//               padding: EdgeInsets.all(12),
//               child: Row(
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         controller.isStar.value = !controller.isStar.value;
//                       });
//                     },
//                     child: Container(
//                       padding: EdgeInsets.all(12.r),
//                       decoration: BoxDecoration(
//                           color: AppColors.backGroundColor,
//                           border: Border.all(color: AppColors.buttonColor),
//                           // borderRadius: BorderRadius.circular(12),
//                           shape: BoxShape.circle),
//                       child: Icon(
//                         controller.isStar.value ? Icons.star : Icons.star_border,
//                         color: AppColors.buttonColor,
//                         size: 30,
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 16),
//                   Expanded(
//                     child: CommonButton(text: 'Add to Bag', onPressed: () {}),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:ege_main_app/customer/controller/products_detail/products_detail_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/products_detail/product_review_screen.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_rating_bar.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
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

  final ProductsDetailController controller = Get.put(ProductsDetailController());


  @override
  void initState() {
    controller.getProductById(widget.productId);
    super.initState();
  }


  @override
  void dispose() {
    controller.pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        showGradient: true,
        title:"" ,
        actions: [],
      ),
      body: Obx(() {
        if (controller.isProductDetailsLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        
        if (controller.getIdByProductData.value == null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text('Product not found', style: TextStyle(fontSize: 18, color: Colors.grey)),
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
                  height: 400.h,
                  child: Stack(
                    children: [
                      PageView.builder(
                        controller: controller.pageController,
                        itemCount: controller.getIdByProductData.value?.images?.length,
                        onPageChanged: (index) {
                          controller.currentPage.value = index;
                        },
                        itemBuilder: (context, index) {
                          return Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Color(0xFFF5F5F5),
                            ),
                            child: Image.network(
                              controller.getIdByProductData.value?.images?[index] ?? '',
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Color(0xFFE8F5E8),
                                  child: Center(
                                    child: Icon(
                                      Icons.eco,
                                      size: 80,
                                      color: Colors.green[300],
                                    ),
                                  ),
                                );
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
                              child: const Icon(Icons.arrow_back,color: AppColors.backGroundColor),
                            ),
                            Spacer(),
                            getSvgImage('share_image.svg',color: AppColors.backGroundColor),
                            const SizedBox(width: 12),
                            getSvgImage('bag.svg',color: AppColors.backGroundColor),
                          ],
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            controller.getIdByProductData.value?.images?.length ?? 0,
                                (index) => Container(
                              width: controller.currentPage.value == index ? 30 : 8,
                              height: 4,
                              margin: EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                color: controller.currentPage.value == index ? AppColors.backGroundColor: Colors.white.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Spacing.height(24),
                Padding(
                  padding: AppDimensions.paddingHorizontalXMedium,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CommonText(
                            text: controller.getIdByProductData.value?.name ?? 'White onions 100kg',
                            fontSize: AppDimensions.fontXMedium -2,
                            fontWeight: AppFontWeights.extraBold,
                            color: AppColors.buttonColor,
                          ),
                          Spacing.width(8),
                          Padding(
                            padding: EdgeInsets.only(top: 7.h),
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                              decoration: BoxDecoration(
                                color: AppColors.pinkMagenta,//Colors.green,
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  getSvgImage("carbon.svg"),
                                  SizedBox(width: 4),
                                  Text(
                                    controller.getIdByProductData.value?.carbonFootprint?.tag ?? "Low Carbon",
                                    style: TextStyle(
                                      color: AppColors.backGroundColor,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Spacer(),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                controller.isFavorite.value = !controller.isFavorite.value;
                              });
                            },
                            child: Icon(
                              controller.isFavorite.value ? Icons.favorite : Icons.favorite_outline,
                              color: controller.isFavorite.value ? AppColors.buttonColor : Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      Spacing.height(10),
                      Row(
                        children: [
                          getSvgImage("carbon.svg", color: AppColors.pinkMagenta),
                          Spacing.width(4),
                          CommonText(
                            text: 'Carbon footprint rating: ${controller.getIdByProductData.value?.carbonFootprint?.rating}% CO2 saved',
                            fontWeight: AppFontWeights.semiBold,
                            // text: 'Carbon Footprint: 3/5 leaves',
                            fontSize: AppDimensions.fontSmall-2,
                            color: AppColors.buttonColor,
                          ),
                        ],
                      ),
                      Spacing.height(8),
                      Row(
                        children: [
                          CommonText(
                            text: 'Source location:',
                            fontSize: AppDimensions.fontSmall,
                            fontWeight: AppFontWeights.medium,
                            color: AppColors.buttonColor,
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 2.h),
                            child: CommonText(
                              text:controller.getIdByProductData.value?.sourceLocation ??"",
                              fontSize: AppDimensions.fontSmall,
                              fontWeight: AppFontWeights.bold,
                              color: AppColors.buttonColor,
                            ),
                          ),
                        ],
                      ),
                      Spacing.height(4),

                      InkWell(
                        onTap: () {
                          Get.to(ProductReviewScreen(reviewType: "Product Review"));
                        },
                        child: Row(
                          children: [
                            CommonText(
                              text: 'Product review: ',
                              fontSize: AppDimensions.fontSmall,
                              fontWeight: AppFontWeights.medium,
                              color: AppColors.buttonColor,
                            ),
                            Obx(
                                  () {
                                return Padding(
                                  padding: EdgeInsets.only(top: 3.h),
                                  child: CustomRatingBar(
                                    currentRating: controller.getIdByProductData.value?.averageRating,
                                    onRatingChanged: (rating) {
                                      setState(() {
                                        controller.rating2.value = rating;
                                      });
                                    },
                                    allowHalfRating: true,
                                    size: 14.sp,
                                    activeColor: Colors.orange,
                                  ),
                                );
                              },
                            ),
                            SizedBox(width: 4),
                            Padding(
                              padding: EdgeInsets.only(top: 2.h),
                              child: CommonText(
                                text: "${controller.getIdByProductData.value?.averageRating}",
                                fontSize: AppDimensions.fontSmall,
                                fontWeight: AppFontWeights.medium,
                                color: AppColors.buttonColor,
                              ),
                            ),
                            SizedBox(width: 8),
                            Padding(
                              padding: EdgeInsets.only(top: 2.h),
                              child: CommonText(
                                text: '${controller.getIdByProductData.value?.soldKg} kg sold',
                                fontSize: AppDimensions.fontSmall,
                                fontWeight: AppFontWeights.medium,
                                color: AppColors.buttonColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Spacing.height(10),
                      Row(
                        children: [
                          CommonText(
                            text: "₹${controller.getIdByProductData.value?.displayPrice}",
                            fontSize: AppDimensions.fontSmall,
                            fontWeight: AppFontWeights.medium,
                            color: AppColors.buttonColor,
                          ),
                          CommonText(
                            text: " MRP ₹${controller.getIdByProductData.value?.mrp}",
                            fontSize: AppDimensions.fontSmall,
                            fontWeight: AppFontWeights.semiBold,
                            color: AppColors.blueLightGray,
                          ),
                          Spacing.width(5),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal:4.w ,vertical:  2.h),
                            decoration: BoxDecoration(
                              color: AppColors.blue,
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            child: CommonText(
                              text: "${controller.getIdByProductData.value?.offer}",
                              fontSize:AppDimensions.fontSmall-6 ,
                              fontWeight: AppFontWeights.extraBold,
                              color: AppColors.backGroundColor,
                            ),
                          ),
                          Spacer(),
                          SizedBox(
                            height: 36,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: controller.getIdByProductData.value?.status == "Available" ?AppColors.pinkMagenta  :AppColors.grayColorWild,
                                padding: EdgeInsets.symmetric(horizontal: 16),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))
                              ),
                              child:  CommonText(
                                text: controller.getIdByProductData.value?.status == "Available" ?"Add to Bag" : "Sold out",
                                fontWeight: FontWeight.w700,
                                color: AppColors.backGroundColor,
                                fontSize:AppDimensions.fontMedium,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Divider(
                        color: AppColors.lightGray,
                      ),
                      // Description
                      CommonText(
                        text:"${controller.getIdByProductData.value?.description}",
                        color: AppColors.buttonColor,
                        fontSize: AppDimensions.fontMedium,
                      ),
                      // Divider(
                      //   color: AppColors.lightGray,
                      // ),
                      // // Description
                      // CommonText(
                      //   text:
                      //   'White onions tend to be more pungent than brown onions and have white papery skin. They can be used in place of other onions in savoury dishes or finely chopped and served raw in salads and salsas.',
                      //   color: AppColors.buttonColor,
                      //   fontSize: AppDimensions.fontMedium,
                      // ),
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
