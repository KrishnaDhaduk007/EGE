import 'package:ege_main_app/customer/mobile/screens/profile/customer_mobile_carbon_Impact_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/profile/customer_mobile_transaction_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/my_order_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/customer_mobile_settings_screen.dart';
import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/delivery/controller/profile/delivery_profile_controller.dart';
import 'package:ege_main_app/farmer/screen/get_help/farmer_get_help_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerProfileScreen extends StatefulWidget {
  const CustomerProfileScreen({super.key});

  @override
  CustomerProfileScreenState createState() => CustomerProfileScreenState();
}

class CustomerProfileScreenState extends State<CustomerProfileScreen> {
  final ProfileController controller = Get.put(ProfileController());
  final DeliveryProfileController deliveryProfileController = Get.put(DeliveryProfileController());

  @override
  void initState() {

    WidgetsBinding.instance.addPostFrameCallback((_) {
        controller.getProfileData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.buttonColor,
      appBar: CommonAppBar(
        forceMaterialTransparency: true,
        iconColor: AppColors.backGroundColor,
        leading: InkWell(
            onTap: () {
              Get.back();
            },
            child: Icon(Icons.arrow_back, color: AppColors.backGroundColor)),
      ),
      body: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: Column(
              children: [
                Spacing.height(20),
                Obx(() {
                  final profileImage = controller.profileImageUrl.value;

                  return controller.isProfileLoading.value
                      ? Center(child: CommonLoader())
                      : Container(
                          height: 80.h,
                          width: 80.w,
                          decoration: BoxDecoration(
                            color: AppColors.backGroundColor,
                            shape: BoxShape.circle,
                            image: profileImage.isNotEmpty
                                ? DecorationImage(
                                    image: NetworkImage(profileImage),
                                    fit: BoxFit.cover,
                                    onError: (exception, stackTrace) {},
                                  )
                                : DecorationImage(image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSg5rJ9bo6bWmO5V55oahnFe3fH8B38cp6guQ&s"), fit: BoxFit.cover),
                          ),
                        );
                }),
                Spacing.height(16),
                Obx(() {
                  final profile = controller.profileData.value;
                  final fName = profile?.firstName ?? '';
                  final lName = profile?.lastName ?? '';
                  final firstName = fName.isNotEmpty ? fName[0].toUpperCase() + fName.substring(1).toLowerCase() : '';
                  final lastName = lName.isNotEmpty ? lName[0].toUpperCase() + lName.substring(1).toLowerCase() : '';

                  final profileName = firstName.isNotEmpty && lastName.isNotEmpty
                      ? '$firstName $lastName' : lastName.isNotEmpty ? firstName : AppTexts.loading;

                  return Column(
                    children: [
                      CommonText(text: firstName, color: AppColors.backGroundColor, fontSize: AppDimensions.fontXMedium, fontWeight: FontWeight.w700),
                      CommonText(
                        text: profile?.role != null && profile!.role.isNotEmpty ? profile.role[0].toUpperCase() + profile.role.substring(1).toLowerCase() : '',
                        color: AppColors.backGroundColor,
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.bold,
                      ),
                    ],
                  );
                }),
                // Spacing.height(8),
                // CommonButton(
                //   text: AppTexts.premiumMember,
                //   fontSize: AppDimensions.fontSmall - 4,
                //   backgroundColor: AppColors.darkOrange,
                //   textColor: AppColors.backGroundColor,
                //   height: 24.h,
                //   width: 130.w,
                //   icon: getSvgImage(ImagePath.diamondSvg, color: AppColors.backGroundColor, height: 13.h, width: 13.w),
                //   padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingSmall, vertical: AppDimensions.paddingSmall - 4),
                //   onPressed: () {},
                // ),
                Spacing.height(32),
              ],
            ),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.backGroundColor,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Spacing.height(24),
                    CommonText(
                      text: AppTexts.quickView,
                      color: AppColors.buttonColor,
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: FontWeight.w700,
                    ),
                    Spacing.height(24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildQuickAction(ImagePath.wallet, AppTexts.payment),
                        InkWell(
                          onTap: () {
                            Get.to(MyOrderScreen());
                          },
                          child: _buildQuickAction(ImagePath.boxSvg, AppTexts.lastOrder),
                        ),
                        _buildQuickAction(ImagePath.truckDeliverySvg, AppTexts.trackOrder),
                        // _buildQuickAction(ImagePath.star, AppTexts.review),
                      ],
                    ),
                    Spacing.height(32),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            _buildMenuItem(
                              image: ImagePath.walletGray,
                              title: AppTexts.transaction,
                              onTap: () {
                                Get.to(CustomerMobileTransactionScreen());
                              },
                            ),
                            _buildMenuItem(
                              image: ImagePath.lowCarbonSvg,
                              title: AppTexts.carbonImpactTitle,
                              onTap: () {
                                Get.to(CustomerMobileCarbonImpactScreen());
                              },
                            ),
                            _buildMenuItem(
                              image: ImagePath.setting,
                              title: AppTexts.settings,
                              onTap: () {
                                Get.to(CustomerMobileSettingsScreen());
                              },
                            ),
                            _buildMenuItem(
                              image: ImagePath.questionCircleOutlined,
                              title: AppTexts.getHelp,
                              isLast: true,
                              onTap: () {
                                Get.to(GetHelpScreen());
                              },
                            ),
                            _buildMenuItem(
                              image: ImagePath.questionCircleOutlined,
                              title: AppTexts.logout,
                              isLast: true,
                              onTap: () {
                                deliveryProfileController.logoutUser();
                                },
                            ),
                            Spacing.height(32),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAction(String image, String label) {
    return Column(
      children: [
        Container(padding: EdgeInsets.all(16.r), decoration: BoxDecoration(color: AppColors.lightXXGray, shape: BoxShape.circle), child: getSvgImage(image)),
        Spacing.height(10),
        CommonText(
          text: label,
          color: AppColors.buttonColor,
          fontSize: AppDimensions.fontSmall,
          fontWeight: FontWeight.w500,
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required String image,
    required String title,
    VoidCallback? onTap,
    bool isLast = false,
  }) {
    return Column(children: [
      InkWell(
          onTap: onTap,
          child: Row(children: [
            getSvgImage(image, height: 24.h, width: 24.w),
            Spacing.width(16),
            Expanded(
                child: CommonText(
              text: title,
              color: AppColors.buttonColor,
              fontSize: AppDimensions.fontMedium,
              fontWeight: FontWeight.w500,
            )),
            Icon(
              Icons.arrow_forward_ios,
              size: 20.r,
              color: AppColors.blueLightGray,
            )
          ])),
      Spacing.height(16),
      if (!isLast) Divider(height: 1.5.h, thickness: 0.8, color: AppColors.lightXGray),
      Spacing.height(16),
    ]);
  }
}
