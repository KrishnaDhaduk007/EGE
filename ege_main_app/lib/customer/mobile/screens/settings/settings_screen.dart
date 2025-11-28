import 'package:ege_main_app/customer/mobile/screens/settings/address/address_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/notification/notification_screen.dart';
import 'package:ege_main_app/customer/states/cancel_order_screen.dart';
import 'package:ege_main_app/customer/states/error_404_widget.dart';
import 'package:ege_main_app/customer/states/no_connection_widget.dart';
import 'package:ege_main_app/customer/states/no_results_widget.dart';
import 'package:ege_main_app/customer/states/server_down_widget.dart';
import 'package:ege_main_app/delivery/controller/profile/delivery_edit_profile_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerSettingsScreen extends StatelessWidget {
  const CustomerSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        title: AppTexts.setting,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: const Icon(
            Icons.arrow_back,
            color: AppColors.buttonColor,
          ),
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
                fontWeight: FontWeight.w700,
              ),
              Spacing.height(20),
              ..._buildSettingItem(
                "person.svg",
                AppTexts.accountSetting,
                onTap: () {
                  Get.to(()=> DeliveryEditProfileScreen());
                },
              ),
              ..._buildSettingItem(
                "location.svg",
                AppTexts.addressList,
                onTap: () {
                  Get.to(CustomerAddressScreen());
                },
              ),
              ..._buildSettingItem("payment_card.svg", AppTexts.managePayment, onTap: () {}, isLast: true),
              Spacing.height(20),
              CommonText(
                text: AppTexts.setting,
                color: AppColors.blueLightGray,
                fontSize: AppDimensions.fontXMedium,
                fontWeight: FontWeight.w700,
              ),
              Spacing.height(20),
              ..._buildSettingItem(
                "location.svg",
                AppTexts.notifications,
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
                fontWeight: FontWeight.w700,
              ),
              Spacing.height(20),
              ..._buildSettingItem(
                "question-circle-outlined.svg",
                AppTexts.getHelp,
                onTap: () {},
              ),
              ..._buildSettingItem(
                "lock.svg",
                AppTexts.privacyAndPolicy,
                onTap: () {},
              ),
              ..._buildSettingItem("star.svg", 'Rate Us', onTap: () {}, isLast: true),
              ..._buildSettingItem("star.svg", 'No Connection Widget', onTap: () {
                Get.to(NoConnectionWidget());
              }, isLast: true),
              ..._buildSettingItem("star.svg", 'Error 404 Widget', onTap: () {
                Get.to(Error404Screen());
              }, isLast: true),
              ..._buildSettingItem("star.svg", 'No Results Widget', onTap: () {
                Get.to(NoResultsWidget());
              }, isLast: true),
              ..._buildSettingItem("star.svg", 'Server Down Widget', onTap: () {
                Get.to(ServerDownWidget());
              }, isLast: true),
              ..._buildSettingItem("star.svg", 'Cancel Order Screen', onTap: () {
                Get.to(CancelOrderScreen());
              }, isLast: true),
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
    bool isLast = false,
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
      if (!isLast) Divider(color: AppColors.blueLightGray.withOpacity(0.2), height: 1.h),
      Spacing.height(3),
    ];
  }
}
