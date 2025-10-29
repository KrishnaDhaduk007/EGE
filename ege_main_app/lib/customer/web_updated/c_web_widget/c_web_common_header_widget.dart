// import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
// import 'package:ege_main_app/customer/web_updated/screens/c_web_product_screen.dart';
// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/farmer/background_container_screen.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/utils/images.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_switch/flutter_switch.dart';
// import 'package:get/get.dart';
//
// class CommonHeaderWidget extends StatelessWidget {
//   CommonHeaderWidget({super.key, this.isTopBanner = false});
//   final bool isTopBanner;
//
//   final cWebHomeController = Get.put(CWebHomeController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         if(isTopBanner!) _topBannerMenuBar(),
//         BackgroundContainerWeb(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
//             child: Column(
//               children: [
//                 SizedBox(height: Get.height * 0.010),
//                 _searchHeaderBar(),
//                 SizedBox(height: Get.height * 0.023),
//                 _buildNavigationBar(),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _topBannerMenuBar() {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09, vertical: Get.height * 0.02),
//       color: AppColors.pinkMagenta,
//       child: Row(
//         children: [
//           Expanded(
//             child: Row(
//               children: [
//                 Icon(Icons.flash_on, color: AppColors.backGroundColor, size: Get.width * 0.012),
//                 _text("Flash Sale Limited Time Only"),
//                 _verticalDivider(),
//                 _text("Free Shipping On All Order Over ₹150"),
//                 _verticalDivider(),
//                 _text("Contact Us 24/7 : +1800 4548 98745"),
//               ],
//             ),
//           ),
//           Row(
//             children: [
//               _text("Track Order"),
//               SizedBox(width: Get.width * 0.01),
//               _text("English"),
//               Icon(Icons.keyboard_arrow_down, color: AppColors.backGroundColor, size: Get.width * 0.012),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _searchHeaderBar() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.start,
//       children: [
//         getSvgImage(ImagePath.egeLogoNew, height: Get.height * 0.12, width: Get.width * 0.06),
//         SizedBox(width: Get.width * 0.2),
//         Expanded(child: _buildSearchField()),
//         SizedBox(width: Get.width * 0.02),
//         _buildBusinessSwitch(),
//         SizedBox(width: Get.width * 0.015),
//         Obx(() => _buildIconWithBadge("bag.svg", cWebHomeController.notificationCount.value, AppColors.alertRed)),
//         SizedBox(width: Get.width * 0.015),
//         Obx(() => _buildIconWithBadge("notification.svg", cWebHomeController.cartCount.value, AppColors.alertRed)),
//         SizedBox(width: Get.width * 0.015),
//         CommonButton(
//             textColor: AppColors.backGroundColor,
//             borderRadiusGeometry: BorderRadius.circular(Get.width * 0.02),
//             padding: EdgeInsets.symmetric(horizontal: Get.width * 0.02, vertical: Get.height * 0.01),
//             backgroundColor: AppColors.buttonColor,
//             fontSize: AppDimensions.fontMedium,
//             text: 'Sign In',
//             onPressed: () {
//
//               Get.to(CWebProductScreen());
//             }),
//       ],
//     );
//   }
//
//   Widget _buildSearchField() {
//     return Container(
//       height: Get.height * 0.065,
//       margin: EdgeInsets.symmetric(horizontal: Get.width * 0.01),
//       decoration: BoxDecoration(
//         color: AppColors.backGroundColor,
//         border: Border.all(color: AppColors.lightGray),
//         borderRadius: BorderRadius.circular(Get.width * 0.06),
//       ),
//       child: TextField(
//         decoration: InputDecoration(
//           hintText: 'Search for anything',
//           hintStyle: TextStyle(
//             fontSize: AppDimensions.fontMedium,
//             color: AppColors.searchHintTextGrey,
//             fontWeight: AppFontWeights.medium,
//           ),
//           suffixIcon: _buildSearchButton(),
//           border: InputBorder.none,
//           contentPadding: EdgeInsets.symmetric(horizontal: Get.width * 0.015, vertical: Get.height * 0.006),
//         ),
//         textInputAction: TextInputAction.search,
//         onSubmitted: (value) {},
//       ),
//     );
//   }
//
//   Widget _buildSearchButton() {
//     return Container(
//       width: Get.width * 0.08,
//       margin: EdgeInsets.all(Get.width * 0.002),
//
//       decoration: BoxDecoration(
//         color: AppColors.yellowAmber,
//         borderRadius: BorderRadius.circular(Get.width * 0.03),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           CommonText(
//             text: "Search",
//             fontSize: AppDimensions.fontXMedium,
//             color: AppColors.buttonColor,
//             fontWeight: AppFontWeights.semiBold,
//           ),
//           getSvgImage("Search.svg", color: AppColors.buttonColor, width: Get.width * 0.003, height: 35.h),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildBusinessSwitch() {
//     return Row(
//       children: [
//         CommonText(
//           text: "Switch to Business",
//           fontSize: AppDimensions.fontMedium,
//           color: AppColors.backGroundColor,
//           fontWeight: AppFontWeights.bold,
//         ),
//         SizedBox(width: Get.width * 0.01),
//         FlutterSwitch(
//           value: true,
//           onToggle: (value) {},
//           activeColor: AppColors.darkGreen,
//           inactiveColor: AppColors.lightGray,
//           toggleColor: AppColors.backGroundColor,
//           width: Get.width * 0.032,
//           height: Get.height * 0.04,
//           toggleSize: Get.width * 0.02,
//           borderRadius: 30.0,
//           padding: 2.0,
//         ),
//       ],
//     );
//   }
//
//   Widget _buildNavigationBar() {
//     return Container(
//       // padding: EdgeInsets.symmetric(horizontal: Get.width * 0.01, vertical: Get.height * 0.01),
//       decoration: BoxDecoration(color: AppColors.backGroundColor, borderRadius: BorderRadius.circular(Get.width * 0.08),),
//       child: Row(
//         children: [
//           _buildCategoryDropdown(),
//           SizedBox(width: Get.width * 0.05),
//           Obx(() => Row(
//             children: [
//               for (int i = 0; i < cWebHomeController.navItems.length; i++)
//                 GestureDetector(
//                   onTap: () {
//                     cWebHomeController.changeNavIndex(i);
//                   },
//                   child: _buildNavItem(cWebHomeController.navItems[i], cWebHomeController.selectedNavItemsIndex.value == i),
//                 ),
//             ],
//           ),
//           ),
//           Spacer(),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CommonText(
//                     text: "Delivery",
//                     fontSize: AppDimensions.fontSmall,
//                     color: AppColors.buttonColor,
//                     fontWeight: AppFontWeights.medium),
//                 CommonText(
//                     text: "Enter Your Address",
//                     fontSize: AppDimensions.fontXMedium,
//                     color: AppColors.red,
//                     fontWeight: AppFontWeights.semiBold,overflow: TextOverflow.ellipsis,
//                     decoration: TextDecoration.underline,
//                     decorationColor: AppColors.red),
//               ],
//             ),
//           ),
//           SizedBox(width: Get.width * 0.02),
//           _buildSupportInfo(),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildCategoryDropdown() {
//     return Obx(
//           () => Container(
//         padding: EdgeInsets.symmetric(horizontal: Get.width * 0.01, vertical: Get.height * 0.015),
//         decoration: BoxDecoration(
//           color: AppColors.darkGreen,
//           borderRadius: BorderRadius.circular(Get.width * 0.06),
//         ),
//         child: Row(
//           children: [
//             getSvgImage("filter_bar.svg", height: Get.height * 0.03, width: Get.width * 0.02),
//             SizedBox(width: Get.width * 0.01),
//             _text("Shopping Categories", bold: true),
//             SizedBox(width: Get.width * 0.01),
//             Icon(cWebHomeController.isDropdownOpen.value ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down, color: AppColors.backGroundColor, size: Get.width * 0.015,),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildNavItem(String title, bool isActive) {
//     return Container(
//       margin: EdgeInsets.only(left: Get.width * 0.02),
//       child: CommonText(
//           text: title,
//           fontSize: AppDimensions.fontXMedium,
//           color: isActive ? AppColors.buttonColor : AppColors.searchHintTextGrey,
//           fontWeight: isActive ? AppFontWeights.extraBold : AppFontWeights.medium),
//     );
//   }
//
//   Widget _buildSupportInfo() {
//     return Row(
//       children: [
//         Container(
//           padding: EdgeInsets.all(Get.width * 0.01),
//           decoration: BoxDecoration(color: AppColors.yellowAmber, shape: BoxShape.circle),
//           child: getSvgImage("call_icon.svg", height: Get.height * 0.03, width: Get.width * 0.02),
//         ),
//         SizedBox(width: Get.width * 0.01),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             CommonText(
//                 text: "Get In Touch",
//                 fontSize: AppDimensions.fontSmall,
//                 color: AppColors.buttonColor,
//                 fontWeight: AppFontWeights.normal),
//             CommonText(
//                 text: "+91 6548 2365",
//                 fontSize: AppDimensions.fontXMedium,
//                 color: AppColors.buttonColor,
//                 fontWeight: AppFontWeights.semiBold),
//           ],
//         ),
//         SizedBox(width: Get.width * 0.015),
//       ],
//     );
//   }
//
//   Widget _buildIconWithBadge(String image, int count, Color badgeColor) {
//     return Stack(
//       clipBehavior: Clip.none,
//       children: [
//         Container(
//             padding: EdgeInsets.all(Get.width * 0.01),
//             decoration: BoxDecoration(color: AppColors.backGroundColor, shape: BoxShape.circle),
//             child: getSvgImage(image, height: Get.height * 0.05, width: Get.width * 0.02)),
//         if (count > 0)
//           Positioned(
//             right: -Get.width * 0.007,
//             top: -Get.height * 0.01,
//             child: Container(
//               padding: EdgeInsets.all(Get.width * 0.004),
//               decoration: BoxDecoration(
//                   color: badgeColor,
//                   shape: BoxShape.circle,
//                   border: Border.all(color: AppColors.backGroundColor, width: Get.width * 0.002)),
//               constraints: BoxConstraints(minWidth: Get.width * 0.02, minHeight: Get.height * 0.02),
//               child: Text(
//                 count.toString(),
//                 style: TextStyle(
//                   color: AppColors.backGroundColor,
//                   fontSize: Get.width * 0.01,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ),
//           ),
//       ],
//     );
//   }
//
//   Widget _verticalDivider() {
//     return Container(
//       height: Get.height * 0.02,
//       width: Get.width * 0.001,
//       margin: EdgeInsets.symmetric(horizontal: Get.width * 0.015),
//       color: AppColors.backGroundColor.withOpacity(0.7),
//     );
//   }
//
//   Widget _text(String text, {bool bold = false}) {
//     return CommonText(
//       text: text,
//       fontSize: AppDimensions.fontMedium,
//       color: AppColors.backGroundColor,
//       fontWeight: bold ? AppFontWeights.bold : AppFontWeights.normal,
//     );
//   }
// }
//




// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/farmer/background_container_screen.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/utils/images.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_switch/flutter_switch.dart';
//
// class CommonHeaderWidget extends StatefulWidget {
//   const CommonHeaderWidget({super.key});
//
//   @override
//   State<CommonHeaderWidget> createState() => _CommonHeaderWidgetState();
// }
//
// class _CommonHeaderWidgetState extends State<CommonHeaderWidget> {
//   bool isDropdownOpen = false;
//   int cartCount = 2;
//   int notificationCount = 5;
//
//   int selectedNavItemsIndex = 0;
//   final List<String> navItems = [
//     'Home',
//     'Store',
//     'Seasonal',
//     'Subscription',
//     'FAQs',
//     'Contact',
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         _topBannerMenuBar(),
//         BackgroundContainerWeb(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 158.w),
//             child: Column(
//               children: [
//                 Spacing.height(15),
//                 _searchHeaderBar(),
//                 Spacing.height(24),
//                 _buildNavigationBar(),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _topBannerMenuBar() {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 158.w, vertical: 16.h),
//       color: AppColors.pinkMagenta,
//       child: Row(
//         children: [
//           Expanded(child: Row(
//             children: [
//               Icon(Icons.flash_on, color: AppColors.backGroundColor, size: 16.sp),
//               _simpleText("Flash Sale Limited Time Only"), _verticalDivider(),
//               _simpleText("Free Shipping On All Order Over ₹150"), _verticalDivider(),
//               _simpleText("Contact Us 24/7 : +1800 4548 98745"),
//             ],
//           )),
//           Row(
//             children: [
//               _simpleText("Track Order"),
//               _simpleText("English"),
//               Icon(Icons.keyboard_arrow_down, color: AppColors.backGroundColor, size: 16.sp),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _searchHeaderBar() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.start,
//       children: [
//         getSvgImage(ImagePath.egeLogoNew, height: 110.h, width: 110.w),
//         Spacing.width(MediaQuery.of(context).size.width*0.1),
//         Expanded(child: _buildSearchField()),
//         Spacing.width(24),
//         _buildBusinessSwitch(),
//         Spacing.width(15),
//         _buildIconWithBadge("bag.svg", notificationCount, AppColors.alertRed),
//         Spacing.width(15),
//         _buildIconWithBadge("notification.svg", cartCount, AppColors.alertRed),
//         Spacing.width(15),
//         CommonButton(
//             textColor: AppColors.backGroundColor,
//             borderRadiusGeometry: BorderRadius.circular(30.r),
//             padding:
//             EdgeInsets.symmetric(horizontal: AppDimensions.paddingXMedium),
//             backgroundColor: AppColors.buttonColor,
//             fontSize: AppDimensions.fontMedium,
//             text: 'Sign In',
//             onPressed: () {}),
//       ],
//     );
//   }
//
//   Widget _buildSearchField() {
//     return Container(
//       height: 58.h,
//       margin: EdgeInsets.symmetric(horizontal: 12.w),
//       decoration: BoxDecoration(
//         color: AppColors.backGroundColor,
//         border: Border.all(color: AppColors.lightGray),
//         borderRadius: BorderRadius.circular(60.r),
//       ),
//       child: TextField(
//         decoration: InputDecoration(
//           hintText: 'Search for anything',
//           hintStyle: TextStyle(
//             fontSize: AppDimensions.fontMedium,
//             color: AppColors.searchHintTextGrey,
//             fontWeight: AppFontWeights.medium,
//           ),
//           suffixIcon: _buildSearchButton(),
//           border: InputBorder.none,
//           contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 7.h),
//         ),
//         textInputAction: TextInputAction.search,
//         onSubmitted: (value) {},
//       ),
//     );
//   }
//
//   Widget _buildSearchButton() {
//     return Container(
//       width: 150.w,
//       margin: EdgeInsets.all(3.r),
//       padding: EdgeInsets.all(12.r),
//       decoration: BoxDecoration(
//         color: AppColors.yellowAmber,
//         borderRadius: BorderRadius.circular(30.r),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           CommonText(
//             text: "Search",
//             fontSize: AppDimensions.fontXMedium,
//             color: AppColors.buttonColor,
//             fontWeight: AppFontWeights.semiBold,
//           ),
//           getSvgImage("Search.svg", color: AppColors.buttonColor),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildBusinessSwitch() {
//     return Row(
//       children: [
//         CommonText(
//           text: "Switch to Business",
//           fontSize: AppDimensions.fontSmall,
//           color: AppColors.backGroundColor,
//           fontWeight: AppFontWeights.bold,
//         ),
//         SizedBox(width: 8.w),
//         FlutterSwitch(
//           value: false,
//           onToggle: (value) {},
//           activeColor: AppColors.pinkMagenta,
//           inactiveColor: AppColors.darkGreen,
//           toggleColor: AppColors.backGroundColor,
//           width: 46.0.w,
//           height: 33.0.h,
//           toggleSize: 24.0,
//           borderRadius: 30.0,
//           padding: 2.0,
//         ),
//       ],
//     );
//   }
//
//   Widget _buildNavigationBar() {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
//       decoration: BoxDecoration(
//         color: AppColors.backGroundColor,
//         borderRadius: BorderRadius.circular(100.r),
//       ),
//       child: Row(
//         children: [
//           _buildCategoryDropdown(),
//           Spacing.width(MediaQuery.of(context).size.width*0.05),
//           Spacing.width(MediaQuery.of(context).size.width*0.05),
//           for (int i = 0; i < navItems.length; i++)
//             GestureDetector(
//               onTap: () {
//                 setState(() {
//                   selectedNavItemsIndex = i;
//                 });
//               },
//               child: _buildNavItem(navItems[i], selectedNavItemsIndex == i),
//             ),
//           Spacer(),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               CommonText(
//                   text: "Delivery",
//                   fontSize: AppDimensions.fontSmall,
//                   color: AppColors.buttonColor,
//                   fontWeight: AppFontWeights.medium),
//               CommonText(
//                   text: "Enter Your Address",
//                   fontSize: AppDimensions.fontXMedium,
//                   color: AppColors.red,
//                   fontWeight: AppFontWeights.semiBold,
//                   decoration: TextDecoration.underline,
//                   decorationColor: AppColors.red),
//             ],
//           ),
//           Spacing.width(20),
//           _buildSupportInfo(),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildCategoryDropdown() {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 12.h),
//       decoration: BoxDecoration(
//         color: AppColors.darkGreen,
//         borderRadius: BorderRadius.circular(60.r),
//       ),
//       child: Row(
//         children: [
//           getSvgImage("filter_bar.svg", height: 22.h, width: 22.w),
//           Spacing.width(8),
//           _simpleText("Shopping Categories", bold: true),
//           Spacing.width(8),
//           Icon(
//             isDropdownOpen
//                 ? Icons.keyboard_arrow_up
//                 : Icons.keyboard_arrow_down,
//             color: AppColors.backGroundColor,
//             size: 18.sp,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildNavItem(String title, bool isActive) {
//     return Container(
//       margin: EdgeInsets.only(left: 24.w),
//       child: CommonText(text:title,
//           fontSize: AppDimensions.fontXMedium,
//           color: isActive ? AppColors.buttonColor : AppColors.searchHintTextGrey,
//         fontWeight: isActive ? AppFontWeights.extraBold : AppFontWeights.medium
//       ),
//     );
//   }
//
//   Widget _buildSupportInfo() {
//     return Row(
//       children: [
//         Container(
//           padding: EdgeInsets.all(12.r),
//           decoration: BoxDecoration(
//               color: AppColors.yellowAmber, shape: BoxShape.circle),
//           child: getSvgImage("call_icon.svg", height: 24.h, width: 24.w),
//         ),
//         Spacing.width(8),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             CommonText(
//                 text: "Get In Touch",
//                 fontSize: AppDimensions.fontSmall,
//                 color: AppColors.buttonColor,
//                 fontWeight: AppFontWeights.normal),
//             CommonText(
//                 text: "+91 6548 2365",
//                 fontSize: AppDimensions.fontXMedium,
//                 color: AppColors.buttonColor,
//                 fontWeight: AppFontWeights.semiBold),
//           ],
//         ),
//         Spacing.width(18),
//       ],
//     );
//   }
//
//   Widget _buildIconWithBadge(String image, int count, Color badgeColor) {
//     return Stack(
//       clipBehavior: Clip.none,
//       children: [
//         Container(
//             padding: EdgeInsets.all(12.r),
//             decoration: BoxDecoration(
//                 color: AppColors.backGroundColor, shape: BoxShape.circle),
//             child: getSvgImage(image, height: 24, width: 24)),
//         if (count > 0)
//           Positioned(
//             right: -7.w,
//             top: -8.h,
//             child: Container(
//               padding: EdgeInsets.all(8.r),
//               decoration: BoxDecoration(
//                   color: badgeColor,
//                   shape: BoxShape.circle,
//                   border:
//                   Border.all(color: AppColors.backGroundColor, width: 1.w)),
//               constraints: BoxConstraints(minWidth: 16.w, minHeight: 16.h),
//               child: Text(
//                 count.toString(),
//                 style: TextStyle(
//                   color: AppColors.backGroundColor,
//                   fontSize: 10,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ),
//           ),
//       ],
//     );
//   }
//   Widget _verticalDivider() {
//     return Container(
//       height: 16.h,
//       width: 1.w,
//       margin: EdgeInsets.symmetric(horizontal: 18.w),
//       color: AppColors.backGroundColor.withOpacity(0.7),
//     );
//   }
//
//   Widget _simpleText(String text, {bool bold = false}) {
//     return CommonText(
//       text: text,
//       fontSize: AppDimensions.fontMedium,
//       color: AppColors.backGroundColor,
//       fontWeight: bold ? AppFontWeights.bold : AppFontWeights.normal,
//     );
//   }
// }
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/customer/web_updated/screens/screens/product/c_web_product_screen.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/farmer/background_container_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';

class CommonHeaderWidget extends StatelessWidget {
  CommonHeaderWidget({super.key, this.isTopBanner, this.onPressed});
  final bool? isTopBanner;
  final void Function()? onPressed;

  final cWebHomeController = Get.put(CWebHomeController());

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if(isTopBanner??false) _topBannerMenuBar(),
        BackgroundContainerWeb(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: Get.width * 0.07),
            child: Column(
              children: [
                SizedBox(height: Get.height * 0.010),
                _searchHeaderBar(),
                SizedBox(height: Get.height * 0.023),
                _buildNavigationBar(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _topBannerMenuBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09, vertical: Get.height * 0.02),
      color: AppColors.pinkMagenta,
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                Icon(Icons.flash_on, color: AppColors.backGroundColor, size: Get.width * 0.012),
                _text("Flash Sale Limited Time Only"),
                _verticalDivider(),
                _text("Free Shipping On All Order Over ₹150"),
                _verticalDivider(),
                _text("Contact Us 24/7 : +1800 4548 98745"),
              ],
            ),
          ),
          Row(
            children: [
              _text("Track Order"),
              SizedBox(width: Get.width * 0.01),
              _text("English"),
              Icon(Icons.keyboard_arrow_down, color: AppColors.backGroundColor, size: Get.width * 0.012),
            ],
          ),
        ],
      ),
    );
  }

  Widget _searchHeaderBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        getSvgImage(ImagePath.egeLogoNew, height: Get.height * 0.12, width: Get.width * 0.06),
        SizedBox(width: Get.width * 0.2),
        Expanded(child: _buildSearchField()),
        SizedBox(width: Get.width * 0.02),
        _buildBusinessSwitch(),
        SizedBox(width: Get.width * 0.015),
        Obx(() => _buildIconWithBadge("bag.svg", cWebHomeController.notificationCount.value, AppColors.alertRed)),
        SizedBox(width: Get.width * 0.015),
        Obx(() => _buildIconWithBadge("notification.svg", cWebHomeController.cartCount.value, AppColors.alertRed)),
        SizedBox(width: Get.width * 0.015),
        CommonButton(
            textColor: AppColors.backGroundColor,
            borderRadiusGeometry: BorderRadius.circular(Get.width * 0.02),
            padding: EdgeInsets.symmetric(horizontal: Get.width * 0.02, vertical: Get.height * 0.01),
            backgroundColor: AppColors.buttonColor,
            fontSize: AppDimensions.fontMedium,
            text: 'Sign In',
            onPressed: onPressed??() {

              Get.to(CWebProductScreen());
            }),
      ],
    );
  }


  Widget _buildSearchField() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = width * 0.1;          // pill height
        final buttonWidth = height * 2.6;      // space for "Search" button

        return Container(
          height: height,
          margin: EdgeInsets.symmetric(horizontal: width * 0.01),
          decoration: BoxDecoration(
            color: AppColors.backGroundColor,
            border: Border.all(color: AppColors.lightGray),
            borderRadius: BorderRadius.circular(height * 0.5),
          ),
          child: TextField(
            textAlign: TextAlign.start,
            textAlignVertical: TextAlignVertical.center, // center vertically
            maxLines: 1,                                  // single line
            strutStyle: StrutStyle(                       // lock line height
              fontSize: height * 0.35,
              height: 1.0,
              forceStrutHeight: true,
            ),
            decoration: InputDecoration(
              isCollapsed: true,                          // remove default v-padding
              hintText: 'Search for anything',
              hintStyle: TextStyle(
                fontSize: height * 0.35,
                color: AppColors.searchHintTextGrey,
                fontWeight: AppFontWeights.medium,
              ),
              // keep text clear of the suffix button
              contentPadding: EdgeInsets.only(
                left: width * 0.02,
                right: buttonWidth + width * 0.01,
              ),
              border: InputBorder.none,
              suffixIcon: _buildSearchButtonResponsive(width, height),
              suffixIconConstraints: BoxConstraints(
                minHeight: height,
                minWidth: buttonWidth,
                maxHeight: height,
                maxWidth: buttonWidth,
              ),
            ),
            textInputAction: TextInputAction.search,
            onSubmitted: (value) {},
          ),
        );
      },
    );
  }


  Widget _buildSearchButtonResponsive(double parentWidth, double parentHeight) {
    double buttonWidth = parentWidth * 0.15;
    double buttonHeight = parentHeight * 0.8;

    return Container(
      width: buttonWidth,
      margin: EdgeInsets.all(parentWidth * 0.002),
      decoration: BoxDecoration(
        color: AppColors.yellowAmber,
        borderRadius: BorderRadius.circular(buttonHeight * 0.5),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CommonText(
              text: "Search",
              fontSize: buttonHeight * 0.35,
              color: AppColors.buttonColor,
              fontWeight: AppFontWeights.semiBold,
            ),
            SizedBox(width: 4),
            getSvgImage(
              "Search.svg",
              color: AppColors.buttonColor,
              width: buttonHeight * 0.4,
              height: buttonHeight * 0.4,
            ),
          ],
        ),
      ),
    );
  }



  Widget _buildBusinessSwitch() {
    return Row(
      children: [
        CommonText(
          text: "Switch to Business",
          fontSize: AppDimensions.fontSmall,
          color: AppColors.backGroundColor,
          fontWeight: AppFontWeights.semiBold,
        ),
        SizedBox(width: Get.width * 0.01),
        FlutterSwitch(
          value: true,
          onToggle: (value) {},
          activeColor: AppColors.darkGreen,
          inactiveColor: AppColors.lightGray,
          toggleColor: AppColors.backGroundColor,
          width: Get.width * 0.033,
          height: Get.height * 0.04,
          toggleSize: Get.width * 0.02,
          borderRadius: 30.0,
          padding: 2.0,
        ),
      ],
    );
  }

  Widget _buildNavigationBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: Get.width * 0.01, vertical: Get.height * 0.01),
      decoration: BoxDecoration(color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(Get.width * 0.08),
      ),
      child: Row(
        children: [
          _buildCategoryDropdown(),
          SizedBox(width: Get.width * 0.05),
          Obx(() => Row(
              children: [
                for (int i = 0; i < cWebHomeController.navItems.length; i++)
                  GestureDetector(
                    onTap: () {
                      cWebHomeController.changeNavIndex(i);
                    },
                    child: _buildNavItem(cWebHomeController.navItems[i], cWebHomeController.selectedNavItemsIndex.value == i),
                  ),
              ],
            ),
          ),
           Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText(
                  text: "Delivery",
                  fontSize: AppDimensions.fontNenoSmall,
                  color: AppColors.buttonColor,
                  fontWeight: AppFontWeights.medium),
              CommonText(
                  text: "Enter Your Address",
                  fontSize: AppDimensions.fontSmall,
                  color: AppColors.red,
                  fontWeight: AppFontWeights.semiBold,overflow: TextOverflow.ellipsis,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.red),
            ],
          ),
          SizedBox(width: Get.width * 0.02),
          _buildSupportInfo(),
        ],
      ),
    );
  }

  Widget _buildCategoryDropdown() {
    return Obx(
          () => Container(
        padding: EdgeInsets.symmetric(horizontal: Get.width * 0.01, vertical: Get.height * 0.015),
        decoration: BoxDecoration(
          color: AppColors.darkGreen,
          borderRadius: BorderRadius.circular(Get.width * 0.06),
        ),
        child: Row(
          children: [
            getSvgImage("filter_bar.svg", height: Get.height * 0.03, width: Get.width * 0.02),
            SizedBox(width: Get.width * 0.01),
            _text("Shopping Categories",),
            SizedBox(width: Get.width * 0.01),
            Icon(cWebHomeController.isDropdownOpen.value ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down, color: AppColors.backGroundColor, size: Get.width * 0.015,),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(String title, bool isActive) {
    return Container(
      margin: EdgeInsets.only(left: Get.width * 0.02),
      child: CommonText(
          text: title,
          fontSize: AppDimensions.fontSmall,
          color: isActive ? AppColors.buttonColor : AppColors.searchHintTextGrey,
          fontWeight: isActive ? AppFontWeights.extraBold : AppFontWeights.medium),
    );
  }

  Widget _buildSupportInfo() {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.0),
          decoration: BoxDecoration(color: AppColors.yellowAmber, shape: BoxShape.circle),
          child: getSvgImage("call_icon.svg", height: Get.height * 0.03, width: Get.width * 0.02),
        ),
        SizedBox(width: 5),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonText(
                text: "Get In Touch",
                fontSize: AppDimensions.fontNenoSmall,
                color: AppColors.buttonColor,
                fontWeight: AppFontWeights.normal),
            CommonText(
                text: "+91 6548 2365",
                fontSize: AppDimensions.fontSmall,
                color: AppColors.buttonColor,
                fontWeight: AppFontWeights.semiBold),
          ],
        ),
        // SizedBox(width: Get.width * 0.015),
      ],
    );
  }

  Widget _buildIconWithBadge(String image, int count, Color badgeColor) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
            padding: EdgeInsets.all(Get.width * 0.01),
            decoration: BoxDecoration(color: AppColors.backGroundColor, shape: BoxShape.circle),
            child: getSvgImage(image, height: Get.height * 0.03, width: Get.width * 0.01)),
        if (count > 0)
          Positioned(
            right: -Get.width * 0.007,
            top: -Get.height * 0.01,
            child: Container(
              padding: EdgeInsets.all(Get.width * 0.004),
              decoration: BoxDecoration(
                  color: badgeColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.backGroundColor, width: Get.width * 0.002)),
              constraints: BoxConstraints(minWidth: Get.width * 0.02, minHeight: Get.height * 0.02),
              child: Text(
                count.toString(),
                style: TextStyle(
                  color: AppColors.backGroundColor,
                  fontSize: Get.width * 0.01,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }

  Widget _verticalDivider() {
    return Container(
      height: Get.height * 0.02,
      width: Get.width * 0.001,
      margin: EdgeInsets.symmetric(horizontal: Get.width * 0.015),
      color: AppColors.backGroundColor.withOpacity(0.7),
    );
  }

  Widget _text(String text, {bool bold = false}) {
    return CommonText(
      text: text,
      fontSize: AppDimensions.fontSmall,
      color: AppColors.backGroundColor,
      fontWeight: bold ? AppFontWeights.bold : AppFontWeights.normal,
    );
  }
}

