import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/home/home_controller.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/customer/web_updated/screens/screens/product/c_web_product_screen.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/background_container_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';

import '../../../utils/storage.dart';
import '../../controller/cart_checklist/cart_check_list_controller.dart';
import '../../controller/profile/profile_controller.dart';
import '../../mobile/screens/login/login_web.dart';
import '../../web/screen/profile/customer_web_profile_screen.dart';
import '../../web/screen/wishlist/customer_web_wishlist_bag_screen.dart';

class CommonHeaderWidget extends StatelessWidget {
  CommonHeaderWidget({super.key, this.isTopBanner, this.onPressed,  this.isShowSearchBar,this.onChanged, this.controller, this.bagOnTap, this.notiflyOnTap});
  final bool? isTopBanner;
  final bool? isShowSearchBar;
  final void Function()? onPressed;
  final void Function(String)? onChanged;
  final TextEditingController? controller;
  final void Function()? bagOnTap;
  final void Function()? notiflyOnTap;

  final cWebHomeController = Get.put(CWebHomeController());
  final homeController = Get.put(HomeController());
  final cartController = Get.put(CartController());
  final ProfileController profileController = Get.put(ProfileController());
  final  CartCheckListController cartCheckListController = Get.put(CartCheckListController());

  @override
  Widget build(BuildContext context) {
    final storedToken = GetStorageData().getStorage(GetStorageData.authToken);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (cartController.getCartList.isEmpty && !cartController.isCartLoading.value) {
        final storedToken = GetStorageData().getStorage(GetStorageData.authToken);
        if(storedToken != null){
          cartController.getCartData();
        }
      }
    });
    
    return Column(
      children: [
        if (isTopBanner ?? false) _topBannerMenuBar(),
        BackgroundContainerWeb(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: Get.width * 0.07),
            child: Column(
              children: [
                Spacing.height(Get.height * 0.010),
                _searchHeaderBar(storedToken,isShowSearchBar,context,onChanged,controller,bagOnTap,notiflyOnTap),
                Spacing.height(Get.height * 0.023),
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
                _text(AppTexts.flashSaleLimitedTimeOnly),
                _verticalDivider(),
                _text(AppTexts.freeShippingOnAllOrderOver(150)),
                _verticalDivider(),
                _text(AppTexts.contactUs24x7("+1800 4548 98745")),
              ],
            ),
          ),
          Row(
            children: [
              _text(AppTexts.trackOrder),
              Spacing.width(Get.width * 0.01),
              _text(AppTexts.english),
              Icon(Icons.keyboard_arrow_down, color: AppColors.backGroundColor, size: Get.width * 0.012),
            ],
          ),
        ],
      ),
    );
  }

  Widget _searchHeaderBar(storedToken,final bool? isShowSearchBar,BuildContext context,void Function(String)? onChanged,TextEditingController? controller,void Function()? bagOnTap,void Function()? notiflyOnTap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        getSvgImage(ImagePath.egeLogoNewSvg, height: Get.height * 0.12, width: Get.width * 0.06),
        Spacing.width(Get.width * 0.2),
        if(isShowSearchBar??false)
        Expanded(child: _buildSearchField(onChanged,controller)),
        Spacing.width(Get.width * 0.02),
        _buildBusinessSwitch(context),
        Spacing.width(Get.width * 0.015),
        Obx(() => _buildIconWithBadge(ImagePath.bag, cartController.getCartList.length, AppColors.alertRed,(){
          if (!cWebHomeController.isLoggedIn.value){
            Constant().showCommonSnackBar(message: "Please login to continue",isError: false);
          }else{
            Get.to(CustomerWishlistBagScreen());
          }
        })),
        Spacing.width(Get.width * 0.015),
        Obx(() => _buildIconWithBadge(ImagePath.notificationSvg, cWebHomeController.cartCount.value, AppColors.alertRed,(){
          if (!cWebHomeController.isLoggedIn.value){
            Constant().showCommonSnackBar(message: "Please login to continue",isError: false);
          }else{
            Get.to(CustomerWebProfileScreen(selectedMenuTitle: "Notifications",));
          }
        })),
        Spacing.width(Get.width * 0.015),
        if (!cWebHomeController.isLoggedIn.value)
        CommonButton(
            textColor: AppColors.backGroundColor,
            borderRadiusGeometry: BorderRadius.circular(Get.width * 0.02),
            padding: EdgeInsets.symmetric(horizontal: Get.width * 0.02, vertical: Get.height * 0.01),
            backgroundColor: AppColors.buttonColor,
            fontSize: AppDimensions.fontMedium,
            text: AppTexts.signInCap,
            onPressed: onPressed ??
                () {
              Get.to(LoginWeb());
                }),
      ],
    );
  }

  Widget _buildSearchField(void Function(String)? onChanged,TextEditingController? controller) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = width * 0.1;
        final buttonWidth = height * 2.6;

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
            textAlignVertical: TextAlignVertical.center,
            maxLines: 1,
            controller: controller,
            strutStyle: StrutStyle(fontSize: height * 0.35, height: 1.0, forceStrutHeight: true),
            decoration: InputDecoration(
              isCollapsed: true,
              hintText: AppTexts.searchForAnything,
              hintStyle: TextStyle(fontSize: height * 0.35, color: AppColors.searchHintTextGrey, fontWeight: AppFontWeights.medium),
              // keep text clear of the suffix button
              contentPadding: EdgeInsets.only(left: width * 0.02, right: buttonWidth + width * 0.01),
              border: InputBorder.none,
              suffixIcon: _buildSearchButtonResponsive(width, height),
              suffixIconConstraints: BoxConstraints(minHeight: height, minWidth: buttonWidth, maxHeight: height, maxWidth: buttonWidth),
            ),
            textInputAction: TextInputAction.search,
            onSubmitted: (value) {},
            onChanged: onChanged,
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
            CommonText(text: AppTexts.search, fontSize: buttonHeight * 0.35, color: AppColors.buttonColor, fontWeight: AppFontWeights.semiBold),
            Spacing.width(4),
            getSvgImage(ImagePath.searchSvg, color: AppColors.buttonColor, width: buttonHeight * 0.4, height: buttonHeight * 0.4),
          ],
        ),
      ),
    );
  }



  Widget _buildBusinessSwitch(BuildContext context) {

    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Row(
      children: [
        CommonText(
          text: AppTexts.switchToBusiness,
          fontSize: AppDimensions.fontMedium,
          color: AppColors.backGroundColor,
          fontWeight: AppFontWeights.semiBold,
        ),
        Spacing.width(Get.width * 0.01),
        Obx(() {
          final profile = profileController.profileData.value;
          final isBusiness = profile?.customerType == "b2b";
          return FlutterSwitch(
            value: isBusiness,
            onToggle: (value) {
                 if (!cWebHomeController.isLoggedIn.value){
                 Constant().showCommonSnackBar(message: "Please login to continue",isError: false);
                  }else{
                   cartCheckListController.rxValue.value = value;
                   _updateCustomerType(value);
                 }
            },
            activeColor: AppColors.successActionGreen,
            inactiveColor: AppColors.lightGray,
            toggleColor: AppColors.backGroundColor,
            width: width * 0.025,
            height: Get.height * 0.03,
            toggleSize: width/80,
            borderRadius: 50.0.r,
            padding: 2.0,
            showOnOff: false,
          );
        },),
      ],
    );
  }

  Widget _buildNavigationBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: Get.width * 0.01, vertical: Get.height * 0.01),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(Get.width * 0.08),
      ),
      child: Row(
        children: [
          _buildCategoryDropdown(),
          Spacing.width(Get.width * 0.05),
          Obx(
            () => Row(
              children: [
                for (int i = 0; i < cWebHomeController.navItems.length; i++)
                  GestureDetector(
                    onTap: () {
                      if (!cWebHomeController.isLoggedIn.value){
                        Constant().showCommonSnackBar(message: "Please login to continue",isError: false);
                      }else{
                        cWebHomeController.changeNavIndex(i);
                      }
                    },
                    child: _buildNavItem(cWebHomeController.navItems[i], cWebHomeController.selectedNavItemsIndex.value == i),
                  ),
              ],
            ),
          ),
          Spacer(),
          GestureDetector(
            onTap: (){
              if (!cWebHomeController.isLoggedIn.value){
                Constant().showCommonSnackBar(message: "Please login to continue",isError: false);
              }else{
                Get.to(CustomerWebProfileScreen(selectedMenuTitle: "Address List",));
              }
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(text: "Delivery", fontSize: AppDimensions.fontNenoSmall, color: AppColors.buttonColor, fontWeight: AppFontWeights.medium),
                CommonText(text: "Enter Your Address", fontSize: AppDimensions.fontSmall, color: AppColors.red, fontWeight: AppFontWeights.semiBold, overflow: TextOverflow.ellipsis, decoration: TextDecoration.underline, decorationColor: AppColors.red),
              ],
            ),
          ),
          Spacing.width(Get.width * 0.02),
          _buildSupportInfo(),
        ],
      ),
    );
  }

  Widget _buildCategoryDropdown() {
    return Obx(
      () => Container(
        padding: EdgeInsets.symmetric(horizontal: Get.width * 0.01, vertical: Get.height * 0.008),
        decoration: BoxDecoration(color: AppColors.darkGreen, borderRadius: BorderRadius.circular(Get.width * 0.06)),
        child: Row(
          children: [
            getSvgImage(ImagePath.filterBarSvg, height: Get.height * 0.03, width: Get.width * 0.02),
            Spacing.width(Get.width * 0.01),
            _text(AppTexts.shoppingCategories),
            Spacing.width(Get.width * 0.01),
            Icon(cWebHomeController.isDropdownOpen.value ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down, color: AppColors.backGroundColor, size: Get.width * 0.015),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(String title, bool isActive) {
    return Container(
      margin: EdgeInsets.only(left: Get.width * 0.02),
      child: CommonText(text: title, fontSize: AppDimensions.fontSmall, color: isActive ? AppColors.buttonColor : AppColors.searchHintTextGrey, fontWeight: isActive ? AppFontWeights.extraBold : AppFontWeights.medium),
    );
  }

  Widget _buildSupportInfo() {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.0),
          decoration: BoxDecoration(color: AppColors.yellowAmber, shape: BoxShape.circle),
          child: getSvgImage(ImagePath.callIconSvg, height: Get.height * 0.03, width: Get.width * 0.02),
        ),
        Spacing.width(5),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonText(text: AppTexts.getInTouch, fontSize: 8, color: AppColors.buttonColor, fontWeight: AppFontWeights.normal),
            CommonText(text: "+91 6548 2365", fontSize: 8, color: AppColors.buttonColor, fontWeight: AppFontWeights.semiBold),
          ],
        ),
        // SizedBox(width: Get.width * 0.015),
      ],
    );
  }

  Widget _buildIconWithBadge(String image, int count, Color badgeColor,void Function()? onTap) {
    return GestureDetector(onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(padding: EdgeInsets.all(Get.width * 0.01), decoration: BoxDecoration(color: AppColors.backGroundColor, shape: BoxShape.circle), child: getSvgImage(image, height: Get.height * 0.03, width: Get.width * 0.01)),
          if (count > 0)
            Positioned(
              right: -Get.width * 0.007,
              top: -Get.height * 0.01,
              child: Container(
                padding: EdgeInsets.all(Get.width * 0.004),
                decoration: BoxDecoration(color: badgeColor, shape: BoxShape.circle, border: Border.all(color: AppColors.backGroundColor, width: Get.width * 0.002)),
                constraints: BoxConstraints(minWidth: Get.width * 0.02, minHeight: Get.height * 0.02),
                child: Text(
                  count.toString(),
                  style: TextStyle(color: AppColors.backGroundColor, fontSize: Get.width * 0.01, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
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

  void _updateCustomerType(bool isBusiness) {
    final profile = profileController.profileData.value;
    if (profile != null) {
      profileController.updateProfileData(
        firstName: profile.firstName,
        lastName: profile.lastName,
        email: profile.email ?? '',
        mobile: profile.mobile,
        address: profile.address ?? '',
        city: profile.city,
        province: profile.province,
        postalCode: profile.postalCode,
        country: profile.country,
        industry: profile.industry ?? '',
        customerType: isBusiness ? "b2b" : "b2c",
        shouldNavigateBack: false,
        showSnackbar: false,
      );
    }
  }
}

