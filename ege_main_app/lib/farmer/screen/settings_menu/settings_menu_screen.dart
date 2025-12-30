import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/screen/setting_general/farmer_setting_general_screen.dart';
import 'package:ege_main_app/farmer/screen/settings_menu/setting_edit_profile_screen.dart';
import 'package:ege_main_app/farmer/screen/settings_menu/setting_password_screen.dart';
import 'package:ege_main_app/farmer/screen/settings_menu/setting_payment_billing_screen.dart';
import 'package:ege_main_app/farmer/screen/settings_menu/setting_push_notifications_screen.dart';
import 'package:ege_main_app/farmer/screen/settings_menu/setting_taxes_duties_screen.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../controller/setting/setting_controller.dart';

class FarmerSettingsMenuScreen extends StatefulWidget {
  const FarmerSettingsMenuScreen({super.key});

  @override
  State<FarmerSettingsMenuScreen> createState() => _FarmerSettingsMenuScreenState();
}

class _FarmerSettingsMenuScreenState extends State<FarmerSettingsMenuScreen> {
  final FSettingController fSettingController = Get.put(FSettingController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: FCommonAppBar(
        shadowColor: AppColors.borderColor,
        showGradient: true,
        backgroundColor: AppColors.pinkMagenta,
        // leading: IconButton(
        //   icon: Icon(
        //     Icons.menu,
        //     color: AppColors.buttonColor,
        //   ),
        //   onPressed: () {
        //     // Get.to(SettingsScreen());
        //   },
        // ),
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(
              Icons.menu,
              color: AppColors.buttonColor,
            ),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),

        title: '',
        // profileOnTap: () {
        //   _showMenuDialog(context);
        // },
        // actions: [
        //   getSvgImage('mail.svg', color: AppColors.backGroundColor),
        //   Spacing.width(12),
        //   InkWell(
        //     onTap: () {
        //       Get.to(FNotificationsScreen());
        //     },
        //     child: getSvgImage(
        //       'notification.svg',
        //       color: AppColors.backGroundColor,
        //       height: 20,
        //       width: 20,
        //     ),
        //   ),
        //   Spacing.width(12),
        //   InkWell(
        //     child: getAssetImage("avatar.png", height: 35, width: 35),
        //     onTap: () {
        //       _showMenuDialog(context);
        //     },
        //   ),
        //   Spacing.width(12),
        // ],
      ),
      drawer: const CommonDrawer(),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppDimensions.paddingAllXMedium,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText(
                text: AppTexts.settings,
                fontSize: AppDimensions.fontLarge,
                fontWeight: FontWeight.bold,
                color: AppColors.buttonColor,
                // color: AppColors.backGroundColor,
              ),
              Spacing.height(20),
              SettingsItem(
                icon: Icons.person_outline,
                title: AppTexts.personalInfo,
                subtitle: AppTexts.editYourPersonalInformation,
                onTap: () {
                  Get.to(SettingEditProfileScreen());
                },
              ),
              SettingsItem(
                icon: Icons.settings_outlined,
                title: AppTexts.general,
                subtitle: AppTexts.manageGeneralAppPreferences,
                onTap: () {
                  Get.to(FarmerSettingGeneralScreen());
                },
              ),
              // SettingsItem(
              //   icon: Icons.person_outline,
              //   title: 'Account',
              //   subtitle: 'Update your account settings',
              //   onTap: () {
              //     Get.to(SettingAccountScreen());
              //   },
              // ),
              SettingsItem(
                icon: Icons.payment_outlined,
                title: AppTexts.paymentAndBilling,
                subtitle: AppTexts.manageYourPaymentMethodsBillingInfo,
                onTap: () {
                  Get.to(SettingPaymentBillingScreen());
                },
              ),
              SettingsItem(
                icon: Icons.copy,
                title: AppTexts.taxesAndDuties,
                subtitle: AppTexts. viewAndManageTaxesDuties,
                onTap: () {
                  Get.to(SettingTaxesDutiesScreen());
                },
              ),
              /// Language Section hide
              // SettingsItem(
              //   icon: Icons.language_outlined,
              //   title: 'Languages',
              //   subtitle: 'Est arcu pharetra proin pellentesque',
              //   onTap: () {
              //     Get.to(SettingLanguagesScreen());
              //   },
              // ),
              SettingsItem(
                icon: Icons.lock_outline,
                title: AppTexts.password,
                subtitle: AppTexts.changeOrUpdateYourPassword,
                onTap: () {
                  Get.to(SettingPasswordScreen());
                },
              ),
              SettingsItem(
                icon: Icons.notifications_outlined,
                title: AppTexts.pushNotifications,
                subtitle: AppTexts.customizeYourNotificationSettings,
                onTap: () {
                  Get.to(SettingPushNotificationsScreen());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }




}

class SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const SettingsItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Container(
              width: 48.w,
              height: 48.h,
              decoration: BoxDecoration(
                color: AppColors.gray,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: AppColors.buttonColor,
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: title,
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.bold,
                  ),
                  Spacing.height(4),
                  CommonText(
                    text: subtitle,
                    fontSize: AppDimensions.fontSmall,
                    color: AppColors.blueColor,
                    fontWeight:AppFontWeights.medium,
                    // color: AppColors.slateGray,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
