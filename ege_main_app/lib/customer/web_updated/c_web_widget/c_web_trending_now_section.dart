//
// import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
//
// class TrendingNowSection extends StatelessWidget {
//   final String? titleText;
//   final bool isGridView;
//   final Widget? child;
//
//   TrendingNowSection({super.key, this.titleText, this.isGridView = true,this.child});
//
//   final CWebHomeController cWebHomeController = Get.put(CWebHomeController());
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (ctx, constraints) {
//         final isMobile = constraints.maxWidth <= 600;
//         final isDesktop = constraints.maxWidth > 1024;
//
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildHeader(isMobile, titleText),
//             SizedBox(height: isMobile ? 10.h : 15.h),
//             Obx(() {
//               final products = cWebHomeController.products;
//
//               if (isGridView) {
//                 // Grid View
//                 return GridView.builder(
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   itemCount: products.length,
//                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: isMobile ? 3 : (isDesktop ? 7 : 5),
//                     mainAxisSpacing: isMobile ? 8.h : 10.h,
//                     crossAxisSpacing: isMobile ? 8.w : 10.w,
//                     childAspectRatio: isMobile ? 0.65 : (isDesktop ? 0.71 : 0.7),
//                   ),
//                   itemBuilder: (context, index) {
//                     return ProductCard(product: products[index], isShowCarbonProduct: true, isMobile: isMobile);
//                   },
//                 );
//               } else {
//                 // Horizontal List View
//                 return SizedBox(
//                   height: isMobile ? Get.width * 0.45 : Get.height * 0.35, // Adjust height as needed
//                   child: ListView.separated(
//                     scrollDirection: Axis.horizontal,
//                     itemCount: products.length,
//                     separatorBuilder: (context, index) => SizedBox(width: 12.w),
//                     itemBuilder: (context, index) {
//                       return SizedBox(
//                         width: isMobile ? Get.width * 0.35 : Get.width * 0.2, // width of each card
//                         child: ProductCard(product: products[index], isShowCarbonProduct: true, isMobile: isMobile),
//                       );
//                     },
//                   ),
//                 );
//               }
//             }),
//           ],
//         );
//       },
//     );
//   }
//
//   Widget _buildHeader(bool isMobile, String? titleText) {
//     return isMobile
//         ? Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         CommonText(
//           text: titleText ?? "",
//           fontSize: 14.sp,
//           fontWeight: AppFontWeights.extraBold,
//           color: AppColors.buttonColor,
//         ),
//         child ?? CommonText(
//           text: "See All",
//           fontSize: 12.sp,
//           fontWeight: AppFontWeights.semiBold,
//           color: AppColors.blueLightGray,
//           decoration: TextDecoration.underline,
//         ),
//       ],
//     )
//         : Row(
//       children: [
//         CommonText(
//           text: titleText ?? "Trending Right Now",
//           fontSize: AppDimensions.fontXLarge,
//           fontWeight: AppFontWeights.semiBold,
//           color: AppColors.buttonColor,
//         ),
//         SizedBox(width: Get.width * 0.05),
//         Expanded(
//           child: Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
//         ),
//         Spacing.width(10),
//         ArrowButton(icon: Icons.arrow_back_ios_new, color: AppColors.darkGray),
//         Spacing.width(10),
//         ArrowButton(icon: Icons.arrow_forward_ios, color: AppColors.buttonColor),
//       ],
//     );
//   }
// }
//
// class ProductCard extends StatelessWidget {
//   final Map<String, String> product;
//   final bool? isShowCarbonProduct;
//   final bool? isMobile;
//
//   const ProductCard({super.key, required this.product, this.isShowCarbonProduct = false, this.isMobile = false});
//
//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<CWebHomeController>();
//     final imageHeight = isMobile! ? Get.width * 0.3 : Get.height * 0.25;
//
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12.r),
//         color: AppColors.backGroundColor,
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Stack(
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(12.r),
//                 child: Image.network(
//                   product['image'] ?? "",
//                   height: imageHeight,
//                   width: double.infinity,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               Positioned(top: 0, left: 0, child: _offerTag()),
//               Positioned(
//                 top: 8.h,
//                 right: 8.w,
//                 child: Obx(() {
//                   final isFav = controller.isFavorite(product['name'] ?? "");
//                   return InkWell(
//                     onTap: () => controller.toggleFavorite(product['name'] ?? ""),
//                     child: Icon(
//                       isFav ? Icons.favorite : Icons.favorite_border,
//                       color: isFav ? AppColors.pinkMagenta : AppColors.darkGray,
//                       size: isMobile! ? 16.sp : 20.sp,
//                     ),
//                   );
//                 }),
//               ),
//               if (isShowCarbonProduct! && !isMobile!)
//                 Positioned(
//                   bottom: isMobile! ? 50.h : 60.h,
//                   left: 20.w,
//                   right: 20.w,
//                   child: _lowCarbonBadge(),
//                 ),
//               Positioned(
//                 bottom: 12.h,
//                 left: 12.w,
//                 right: 12.w,
//                 child: _addToBagButton(),
//               ),
//             ],
//           ),
//           Padding(
//             padding: EdgeInsets.all(isMobile! ? 4.w : 8.w),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                Row(
//                       children: [
//                         Expanded(
//                           child: CommonText(
//                             text: product['name'] ?? "",
//                             fontSize: (isMobile ?? false) ? AppDimensions.fontSmall-6 : AppDimensions.fontMedium,
//                             fontWeight: AppFontWeights.extraBold,
//                             color: AppColors.buttonColor,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ),
//                         Spacing.width(4),
//                         getSvgImage("carbon.svg", color: AppColors.darkGreen),
//                         Spacer(),
//                         CommonText(
//                           text: product['weight'] ?? "",
//                           fontSize: (isMobile ?? false) ? AppDimensions.fontSmall-6 : AppDimensions.fontMedium,
//                           fontWeight: AppFontWeights.extraBold,
//                           color: AppColors.buttonColor,
//                         ),
//                       ],
//                     ),
//                 SizedBox(height: (isMobile ?? false)? 0.w :4.h),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Row(
//                         children: [
//                           CommonText(
//                             text: product['price'] ?? "",
//                             fontSize: (isMobile ?? false) ? AppDimensions.fontSmall-6 : AppDimensions.fontSmall,
//                             fontWeight: AppFontWeights.bold,
//                             color: AppColors.buttonColor,
//                           ),
//                            Spacing.width((isMobile ?? false) ? 0 : 4),
//                           Flexible(
//                             child: CommonText(
//                               text: "MRP ${product['mrp'] ?? ""}",
//                               fontSize: (isMobile ?? false) ? AppDimensions.fontSmall-8 : AppDimensions.fontSmall,
//                               fontWeight: AppFontWeights.medium,
//                               color: AppColors.buttonColor,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     Container(
//                       padding: EdgeInsets.symmetric(horizontal: (isMobile ?? false) ? 4.w : 6.w, vertical: (isMobile ?? false) ? 2.h :4.h),
//                       decoration: BoxDecoration(
//                         color: AppColors.blue,
//                         borderRadius: BorderRadius.circular(4.r),
//                       ),
//                       child: CommonText(
//                         text: product['discount'] ?? "",
//                         fontSize: (isMobile ?? false) ? AppDimensions.fontSmall-6 : AppDimensions.fontSmall - 2,
//                         fontWeight: AppFontWeights.extraBold,
//                         color: AppColors.backGroundColor,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _addToBagButton() {
//     return Container(
//       padding: EdgeInsets.symmetric(vertical: 6.h),
//       decoration: BoxDecoration(
//         color: AppColors.blue,
//         borderRadius: BorderRadius.circular(20.r),
//       ),
//       child: Center(
//         child: CommonText(
//           text: "Add to Bag",
//           fontSize: isMobile! ? 10.sp : AppDimensions.fontSmall,
//           fontWeight: AppFontWeights.bold,
//           color: AppColors.backGroundColor,
//         ),
//       ),
//     );
//   }
//
//   Widget _lowCarbonBadge() {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
//       decoration: BoxDecoration(
//         color: AppColors.darkGreen,
//         borderRadius: BorderRadius.circular(20.r),
//         gradient: LinearGradient(colors: [Color(0xFF009F51), Color(0xFF006031)]),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           getSvgImage("carbon.svg", color: AppColors.backGroundColor, height: isMobile! ? 14.h : 18.h, width: isMobile! ? 14.w : 18.w),
//           Spacing.width(2),
//           CommonText(
//             text: "Low Carbon Product",
//             fontSize: isMobile! ? 8.sp : AppDimensions.fontSmall - 3,
//             fontWeight: AppFontWeights.semiBold,
//             color: AppColors.backGroundColor,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _offerTag() {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.only(bottomRight: Radius.circular(12.r), topLeft: Radius.circular(12.r)),
//         gradient: LinearGradient(colors: [Color(0xFF009F51), Color(0xFF006031)]),
//       ),
//       child: CommonText(
//         text: product['offer'] ?? "",
//         fontSize: isMobile! ? 8.sp : AppDimensions.fontSmall,
//         fontWeight: AppFontWeights.extraBold,
//         color: AppColors.backGroundColor,
//       ),
//     );
//   }
// }
//
// class ShopNowCard extends StatelessWidget {
//   final bool isMobile;
//   const ShopNowCard({super.key, this.isMobile = true});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12.r),
//         color: AppColors.backGroundColor,
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.shopping_bag_outlined, size: isMobile ? Get.width * 0.12 : Get.width * 0.08, color: Colors.pinkAccent),
//           SizedBox(height: 12.h),
//           Text(
//             "More than you expect…",
//             textAlign: TextAlign.center,
//             style: TextStyle(fontSize: isMobile ? 12.sp : 14.sp, fontWeight: FontWeight.w500),
//           ),
//           SizedBox(height: 16.h),
//           Container(
//             padding: EdgeInsets.symmetric(horizontal: isMobile ? 16.w : 20.w, vertical: isMobile ? 8.h : 10.h),
//             decoration: BoxDecoration(
//               color: Colors.green,
//               borderRadius: BorderRadius.circular(8.r),
//             ),
//             child: Text(
//               "Shop Now →",
//               style: TextStyle(color: AppColors.backGroundColor, fontSize: isMobile ? 10.sp : 14.sp),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class ArrowButton extends StatelessWidget {
//   final IconData icon;
//   final Color color;
//   const ArrowButton({super.key, required this.icon, required this.color});
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {},
//       child: Container(
//         padding: EdgeInsets.all(AppDimensions.paddingSmall - 2),
//         decoration: BoxDecoration(
//           border: Border.all(color: color),
//           borderRadius: BorderRadius.circular(8.r),
//         ),
//         child: Icon(icon, size: 22.r, color: color),
//       ),
//     );
//   }
// }
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';

class TrendingNowSection extends StatelessWidget {
  final String? titleText;
  final bool isGridView;
  final bool? isCarbonView;
  final bool? isHeader;

  TrendingNowSection({super.key, this.titleText, this.isGridView = true, this.isCarbonView, this.isHeader=true});

  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (ctx, constraints) {
        final isMobile = constraints.maxWidth <= 600;
        final isDesktop = constraints.maxWidth > 1024;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if(isHeader!)
              _buildHeader(isMobile, titleText),
            SizedBox(height: isMobile ? 10.h : 15.h),
            Obx(() {
              final products = cWebHomeController.products;

              if (isGridView) {
                // Grid View
                final products = cWebHomeController.products;
                final showPromoAtEnd = true; // set as needed
                final totalCount = showPromoAtEnd ? products.length + 1 : products.length;

                final itemHeight = isMobile ? 300.0 : (isDesktop ? 340.0 : 320.0);

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: totalCount,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isMobile ? 3 : (isDesktop ? 7 : 5),
                    mainAxisExtent: itemHeight,
                    mainAxisSpacing: isMobile ? 8.h : 12.h,
                    crossAxisSpacing: isMobile ? 8.w : 12.w,
                  ),
                  itemBuilder: (context, index) {
                    if (showPromoAtEnd && index == products.length) {
                      return ShopNowCard(isMobile: isMobile); // same height because of mainAxisExtent
                    }
                    return ProductCard(
                      product: products[index],
                      isShowCarbonProduct: isCarbonView,
                      isMobile: isMobile,
                    );
                  },
                );
              } else {
                // Horizontal List View
                return SizedBox(
                  height: isMobile ? Get.width * 0.45 : Get.height * 0.35, // Adjust height as needed
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: products.length,
                    separatorBuilder: (context, index) => SizedBox(width: 12.w),
                    itemBuilder: (context, index) {
                      return SizedBox(
                        width: isMobile ? Get.width * 0.35 : Get.width * 0.1, // width of each card
                        child: ProductCard(product: products[index], isShowCarbonProduct: isCarbonView, isMobile: isMobile,),
                      );
                    },
                  ),
                );
              }
            }),
          ],
        );
      },
    );
  }

  Widget _buildHeader(bool isMobile, String? titleText) {
    return isMobile
        ? Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CommonText(
          text: titleText ?? "",
          fontSize: 10.sp,
          fontWeight: AppFontWeights.extraBold,
          color: AppColors.buttonColor,
        ),
        CommonText(
          text: "See All",
          fontSize: 12.sp,
          fontWeight: AppFontWeights.semiBold,
          color: AppColors.blueLightGray,
          decoration: TextDecoration.underline,
        ),
      ],
    )
        : Row(
      children: [
        CommonText(
          text: titleText ??"",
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
  final bool? isMobile;

  const ProductCard({super.key, required this.product, this.isShowCarbonProduct = false, this.isMobile,});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CWebHomeController>();
    final imageHeight = isMobile! ? Get.width * 0.3 : Get.height * 0.18;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: AppColors.backGroundColor,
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
                    product['image'] ?? "",
                    height: imageHeight,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(top: 0, left: 0, child: _offerTag()),
                Positioned(
                  top: 8.h,
                  right: 8.w,
                  child: Obx(() {
                    final isFav = controller.isFavorite(product['name'] ?? "");
                    return InkWell(
                      onTap: () => controller.toggleFavorite(product['name'] ?? ""),
                      child: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: isFav ? AppColors.pinkMagenta : AppColors.darkGray,
                        size: isMobile! ? 16.sp : 20.sp,
                      ),
                    );
                  }),
                ),
                // if(isCarbonView??false)
                if (isShowCarbonProduct??false && !isMobile!)
                  Positioned(
                    bottom: isMobile! ? 50.h : 60.h,
                    left: 20.w,
                    right: 20.w,
                    child: _lowCarbonBadge(),
                  ),
                Positioned(
                  bottom: 12.h,
                  left: 12.w,
                  right: 12.w,
                  child: _addToBagButton(),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(isMobile! ? 4.w : 8.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: CommonText(
                          text: product['name'] ?? "",
                          fontSize: (isMobile ?? false) ? AppDimensions.fontSmall-6 : AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.extraBold,
                          color: AppColors.buttonColor,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Spacing.width(4),
                      getSvgImage("carbon.svg", color: AppColors.darkGreen),
                      Spacer(),
                      CommonText(
                        text: product['weight'] ?? "",
                        fontSize: (isMobile ?? false) ? AppDimensions.fontSmall-6 : AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.extraBold,
                        color: AppColors.buttonColor,
                      ),
                    ],
                  ),
                  SizedBox(height: (isMobile ?? false)? 0.w :4.h),
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            CommonText(
                              text: product['price'] ?? "",
                              fontSize: (isMobile ?? false) ? AppDimensions.fontSmall-6 : AppDimensions.fontSmall,
                              fontWeight: AppFontWeights.bold,
                              color: AppColors.buttonColor,
                            ),
                            Spacing.width((isMobile ?? false) ? 0 : 4),
                            Flexible(
                              child: CommonText(
                                text: "MRP ${product['mrp'] ?? ""}",
                                fontSize: (isMobile ?? false) ? AppDimensions.fontSmall-8 : AppDimensions.fontSmall,
                                fontWeight: AppFontWeights.medium,
                                color: AppColors.buttonColor,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: (isMobile ?? false) ? 4.w : 6.w, vertical: (isMobile ?? false) ? 2.h :4.h),
                        decoration: BoxDecoration(
                          color: AppColors.blue,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        child: CommonText(
                          text: product['discount'] ?? "",
                          fontSize: (isMobile ?? false) ? AppDimensions.fontSmall-6 : AppDimensions.fontSmall - 2,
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
    );
  }

  Widget _addToBagButton() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      decoration: BoxDecoration(
        color: AppColors.blue,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Center(
        child: CommonText(
          text: "Add to Bag",
          fontSize: isMobile! ? 10.sp : AppDimensions.fontNenoSmall,
          fontWeight: AppFontWeights.bold,
          color: AppColors.backGroundColor,
        ),
      ),
    );
  }

  Widget _lowCarbonBadge() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppColors.darkGreen,
        borderRadius: BorderRadius.circular(20.r),
        gradient: LinearGradient(colors: [Color(0xFF009F51), Color(0xFF006031)]),
      ),
      child: Row(mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          getSvgImage("carbon.svg", color: AppColors.backGroundColor, height: isMobile! ? 14.h : 18.h, width: isMobile! ? 14.w : 18.w),
          Spacing.width(2),
          CommonText(
            text: "Low Carbon Product",
            fontSize: isMobile! ? 5.sp : AppDimensions.fontSmall - 4,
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
        fontSize: isMobile! ? 8.sp : AppDimensions.fontSmall,
        fontWeight: AppFontWeights.extraBold,
        color: AppColors.backGroundColor,
      ),
    );
  }
}

class ShopNowCard extends StatelessWidget {
  final bool isMobile;
  const ShopNowCard({super.key, this.isMobile = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: AppColors.backGroundColor,
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_bag_outlined, size: isMobile ? Get.width * 0.12 : Get.width * 0.08, color: Colors.pinkAccent),
          SizedBox(height: 12.h),
          Text(
            "More than you expect…",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: isMobile ? 12.sp : 14.sp, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 16.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 16.w : 20.w, vertical: isMobile ? 8.h : 10.h),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              "Shop Now →",
              style: TextStyle(color: AppColors.backGroundColor, fontSize: isMobile ? 10.sp : 14.sp),
            ),
          ),
        ],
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