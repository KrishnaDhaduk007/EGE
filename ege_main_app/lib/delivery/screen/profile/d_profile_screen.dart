import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/profile/mobile_edit_profile_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/notification/notification_screen.dart';
import 'package:ege_main_app/customer/widgets/custom_rating_bar.dart';
import 'package:ege_main_app/delivery/screen/bank/d_add_bank_screen.dart';
import 'package:ege_main_app/delivery/screen/delivery/delivery_history_screen.dart';
import 'package:ege_main_app/delivery/screen/delivery_zone/delivery_zone_screen.dart';
import 'package:ege_main_app/farmer/screen/get_help/get_help_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/widgets/menu_list/common_menu_item_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

/// Added 03/09
class DeliveryProfileScreen extends StatelessWidget {
  DeliveryProfileScreen({super.key});

  final ProfileController profileController = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        showGradient: true,
        title: "",
        actions: [],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
        child: Column(
          children: [
            Center(
              child: Container(
                height: 80.h,
                width: 80.w,
                decoration: BoxDecoration(
                    color: AppColors.backGroundColor,
                    shape: BoxShape.circle,
                    image: DecorationImage(
                        image: NetworkImage(
                            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSg5rJ9bo6bWmO5V55oahnFe3fH8B38cp6guQ&s"))),
              ),
            ),
            Spacing.height(30),
            Obx(() => CustomRatingBar(
              currentRating: profileController.rating2.value,
              onRatingChanged: (rating) {},
              allowHalfRating: true,
              size: 23.r,
              activeColor: AppColors.darkOrange,
              isReadOnly: true,
              inactiveColor: Colors.transparent,
            )),
            Spacing.height(60),
            CommonMenuItemBar(
              image: "profile.svg",
              title: "Edit Profile",
              onTap: () {
                Get.to(() => MobileEditProfileScreen());
              },
            ),
            CommonMenuItemBar(
              image: "location.svg",
              title: "Set Delivery Zone",
              onTap: () {
                Get.to(() => DeliveryZoneScreen());
              },
            ),
            CommonMenuItemBar(
              image: "money-send.svg",
              title: "Bank Detail",
              onTap: () {
                Get.to(() => AddBankScreen());
              },
            ),
            CommonMenuItemBar(
              image: "notification_icon.svg",
              title: "Notifications",
              onTap: () {
                Get.to(() => NotificationScreen());
              },
            ),
            CommonMenuItemBar(
              image: "box.svg",
              title: "Order History",
              onTap: () {
                Get.to(() => DeliveryHistoryScreen());
              },
            ),
            CommonMenuItemBar(
              image: "question-circle-outlined.svg",
              title: "Get Help",
              isLast: true,
              onTap: () {
                Get.to(() => GetHelpScreen());
              },
            ),
          ],
        ),
      ),
    );
  }
}
