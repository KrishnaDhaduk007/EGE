import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/customer/mobile/screens/profile/customer_mobile_transaction_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/profile/customer_profile_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/address/address_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/notification/notification_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/notification/push_notification_screen.dart';
import 'package:ege_main_app/delivery/controller/profile/delivery_edit_profile_screen.dart';
import 'package:ege_main_app/farmer/screen/get_help/farmer_get_help_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerMobileSettingsScreen extends StatelessWidget {
  const CustomerMobileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        title: AppTexts.setting,
        showGradient: true,
        leading: InkWell(
          onTap: () {
            Get.offAll(CustomerProfileScreen());
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        actions: [],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacing.height(8),
              CommonText(
                text: AppTexts.general,
                color: AppColors.blueLightGray,
                fontSize: AppDimensions.fontXMedium,
                fontWeight: AppFontWeights.originalBold,
              ),
              Spacing.height(20),
              ..._buildSettingItem(
                ImagePath.personSvg,
                AppTexts.accountSetting,
                onTap: () {
                  Get.to(() => DeliveryEditProfileScreen());
                },
              ),
              ..._buildSettingItem(
                ImagePath.location,
                AppTexts.addressList,
                onTap: () {
                  Get.to(() => CustomerAddressScreen());
                },
              ),
              ..._buildSettingItem(ImagePath.paymentCardSvg, AppTexts.managePayment, onTap: () {
                Get.to(() => CustomerMobileTransactionScreen());
              }, isLastItem: true),
              Spacing.height(20),
              CommonText(
                text: AppTexts.setting,
                color: AppColors.blueLightGray,
                fontSize: AppDimensions.fontXMedium,
                fontWeight: AppFontWeights.originalBold,
              ),
              Spacing.height(20),
              ..._buildSettingItem(
                ImagePath.location,
                AppTexts.notifications,
                isLastItem: true,
                onTap: () {
                  Get.to(NotificationScreen());
                },
              ),

              /// Language Section hide
              // ..._buildSettingItem(
              //   "language.svg",
              //   'Language',
              //   onTap: () {
              //     Get.to(LanguageScreen());
              //   },
              // ),
              Spacing.height(20),
              CommonText(
                text: AppTexts.others,
                color: AppColors.blueLightGray,
                fontSize: AppDimensions.fontXMedium,
                fontWeight: AppFontWeights.originalBold,
              ),
              Spacing.height(20),
              ..._buildSettingItem(ImagePath.questionCircleOutlined, AppTexts.getHelp, onTap: () {
                Get.to(() => GetHelpScreen());
              }),
              ..._buildSettingItem(ImagePath.lockSvg, AppTexts.privacyAndPolicy, onTap: () {
                launchURL(ApiConstant.privacyUrl);
              }),
              ..._buildSettingItem(ImagePath.star, AppTexts.rateUs, onTap: () {}, isLastItem: true),
              // ..._buildSettingItem("star.svg", 'No Connection Widget', onTap: () {
              //   Get.to(NoConnectionWidget());
              // }, isLastItem: true),
              // ..._buildSettingItem("star.svg", 'Error 404 Widget', onTap: () {
              //   Get.to(Error404Screen());
              // }, isLastItem: true),
              // ..._buildSettingItem("star.svg", 'No Results Widget', onTap: () {
              //   Get.to(NoResultsWidget(searchText: "FSFSD", onTryAnotherKeyword: () {}));
              // }, isLastItem: true),
              // ..._buildSettingItem("star.svg", 'Server Down Widget', onTap: () {
              //   Get.to(ServerDownWidget());
              // }, isLastItem: true),
              // ..._buildSettingItem("star.svg", 'Cancel Order Screen', onTap: () {
              //   Get.to(CancelOrderScreen());
              // }, isLastItem: true),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildSettingItem(
    String icon,
    String title, {
    required VoidCallback onTap,
    bool isLastItem = false,
  }) {
    return [
      GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingMedium),
          child: Row(
            children: [
              getSvgImage(icon, color: AppColors.blueLightGray, height: 21.h, width: 21.w),
              Spacing.width(16),
              CommonText(
                text: title,
                color: AppColors.buttonColor,
                fontSize: AppDimensions.fontMedium,
                fontWeight: FontWeight.w500,
              ),
              const Spacer(),
              Icon(Icons.arrow_forward_ios, size: 16.r, color: AppColors.blueLightGray),
            ],
          ),
        ),
      ),
      Spacing.height(3),
      if (!isLastItem) Divider(color: AppColors.blueLightGray.withOpacity(0.4), height: 1.h),
      Spacing.height(3),
    ];
  }
}
