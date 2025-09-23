// import 'dart:async';
// import 'dart:ui';
//
// import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
// import 'package:ege_main_app/customer/controller/home/home_controller.dart';
// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/customer/widgets/common_product_card.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/recommended_product_card.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_switch/flutter_switch.dart';
// import 'package:get/get.dart';
//
// class CHomeScreen extends StatefulWidget {
//   const CHomeScreen({super.key});
//
//   @override
//   State<CHomeScreen> createState() => _CHomeScreenState();
// }
//
// class _CHomeScreenState extends State<CHomeScreen> {
//   final HomeController homeController = Get.put(HomeController());
//   final CartController cartController = Get.put(CartController());
//   RxBool rxValue = false.obs;
//
//   @override
//   void initState() {
//     super.initState();
//     homeController.initData();
//     homeController.updateTime();
//     homeController.timer = Timer.periodic(const Duration(seconds: 1), (timer) => homeController.updateTime());
//   }
//
//   @override
//   void dispose() {
//     homeController.timer.cancel();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backGroundColor,
//       appBar: CommonAppBar(
//         leading: Padding(
//           padding: EdgeInsets.only(left: 15.0.w),
//           child: getSvgImage(
//             "app_bar_logo.svg",
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             CommonButton(
//                 width: double.infinity,
//                 text: 'Availability "ON"',
//                 rightIcon: Padding(
//                   padding: EdgeInsets.only(left: 90.w),
//                   child: Obx(() => FlutterSwitch(
//                     value: rxValue.value,
//                     onToggle: (val) => rxValue.value = val,
//                     activeColor: AppColors.pinkMagenta,
//                     inactiveColor: AppColors.lightGray,
//                     toggleColor: AppColors.backGroundColor,
//                     width: 44.0.w,
//                     height: 24.0.h,
//                     toggleSize: 24.0,
//                     borderRadius: 30.0,
//                     padding: 2.0,
//                     showOnOff: false,
//                   )),
//                 ),
//                 onPressed: () {}),
//             Padding(
//               padding: AppDimensions.paddingAllMedium,
//               child: Container(
//                 decoration: BoxDecoration(
//                   // color: Colors.grey[100],
//                   border: Border.all(color: AppColors.lightGray),
//                   borderRadius: BorderRadius.circular(30.r),
//                 ),
//                 child: TextField(
//                   controller: homeController.searchController,
//                   focusNode: homeController.searchFocusNode,
//                   decoration: InputDecoration(
//                     hintText: 'Search',
//                     hintStyle: TextStyle(
//                       color: Colors.grey[500],
//                       fontSize: 16,
//                     ),
//                     prefixIcon: Icon(
//                       Icons.search,
//                       color: Colors.grey[600],
//                     ),
//                     // suffixIcon: favoriteController.showClearButton.value
//                     //     ? IconButton(
//                     //   icon: Icon(
//                     //     Icons.close,
//                     //     color: Colors.grey[600],
//                     //     size: 20,
//                     //   ),
//                     //   onPressed: searchController.clearSearch,
//                     // )
//                     //     : SizedBox(),
//                     border: InputBorder.none,
//                     contentPadding: const EdgeInsets.symmetric(
//                       horizontal: 16,
//                       vertical: 12,
//                     ),
//                   ),
//                   // onSubmitted: favoriteController.onSearchSubmitted,
//                   textInputAction: TextInputAction.search,
//                 ),
//               ),
//             ),
//             // Spacing.height(10),
//             RewardVoucherCard(),
//             Spacing.height(24),
//             Padding(
//               padding: AppDimensions.paddingHorizontalLarge,
//               child: Column(
//                 children: [
//                   // getAssetImage("home_banner.png"),
//                   // Spacing.height(20),
//                   Container(
//                       height: 170.h,
//                       width: double.infinity,
//                       child: Stack(children: [
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(16.r),
//                           child: Image.asset(
//                             "assets/images/carbon.jpg",
//                             fit: BoxFit.cover,
//                             height: 170.h,
//                             width: double.infinity,
//                           ),
//                         ),
//                         Container(
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(16.r),
//                             gradient: LinearGradient(
//                               colors: [
//                                 Color(0xFFDB1273).withOpacity(0.9),
//                                 Color(0xFFD60F73).withOpacity(0.6),
//                                 Color(0xFFD82F63).withOpacity(0.6),
//                                 Color(0xFFF8BBD0).withOpacity(0.5),
//                                 Color(0xFF871B40).withOpacity(0.0),
//                                 // Color(0xFF871B40).withOpacity(0.0),
//                               ],
//                               begin: Alignment.centerLeft,
//                               end: Alignment.centerRight,
//                             ),
//                           ),
//                         ),
//                         Padding(
//                             padding: EdgeInsets.all(14.r),
//                             child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   CommonText(
//                                     text: "Save planet".tr,
//                                     color: AppColors.backGroundColor,
//                                     fontSize: AppDimensions.fontSmall,
//                                     fontWeight: AppFontWeights.medium,
//                                   ),
//                                   Spacing.height(4),
//                                   CommonText(
//                                     text: "Order carbon\nimpacted products".tr,
//                                     color: AppColors.backGroundColor,
//                                     fontSize: AppDimensions.fontXMedium + 2,
//                                     fontWeight: AppFontWeights.bold,
//                                   ),
//                                   Spacing.height(10),
//                                   CommonButton(
//                                       height: 40.h,
//                                       textColor: AppColors.backGroundColor,
//                                       borderRadiusGeometry:
//                                           BorderRadius.circular(30.r),
//                                       padding: EdgeInsets.symmetric(
//                                           horizontal:
//                                               AppDimensions.paddingXMedium),
//                                       backgroundColor: AppColors.buttonColor,
//                                       fontSize: 10.sp,
//                                       text: 'Save CO₂',
//                                       onPressed: () {
//                                         // Get.back();
//                                         Get.to(BestSellersScreen());
//                                       }),
//                                 ]))
//                       ])),
//
//                   Spacing.height(18),
//                   Row(
//                     children: [
//                       Row(
//                         children: [
//                           CommonText(
//                             text: 'Flash Sale',
//                             fontSize: AppDimensions.fontXMedium,
//                             fontWeight: FontWeight.bold,
//                           ),
//                           SizedBox(width: 8),
//                           Container(
//                             padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
//                             decoration: BoxDecoration(
//                               color: AppColors.buttonColor,
//                               borderRadius: BorderRadius.circular(24),
//                             ),
//                             child: Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 Icon(Icons.access_time,
//                                     size: 20, color: AppColors.darkOrange),
//                                 SizedBox(width: 4),
//                                 Obx(
//                                   () {
//                                     return CommonText(
//                                       text: homeController.currentTime.value,
//                                       fontSize: AppDimensions.fontSmall,
//                                       color: AppColors.darkOrange,
//                                       fontWeight: AppFontWeights.bold,
//                                     );
//                                   },
//                                 ),
//                               ],
//                             ),
//                           )
//                         ],
//                       ),
//                       Spacer(),
//                       homeController.categoryList.length > 2
//                           ? GestureDetector(
//                               onTap: () {},
//                               child: CommonText(
//                                 text: "See All",
//                                 fontSize: AppDimensions.fontMedium,
//                                 fontWeight: FontWeight.bold,
//                                 color: AppColors.blueLightGray,
//                               ),
//                             )
//                           : SizedBox(),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Spacing.height(20),
//             Obx(
//               () => homeController.isProductLoading.value &&
//                       homeController.productList.isEmpty
//                   ? SizedBox()
//                   : SingleChildScrollView(
//                       scrollDirection: Axis.horizontal,
//                       child: Padding(
//                         padding: AppDimensions.paddingLeftLarge,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: List.generate(
//                             homeController.productList.length,
//                             (index) => ProductCard(
//                               product: homeController.productList[index],
//                               addToCartToggle: (p0) {
//                                 print("product id => ${p0.id}");
//
//                                 cartController.postCartData(
//                                   productId: p0.id ?? "",
//                                   quantity: 1,
//                                 );
//
//                                 // cartController.putCartData(
//                                 //   p0.id ?? "",
//                                 //   p0.id!,
//                                 //   1,
//                                 // );
//                               },
//                               onFavoriteToggle: (product) {
//                                 // Handle favorite toggle - you can add your logic here
//                                 // print(
//                                 //     'Product ${product.name} favorite status: ${product.isFavorite}');
//                                 //
//                                 // // Example: Save to favorites list, call API, etc.
//                                 // if (product.isFavorite) {
//                                 //   // Add to favorites
//                                 //   homeController.addToFavorites(product);
//                                 // } else {
//                                 //   // Remove from favorites
//                                 //   homeController.removeFromFavorites(product);
//                                 // }
//                               },
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//             ),
//             Spacing.height(25),
//             Obx(
//               () => homeController.isLoading.value &&
//                       homeController.categoryList.isEmpty
//                   ? SizedBox()
//                   : Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Padding(
//                           padding: AppDimensions.paddingHorizontalLarge,
//                           child: Row(
//                             children: [
//                               CommonText(
//                                 text: 'Categories',
//                                 fontSize: AppDimensions.fontXMedium,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               Spacer(),
//                               homeController.categoryList.length > 5
//                                   ? CommonText(
//                                       text: "See All",
//                                       fontSize: AppDimensions.fontMedium,
//                                       fontWeight: FontWeight.bold,
//                                       color: AppColors.blueLightGray,
//                                     )
//                                   : SizedBox(),
//                             ],
//                           ),
//                         ),
//                         Spacing.height(20),
//                         SizedBox(
//                           height: 95.h,
//                           child: ListView.separated(
//                             padding: AppDimensions.paddingLeftLarge,
//                             scrollDirection: Axis.horizontal,
//                             itemCount: homeController.categoryList.length,
//                             separatorBuilder: (context, index) =>
//                                 Spacing.width(25),
//                             itemBuilder: (context, index) {
//                               final category =
//                                   homeController.categoryList[index];
//                               return Column(
//                                 children: [
//                                   CircleAvatar(
//                                     radius: 33.r,
//                                     backgroundColor: Color(0xffF8FAFC),
//                                     child: getSvgImage("sprouts.svg"),
//                                   ),
//                                   Spacing.height(6),
//                                   CommonText(
//                                     text: category.name ?? "",
//                                     fontSize: AppDimensions.fontSmall,
//                                     fontWeight: AppFontWeights.bold,
//                                   )
//                                 ],
//                               );
//                             },
//                           ),
//                         ),
//                         Spacing.height(25),
//                       ],
//                     ),
//             ),
//             Padding(
//               padding: AppDimensions.paddingHorizontalLarge,
//               child: Row(
//                 children: [
//                   CommonText(
//                     text: 'Recommended',
//                     fontSize: AppDimensions.fontXMedium,
//                     fontWeight: FontWeight.bold,
//                   ),
//                   Spacer(),
//                   getSvgImage("more.svg"),
//                 ],
//               ),
//             ),
//             Spacing.height(5),
//             Padding(
//               padding: AppDimensions.paddingAllLarge,
//               child: GridView.builder(
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   crossAxisSpacing: 25.w,
//                   mainAxisSpacing: 25.h,
//                   childAspectRatio: 0.62,
//                 ),
//                 itemCount: homeController.productList.length,
//                 itemBuilder: (context, index) {
//                   return RecommendedProductCard(
//                     product: homeController.productList[index],
//                     onFavoriteToggle: () {
//                       // setState(() {
//                       //   homeController.products[index].isFavorite =
//                       //   !homeController.products[index].isFavorite;
//                       // });
//                     },
//                   );
//                 },
//               ),
//             ),
//             // Padding(
//             //   padding: AppDimensions.paddingAllLarge,
//             //   child: GridView.builder(
//             //     shrinkWrap: true,
//             //     physics: NeverScrollableScrollPhysics(),
//             //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//             //       crossAxisCount: 2,
//             //       crossAxisSpacing: 25.w,
//             //       mainAxisSpacing: 25.h,
//             //       childAspectRatio: 0.63,
//             //     ),
//             //     itemCount: homeController.productList.length,
//             //     itemBuilder: (context, index) {
//             //       return RecommendedProductCard(
//             //         product: homeController.products[index],
//             //         onFavoriteToggle: () {
//             //           setState(() {
//             //             homeController.products[index].isFavorite =
//             //                 !homeController.products[index].isFavorite;
//             //           });
//             //         },
//             //       );
//             //     },
//             //   ),
//             // ),
//             Spacing.height(20),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class RewardVoucherCard extends StatelessWidget {
//   const RewardVoucherCard({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 12.w),
//       decoration: BoxDecoration(
//           color: AppColors.backGroundColor,
//           borderRadius: BorderRadius.circular(40.r),
//           boxShadow: [
//             BoxShadow(
//                 color: Colors.grey.withOpacity(0.2),
//                 blurRadius: 10.r,
//                 offset: Offset(0, 4))
//           ]),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Expanded(
//             child: Container(
//               padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 10.h),
//               child: Row(
//                 children: [
//                   CircleAvatar(
//                     radius: 20.r,
//                     backgroundColor: AppColors.grayDarkColor,
//                     child: Icon(Icons.wallet, color: AppColors.backGroundColor),
//                   ),
//                   Spacing.width(10),
//                   Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         CommonText(
//                             text: "Carbon Reward",
//                             color: AppColors.buttonColor,
//                             fontSize: AppDimensions.fontSmall - 3,
//                             fontWeight: AppFontWeights.medium),
//                         Spacing.height(4),
//                         CommonText(
//                             text: "Carbon Reward",
//                             color: AppColors.buttonColor,
//                             fontSize: AppDimensions.fontSmall - 1,
//                             fontWeight: AppFontWeights.bold)
//                       ])
//                 ],
//               ),
//             ),
//           ),
//           Container(height: 30.h, width: 1.w, color: AppColors.buttonColor),
//           Spacing.width(8),
//           Expanded(
//             child: Container(
//               padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 10.h),
//               child: Row(
//                 children: [
//                   CircleAvatar(
//                     radius: 20.r,
//                     backgroundColor: AppColors.grayDarkColor,
//                     child: Icon(Icons.confirmation_num,
//                         color: AppColors.backGroundColor),
//                   ),
//                   Spacing.width(10),
//                   Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         CommonText(
//                             text: "Vouchers",
//                             color: AppColors.buttonColor,
//                             fontSize: AppDimensions.fontSmall - 3,
//                             fontWeight: AppFontWeights.medium),
//                         Spacing.height(4),
//                         CommonText(
//                             text: "234",
//                             color: AppColors.buttonColor,
//                             fontSize: AppDimensions.fontSmall - 1,
//                             fontWeight: AppFontWeights.bold)
//                       ])
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
//
// class BestSellersScreen extends StatelessWidget {
//   final List<CategoryModel> categories = [
//     CategoryModel("Fresh Vegetables", ["veg1.png", "veg2.png", "veg3.png", "veg4.png"]),
//     CategoryModel("Mangoes & Melons", ["mango1.png", "mango2.png", "mango3.png", "mango4.png"]),
//     CategoryModel("Fresh Fruits", ["fruit1.png", "fruit2.png", "fruit3.png", "fruit4.png"]),
//     CategoryModel("Cuts & Sprouts", ["cut1.png", "cut2.png", "cut3.png", "cut4.png"]),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backGroundColor,
//       bottomNavigationBar: _buildBottomNavBar(),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Title Row
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'Bestsellers',
//                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                   ),
//                   Text(
//                     'See All',
//                     style: TextStyle(color: Colors.blue, fontSize: 14),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 20),
//               // Grid View
//               Expanded(
//                 child: GridView.builder(
//                   itemCount: categories.length,
//                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     childAspectRatio: 0.85,
//                     crossAxisSpacing: 15,
//                     mainAxisSpacing: 15,
//                   ),
//                   itemBuilder: (context, index) {
//                     final cat = categories[index];
//                     return _buildCategoryCard(cat);
//                   },
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCategoryCard(CategoryModel category) {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(16),
//         color: AppColors.backGroundColor,
//         boxShadow: [
//           BoxShadow(color: Colors.grey.shade200, blurRadius: 6, spreadRadius: 2)
//         ],
//       ),
//       padding: EdgeInsets.all(10),
//       child: Column(
//         children: [
//           Expanded(
//             child: GridView.builder(
//               physics: NeverScrollableScrollPhysics(),
//               padding: EdgeInsets.zero,
//               itemCount: category.images.length > 4 ? 4 : category.images.length,
//               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 mainAxisSpacing: 6,
//                 crossAxisSpacing: 6,
//               ),
//               itemBuilder: (context, i) => ClipRRect(
//                 borderRadius: BorderRadius.circular(8),
//                 child: Image.network(
//                   "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQW357WkqIvNWu2t-VUu6gnDufxz7wIk37afA&s",
//                   // "assets/images/${category.images[i]}",
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(height: 8),
//           Text(
//             category.title,
//             style: TextStyle(fontWeight: FontWeight.bold),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildBottomNavBar() {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//       decoration: BoxDecoration(
//         color: Color(0xFFFEEFF6),
//         borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           _buildNavItem(Icons.home, "Home", true),
//           _buildNavItem(Icons.search, "Search", false),
//           _buildNavItem(Icons.dashboard_customize, "Category", false),
//           _buildNavItem(Icons.subscriptions, "Subscription", false),
//           _buildNavItem(Icons.favorite_border, "Wishlist", false),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildNavItem(IconData icon, String label, bool selected) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Icon(icon, color: selected ? Colors.pink : Colors.grey),
//         SizedBox(height: 4),
//         Text(
//           label,
//           style: TextStyle(
//             color: selected ? Colors.pink : Colors.grey,
//             fontSize: 12,
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// class CategoryModel {
//   final String title;
//   final List<String> images;
//
//   CategoryModel(this.title, this.images);
// }
import 'dart:async';
import 'dart:ui';

import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/home/home_controller.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/farmer/background_container_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_product_card.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/recommended_product_card.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';

class CHomeScreen extends StatefulWidget {
  const CHomeScreen({super.key});

  @override
  State<CHomeScreen> createState() => _CHomeScreenState();
}

class _CHomeScreenState extends State<CHomeScreen> {
  final HomeController homeController = Get.put(HomeController());
  final CartController cartController = Get.put(CartController());
  RxBool rxValue = false.obs;

  @override
  void initState() {
    super.initState();
    homeController.initData();
    homeController.updateTime();
    homeController.timer = Timer.periodic(const Duration(seconds: 1), (timer) => homeController.updateTime());
  }

  @override
  void dispose() {
    homeController.timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: BackgroundContainer(
        child: SingleChildScrollView(
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20.r,
                      backgroundColor: AppColors.grayDarkColor,
                      child: Icon(Icons.wallet, color: AppColors.backGroundColor),
                    ),
                  ],
                ),
                CommonButton(
                    width: double.infinity,
                    text: 'Availability "ON"',
                    rightIcon: Padding(
                      padding: EdgeInsets.only(left: 90.w),
                      child: Obx(() => FlutterSwitch(
                        value: rxValue.value,
                        onToggle: (val) => rxValue.value = val,
                        activeColor: AppColors.pinkMagenta,
                        inactiveColor: AppColors.lightGray,
                        toggleColor: AppColors.backGroundColor,
                        width: 44.0.w,
                        height: 24.0.h,
                        toggleSize: 24.0,
                        borderRadius: 30.0,
                        padding: 2.0,
                        showOnOff: false,
                      )),
                    ),
                    onPressed: () {}),
                Padding(
                  padding: AppDimensions.paddingAllMedium,
                  child: Container(
                    decoration: BoxDecoration(
                      // color: Colors.grey[100],
                      border: Border.all(color: AppColors.lightGray),
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    child: TextField(
                      controller: homeController.searchController,
                      focusNode: homeController.searchFocusNode,
                      decoration: InputDecoration(
                        hintText: 'Search',
                        hintStyle: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 16,
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.grey[600],
                        ),
                        // suffixIcon: favoriteController.showClearButton.value
                        //     ? IconButton(
                        //   icon: Icon(
                        //     Icons.close,
                        //     color: Colors.grey[600],
                        //     size: 20,
                        //   ),
                        //   onPressed: searchController.clearSearch,
                        // )
                        //     : SizedBox(),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                      // onSubmitted: favoriteController.onSearchSubmitted,
                      textInputAction: TextInputAction.search,
                    ),
                  ),
                ),
                // Spacing.height(10),
                RewardVoucherCard(),
                Spacing.height(24),
                Padding(
                  padding: AppDimensions.paddingHorizontalLarge,
                  child: Column(
                    children: [
                      // getAssetImage("home_banner.png"),
                      // Spacing.height(20),
                      Container(
                          height: 170.h,
                          width: double.infinity,
                          child: Stack(children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16.r),
                              child: Image.asset(
                                "assets/images/carbon.jpg",
                                fit: BoxFit.cover,
                                height: 170.h,
                                width: double.infinity,
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16.r),
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xFFDB1273).withOpacity(0.9),
                                    Color(0xFFD60F73).withOpacity(0.6),
                                    Color(0xFFD82F63).withOpacity(0.6),
                                    Color(0xFFF8BBD0).withOpacity(0.5),
                                    Color(0xFF871B40).withOpacity(0.0),
                                    // Color(0xFF871B40).withOpacity(0.0),
                                  ],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                ),
                              ),
                            ),
                            Padding(
                                padding: EdgeInsets.all(14.r),
                                child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CommonText(
                                        text: "Save planet".tr,
                                        color: AppColors.backGroundColor,
                                        fontSize: AppDimensions.fontSmall,
                                        fontWeight: AppFontWeights.medium,
                                      ),
                                      Spacing.height(4),
                                      CommonText(
                                        text: "Order carbon\nimpacted products".tr,
                                        color: AppColors.backGroundColor,
                                        fontSize: AppDimensions.fontXMedium + 2,
                                        fontWeight: AppFontWeights.bold,
                                      ),
                                      Spacing.height(10),
                                      CommonButton(
                                          height: 40.h,
                                          textColor: AppColors.backGroundColor,
                                          borderRadiusGeometry:
                                          BorderRadius.circular(30.r),
                                          padding: EdgeInsets.symmetric(
                                              horizontal:
                                              AppDimensions.paddingXMedium),
                                          backgroundColor: AppColors.buttonColor,
                                          fontSize: 10.sp,
                                          text: 'Save CO₂',
                                          onPressed: () {
                                            // Get.back();
                                            Get.to(BestSellersScreen());
                                          }),
                                    ]))
                          ])),

                      Spacing.height(18),
                      Row(
                        children: [
                          Row(
                            children: [
                              CommonText(
                                text: 'Flash Sale',
                                fontSize: AppDimensions.fontXMedium,
                                fontWeight: FontWeight.bold,
                              ),
                              SizedBox(width: 8),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                decoration: BoxDecoration(
                                  color: AppColors.buttonColor,
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.access_time,
                                        size: 20, color: AppColors.darkOrange),
                                    SizedBox(width: 4),
                                    Obx(
                                          () {
                                        return CommonText(
                                          text: homeController.currentTime.value,
                                          fontSize: AppDimensions.fontSmall,
                                          color: AppColors.darkOrange,
                                          fontWeight: AppFontWeights.bold,
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                          Spacer(),
                          homeController.categoryList.length > 2
                              ? GestureDetector(
                            onTap: () {},
                            child: CommonText(
                              text: "See All",
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: FontWeight.bold,
                              color: AppColors.blueLightGray,
                            ),
                          )
                              : SizedBox(),
                        ],
                      ),
                    ],
                  ),
                ),
                Spacing.height(20),
                Obx(
                      () => homeController.isProductLoading.value &&
                      homeController.productList.isEmpty
                      ? SizedBox()
                      : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Padding(
                      padding: AppDimensions.paddingLeftLarge,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: List.generate(
                          homeController.productList.length,
                              (index) => ProductCard(
                            product: homeController.productList[index],
                            addToCartToggle: (p0) {
                              print("product id => ${p0.id}");

                              cartController.postCartData(
                                productId: p0.id ?? "",
                                quantity: 1,
                              );

                              // cartController.putCartData(
                              //   p0.id ?? "",
                              //   p0.id!,
                              //   1,
                              // );
                            },
                            onFavoriteToggle: (product) {
                              // Handle favorite toggle - you can add your logic here
                              // print(
                              //     'Product ${product.name} favorite status: ${product.isFavorite}');
                              //
                              // // Example: Save to favorites list, call API, etc.
                              // if (product.isFavorite) {
                              //   // Add to favorites
                              //   homeController.addToFavorites(product);
                              // } else {
                              //   // Remove from favorites
                              //   homeController.removeFromFavorites(product);
                              // }
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Spacing.height(25),
                Obx(
                      () => homeController.isLoading.value &&
                      homeController.categoryList.isEmpty
                      ? SizedBox()
                      : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: AppDimensions.paddingHorizontalLarge,
                        child: Row(
                          children: [
                            CommonText(
                              text: 'Categories',
                              fontSize: AppDimensions.fontXMedium,
                              fontWeight: FontWeight.bold,
                            ),
                            Spacer(),
                            homeController.categoryList.length > 5
                                ? CommonText(
                              text: "See All",
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: FontWeight.bold,
                              color: AppColors.blueLightGray,
                            )
                                : SizedBox(),
                          ],
                        ),
                      ),
                      Spacing.height(20),
                      SizedBox(
                        height: 95.h,
                        child: ListView.separated(
                          padding: AppDimensions.paddingLeftLarge,
                          scrollDirection: Axis.horizontal,
                          itemCount: homeController.categoryList.length,
                          separatorBuilder: (context, index) =>
                              Spacing.width(25),
                          itemBuilder: (context, index) {
                            final category =
                            homeController.categoryList[index];
                            return Column(
                              children: [
                                CircleAvatar(
                                  radius: 33.r,
                                  backgroundColor: Color(0xffF8FAFC),
                                  child: getSvgImage("sprouts.svg"),
                                ),
                                Spacing.height(6),
                                CommonText(
                                  text: category.name ?? "",
                                  fontSize: AppDimensions.fontSmall,
                                  fontWeight: AppFontWeights.bold,
                                )
                              ],
                            );
                          },
                        ),
                      ),
                      Spacing.height(25),
                    ],
                  ),
                ),
                Padding(
                  padding: AppDimensions.paddingHorizontalLarge,
                  child: Row(
                    children: [
                      CommonText(
                        text: 'Recommended',
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: FontWeight.bold,
                      ),
                      Spacer(),
                      getSvgImage("more.svg"),
                    ],
                  ),
                ),
                Spacing.height(5),
                Padding(
                  padding: AppDimensions.paddingAllLarge,
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 25.w,
                      mainAxisSpacing: 25.h,
                      childAspectRatio: 0.62,
                    ),
                    itemCount: homeController.productList.length,
                    itemBuilder: (context, index) {
                      return RecommendedProductCard(
                        product: homeController.productList[index],
                        onFavoriteToggle: () {
                          // setState(() {
                          //   homeController.products[index].isFavorite =
                          //   !homeController.products[index].isFavorite;
                          // });
                        },
                      );
                    },
                  ),
                ),
                Spacing.height(20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

















class RewardVoucherCard extends StatelessWidget {
  const RewardVoucherCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
          color: AppColors.backGroundColor,
          borderRadius: BorderRadius.circular(40.r),
          boxShadow: [
            BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                blurRadius: 10.r,
                offset: Offset(0, 4))
          ]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 10.h),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20.r,
                    backgroundColor: AppColors.grayDarkColor,
                    child: Icon(Icons.wallet, color: AppColors.backGroundColor),
                  ),
                  Spacing.width(10),
                  Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonText(
                            text: "Carbon Reward",
                            color: AppColors.buttonColor,
                            fontSize: AppDimensions.fontSmall - 3,
                            fontWeight: AppFontWeights.medium),
                        Spacing.height(4),
                        CommonText(
                            text: "Carbon Reward",
                            color: AppColors.buttonColor,
                            fontSize: AppDimensions.fontSmall - 1,
                            fontWeight: AppFontWeights.bold)
                      ])
                ],
              ),
            ),
          ),
          Container(height: 30.h, width: 1.w, color: AppColors.buttonColor),
          Spacing.width(8),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 10.h),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20.r,
                    backgroundColor: AppColors.grayDarkColor,
                    child: Icon(Icons.confirmation_num,
                        color: AppColors.backGroundColor),
                  ),
                  Spacing.width(10),
                  Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonText(
                            text: "Vouchers",
                            color: AppColors.buttonColor,
                            fontSize: AppDimensions.fontSmall - 3,
                            fontWeight: AppFontWeights.medium),
                        Spacing.height(4),
                        CommonText(
                            text: "234",
                            color: AppColors.buttonColor,
                            fontSize: AppDimensions.fontSmall - 1,
                            fontWeight: AppFontWeights.bold)
                      ])
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BestSellersScreen extends StatelessWidget {
  final List<CategoryModel> categories = [
    CategoryModel("Fresh Vegetables", ["veg1.png", "veg2.png", "veg3.png", "veg4.png"]),
    CategoryModel("Mangoes & Melons", ["mango1.png", "mango2.png", "mango3.png", "mango4.png"]),
    CategoryModel("Fresh Fruits", ["fruit1.png", "fruit2.png", "fruit3.png", "fruit4.png"]),
    CategoryModel("Cuts & Sprouts", ["cut1.png", "cut2.png", "cut3.png", "cut4.png"]),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      bottomNavigationBar: _buildBottomNavBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Bestsellers',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'See All',
                    style: TextStyle(color: Colors.blue, fontSize: 14),
                  ),
                ],
              ),
              SizedBox(height: 20),
              // Grid View
              Expanded(
                child: GridView.builder(
                  itemCount: categories.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.85,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                  ),
                  itemBuilder: (context, index) {
                    final cat = categories[index];
                    return _buildCategoryCard(cat);
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard(CategoryModel category) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.backGroundColor,
        boxShadow: [
          BoxShadow(color: Colors.grey.shade200, blurRadius: 6, spreadRadius: 2)
        ],
      ),
      padding: EdgeInsets.all(10),
      child: Column(
        children: [
          Expanded(
            child: GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: category.images.length > 4 ? 4 : category.images.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
              ),
              itemBuilder: (context, i) => ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQW357WkqIvNWu2t-VUu6gnDufxz7wIk37afA&s",
                  // "assets/images/${category.images[i]}",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          SizedBox(height: 8),
          Text(
            category.title,
            style: TextStyle(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Color(0xFFFEEFF6),
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home, "Home", true),
          _buildNavItem(Icons.search, "Search", false),
          _buildNavItem(Icons.dashboard_customize, "Category", false),
          _buildNavItem(Icons.subscriptions, "Subscription", false),
          _buildNavItem(Icons.favorite_border, "Wishlist", false),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool selected) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: selected ? Colors.pink : Colors.grey),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: selected ? Colors.pink : Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class CategoryModel {
  final String title;
  final List<String> images;

  CategoryModel(this.title, this.images);
}
