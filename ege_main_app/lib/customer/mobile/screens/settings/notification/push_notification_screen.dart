import 'package:ege_main_app/customer/controller/settings/settings_controller.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';

/// add new N. 01/06
class PushNotificationScreen extends StatelessWidget {
  PushNotificationScreen({super.key});

  final SettingsController controller = Get.put(SettingsController());

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                "Notifications settings",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Spacing.width(10),
              getSvgImage("alert-circle.svg")
            ],
          ),
          Spacing.height(50),
          CommonText(
            text: "Activity",
            color: AppColors.blueLightGray,
            fontSize: AppDimensions.fontXMedium,
            fontWeight: FontWeight.w700,
          ),
          Spacing.height(24),
          _notificationTile('Order Status', controller.orderStatus),
          _notificationTile('Offers', controller.offers),
          _notificationTile('New Updates', controller.newUpdates),
          _notificationTile('Subscriptions', controller.subscriptions),
          _notificationTile('Login Alerts', controller.loginAlerts,
              isLast: true),
          CommonText(
            text: "Promo",
            color: AppColors.blueLightGray,
            fontSize: AppDimensions.fontXMedium,
            fontWeight: FontWeight.w700,
          ),
          Spacing.height(24),
          _notificationTile(
            'Recommendations',
            controller.recommendations,
            isLast: true,
            subTitle: "Enjoy special marked shop shipping discounts.",
            isSubText: true,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              CommonButton(
                text: "Save Changes",padding: EdgeInsets.symmetric(horizontal: 30),
                fontSize: 10,height: 35,
                textColor: AppColors.backGroundColor,
                backgroundColor: AppColors.buttonColor,
                onPressed: () {},
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _notificationTile(String title, RxBool rxValue,
      {String subTitle = "", bool isLast = false, bool isSubText = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: title,
                    color: AppColors.buttonColor,
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: FontWeight.w700,
                  ),
                  if (isSubText)
                    Padding(
                      padding:
                          EdgeInsets.only(top: AppDimensions.paddingSmall - 6),
                      child: CommonText(
                        text: subTitle,
                        color: AppColors.blueLightGray,
                        fontSize: AppDimensions.fontSmall - 2,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                ],
              ),
            ),
            Obx(() => FlutterSwitch(
                  value: rxValue.value,
                  onToggle: (val) => rxValue.value = val,
                  activeColor: AppColors.darkOrange,
                  inactiveColor: AppColors.lightGray,
                  toggleColor: AppColors.backGroundColor,
                  width: 44.0.w,
                  height: 24.0.h,
                  toggleSize: 24.0,
                  borderRadius: 30.0,
                  padding: 2.0,
                  showOnOff: false,
                )),
          ],
        ),
        Spacing.height(18),
        if (!isLast)
          Divider(color: AppColors.blueLightGray.withOpacity(0.2), height: 1.h),
        Spacing.height(18),
      ],
    );
  }
}
