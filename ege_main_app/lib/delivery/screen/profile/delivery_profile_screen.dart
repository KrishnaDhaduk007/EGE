import 'package:ege_main_app/delivery/controller/profile/delivery_profile_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/notification/notification_screen.dart';
import 'package:ege_main_app/customer/widgets/custom_rating_bar.dart';
import 'package:ege_main_app/delivery/controller/profile/delivery_edit_profile_screen.dart';
import 'package:ege_main_app/delivery/screen/bank/delivery_add_bank_screen.dart';
import 'package:ege_main_app/delivery/screen/delivery/delivery_history_screen.dart';
import 'package:ege_main_app/delivery/screen/delivery_zone/delivery_zone_screen.dart';
import 'package:ege_main_app/farmer/screen/get_help/farmer_get_help_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/menu_list/common_menu_item_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

/// Added 03/09
class DeliveryProfileScreen extends StatefulWidget {
  const DeliveryProfileScreen({super.key});

  @override
  DeliveryProfileScreenState createState() => DeliveryProfileScreenState();
}

class DeliveryProfileScreenState extends State<DeliveryProfileScreen> {
  final DeliveryProfileController deliveryProfileController = Get.put(DeliveryProfileController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (deliveryProfileController.profileData.value == null) {
        deliveryProfileController.getProfileData();
      }
    });
  }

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
        child: SingleChildScrollView(
          child: Column(
            children: [
              Obx(() {
                final profileImageUrl = deliveryProfileController.profileImageUrl.value;
                final hasError = deliveryProfileController.profileImageError.value;

                final isLoading = deliveryProfileController.isProfileLoading.value;

                if (isLoading) {
                  return Center(
                    child: Container(
                      height: 80.h,
                      width: 80.w,
                      decoration: BoxDecoration(
                        color: AppColors.lightGray,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: CommonLoader()
                      ),
                    ),
                  );
                }

                return Center(
                  child: Container(
                    height: 100.h,
                    width: 100.w,
                    decoration: BoxDecoration(
                      color: AppColors.backGroundColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.lightGray, width: 2),
                      image: !hasError && profileImageUrl.isNotEmpty
                          ? DecorationImage(
                              image: NetworkImage(profileImageUrl),
                              fit: BoxFit.cover,
                              onError: (exception, stackTrace) {
                                deliveryProfileController.setProfileImageError(true);
                              },
                            )
                          : !hasError
                          ? DecorationImage(
                              image: NetworkImage(
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSg5rJ9bo6bWmO5V55oahnFe3fH8B38cp6guQ&s"),
                              fit: BoxFit.cover,
                              onError: (exception, stackTrace) {
                                deliveryProfileController.setProfileImageError(true);
                              },
                            )
                          : null,
                    ),
                    child: hasError
                        ? Center(
                            child: Icon(
                              Icons.person,
                              color: AppColors.lightGray,
                              size: 40.r,
                            ),
                          )
                        : null,
                  ),
                );
              }),
              Spacing.height(12),
              Obx(() {
                final profileData = deliveryProfileController.profileData.value;
                final isLoading = deliveryProfileController.isProfileLoading.value;

                if (isLoading) {
                  return Container(
                    height: 20.h,
                    width: 120.w,
                    decoration: BoxDecoration(
                      color: AppColors.lightGray,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  );
                }

                final name = profileData != null ? '${profileData.firstName} ${profileData.lastName}'.trim() : '';
                return Text(
                  name,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackColor,
                  ),
                );
              }),
              Spacing.height(2),
              Obx(() {
                final profileData = deliveryProfileController.profileData.value;
                final isLoading = deliveryProfileController.isProfileLoading.value;

                if (isLoading) {
                  return Container(
                    height: 23.h,
                    width: 150.w,
                    decoration: BoxDecoration(
                      color: AppColors.lightGray,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  );
                }

                final rating = profileData?.profileRating != null
                    ? (profileData!.profileRating is double ? profileData.profileRating : double.tryParse(profileData.profileRating.toString()) ?? 0.0): 0.0;

                return CustomRatingBar(
                  currentRating: rating,
                  onRatingChanged: (rating) {},
                  allowHalfRating: true,
                  size: 25.r,
                  activeColor: AppColors.darkOrange,
                  isReadOnly: true,
                  inactiveColor: AppColors.grayColorWild,
                );
              }),
              Spacing.height(50),
              CommonMenuItemBar(
                image: "profile.svg",
                title: "Edit Profile",
                onTap: () {
                  // final controller = Get.put(deliveryProfileController, permanent: true);
                  Get.to(() => DeliveryEditProfileScreen());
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
                isLast: false,
                onTap: () {
                  Get.to(() => FarmerGetHelpScreen());
                },
              ),
              Obx(() => CommonMenuItemBar(
                image: "logout.svg",
                title: deliveryProfileController.isLogOutLoading.value ? "Logging out..." : "Logout",
                isLast: true,
                onTap: deliveryProfileController.isLogOutLoading.value ? null : () {
                  deliveryProfileController.logoutUser();
                },
              ))
            ],
          ),
        ),
      ),
    );
  }
}
