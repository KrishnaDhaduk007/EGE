import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/screen/setting_general/setting_general_screen.dart';
import 'package:ege_main_app/farmer/screen/settings_menu/setting_edit_profile_screen.dart';
import 'package:ege_main_app/farmer/screen/settings_menu/setting_password_screen.dart';
import 'package:ege_main_app/farmer/screen/settings_menu/setting_payment_billing_screen.dart';
import 'package:ege_main_app/farmer/screen/settings_menu/setting_push_notifications_screen.dart';
import 'package:ege_main_app/farmer/screen/settings_menu/setting_taxes_duties_screen.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../controller/setting/setting_controller.dart';

class SettingsMenuScreen extends StatefulWidget {
  const SettingsMenuScreen({super.key});

  @override
  State<SettingsMenuScreen> createState() => _SettingsMenuScreenState();
}

class _SettingsMenuScreenState extends State<SettingsMenuScreen> {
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
        profileOnTap: () {
          _showMenuDialog(context);
        },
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
                text: 'Settings',
                fontSize: AppDimensions.fontLarge,
                fontWeight: FontWeight.bold,
                color: AppColors.buttonColor,
                // color: AppColors.backGroundColor,
              ),
              Spacing.height(20),
              SettingsItem(
                icon: Icons.person_outline,
                title: 'Personal Information',
                subtitle: 'Edit your personal information',
                onTap: () {
                  Get.to(SettingEditProfileScreen());
                },
              ),
              SettingsItem(
                icon: Icons.settings_outlined,
                title: 'General',
                subtitle: 'Manage general app preferences',
                onTap: () {
                  Get.to(SettingGeneralScreen());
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
                title: 'Payment & Billing',
                subtitle: 'Manage your payment methods & billing info',
                onTap: () {
                  Get.to(SettingPaymentBillingScreen());
                },
              ),
              SettingsItem(
                icon: Icons.copy,
                title: 'Taxes & Duties',
                subtitle: 'View and manage taxes & duties',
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
                title: 'Password',
                subtitle: 'Change or update your password',
                onTap: () {
                  Get.to(SettingPasswordScreen());
                },
              ),
              SettingsItem(
                icon: Icons.notifications_outlined,
                title: 'Push Notifications',
                subtitle: 'Customize your notification settings',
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

  RxBool rxValue = false.obs;
  void _showMenuDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          alignment: Alignment.topRight,
          insetPadding: EdgeInsets.only(left: 80.w, right: 20.w, top: 50.h),
          backgroundColor: Colors.transparent,
          child: Container(
            // width: MediaQuery.of(context).size.width * 0.8,
            decoration: BoxDecoration(
              color: AppColors.backGroundColor,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(14.r),
                  decoration: BoxDecoration(
                    color: AppColors.backGroundColor,//Color(0xffF9FAFB),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(12.r),
                      topRight: Radius.circular(12.r),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.account_circle_outlined,
                        color: AppColors.buttonColor,
                      ),
                      Spacing.width(10),
                      CommonText(
                        text: 'My Profile',
                        fontSize: AppDimensions.fontMedium,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding:EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    children: [
                      _buildDialogItem(
                        icon: Icons.store_outlined,
                        title: 'Manage Store',
                        onTap: () {
                          Navigator.pop(context);
                        },
                      ),
                      // _buildDialogItem(
                      //   icon: Icons.dark_mode_outlined,
                      //   title: 'Dark Mode',
                      //   onTap: () {
                      //     // Handle dark mode toggle
                      //   },
                      //   trailing: Obx(() => FlutterSwitch(
                      //         value: rxValue.value,
                      //         onToggle: (val) => rxValue.value = val,
                      //         activeColor: AppColors.darkOrange,
                      //         inactiveColor: AppColors.lightGray,
                      //         toggleColor: AppColors.backGroundColor,
                      //         width: 44.0.w,
                      //         height: 24.0.h,
                      //         toggleSize: 24.0,
                      //         borderRadius: 30.0,
                      //         padding: 2.0,
                      //         showOnOff: false,
                      //       )),
                      // ),
                      _buildDialogItem(
                        icon: Icons.logout,
                        title: 'Log Out',
                        onTap: () {
                          Navigator.pop(context);
                          fSettingController.logoutUser();
                          // _showLogoutConfirmation(context);
                        },
                        titleColor: Colors.red,
                      ),
                      const Divider(height: 20),
                      _buildDialogItem(
                        icon: Icons.privacy_tip_outlined,
                        title: 'Privacy Policy',
                        onTap: () {
                          launchURL(ApiConstant.privacyUrl);
                        },
                      ),
                      _buildDialogItem(
                        icon: Icons.info_outline,
                        title: 'About',
                        onTap: () {
                          launchURL(ApiConstant.aboutUrl);
                          },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDialogItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? titleColor,
    Widget? trailing,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: titleColor ?? AppColors.slateGray,
            ),
            Spacing.width(12),
            Expanded(
              child: CommonText(
                text: title,
                fontSize: AppDimensions.fontMedium,
                color: titleColor ?? AppColors.slateGray,
              ),
            ),
            if (trailing != null) trailing,
          ],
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
