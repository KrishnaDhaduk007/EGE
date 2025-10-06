import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';


/// add new N.
class MobileEditProfileScreen extends StatefulWidget {
  const MobileEditProfileScreen({super.key});

  @override
  _MobileEditProfileScreenState createState() => _MobileEditProfileScreenState();
}

class _MobileEditProfileScreenState extends State<MobileEditProfileScreen> {
  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        title: "Edit Profile",
        leading: InkWell(
            onTap: () {
              Get.back();
            },
            child: Icon(Icons.arrow_back, color: AppColors.buttonColor)),
        actions: [],
      ),
      body: Padding(
        padding: AppDimensions.paddingHorizontalLarge,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Spacing.height(40),
            Center(
              child: Stack(
                children: [
                  Container(
                    height: 104.h,
                    width: 104.w,
                    decoration: BoxDecoration(
                        color: AppColors.backGroundColor,
                        shape: BoxShape.circle,
                        image: DecorationImage(
                            image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSg5rJ9bo6bWmO5V55oahnFe3fH8B38cp6guQ&s"))),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(6.r),
                      decoration: BoxDecoration(
                        color: AppColors.buttonColor,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.backGroundColor,
                          width: 2.w,
                        ),
                      ),
                      child: getSvgImage(
                        "edit.svg",
                        color: AppColors.backGroundColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Spacing.height(40),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: 'Name',
                      color: AppColors.blueLightGray,
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: FontWeight.w700,
                    ),
                    Spacing.height(12),
                    CustomTextField(
                      controller: controller.nameController,
                      hintText: 'Name',
                      prefixIcon: Icons.person_2_outlined,
                      prefixIconColor: AppColors.blueLightGray,
                      focusedPrefixIconColor: AppColors.buttonColor,
                      keyboardType: TextInputType.name,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Name is required';
                        }
                        if (value.trim().length < 3) {
                          return 'Name must be at least 3 characters';
                        }
                        return null;
                      },
                    ),
                    Spacing.height(24),
                    CommonText(
                      text: 'Email',
                      color: AppColors.blueLightGray,
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: FontWeight.w700,
                    ),
                    Spacing.height(12),
                    CustomTextField(
                        controller: controller.emailController,
                        hintText: 'Email',
                        prefixIcon: Icons.email_outlined,
                        prefixIconColor: AppColors.blueLightGray,
                        focusedPrefixIconColor: AppColors.buttonColor,
                        keyboardType: TextInputType.emailAddress,
                        validator: (email) {
                          if (email == null || (!isValidEmail(email, isRequired: true))) {
                            return 'Please enter valid email';
                          }
                          return null;
                        }),
                    Spacing.height(24),
                    CommonText(
                      text: 'Phone Number',
                      color: AppColors.blueLightGray,
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: FontWeight.w700,
                    ),
                    Spacing.height(12),
                    CustomTextField(
                      controller: controller.phoneController,
                      hintText: 'Phone number',
                      focusedPrefixIconColor: AppColors.buttonColor,
                      prefixIcon: Icons.phone_android_rounded,
                      prefixIconColor: AppColors.blueLightGray,
                      keyboardType: TextInputType.number,
                      validator: (phone) {
                        if (phone == null || phone.isEmpty) {
                          return 'Please enter Phone number';
                        }
                        if (phone.length < 10) {
                          return 'Please enter valid Phone number';
                        }
                        return null;
                      },
                    ),
                    Spacing.height(24),
                    // if ((controller.profileData.value?.role.toLowerCase() ?? '').contains('delivery')) ...[
                      CommonText(
                        text: 'Government ID',
                        color: AppColors.blueLightGray,
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: FontWeight.w700,
                      ),
                      Spacing.height(12),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        height: 60.h,
                        decoration: BoxDecoration(
                          color: AppColors.backGroundColor,
                          borderRadius: BorderRadius.circular(30.r),
                          border: Border.all(color: AppColors.lightGray, width: 1.5.w),
                        ),
                        child: Obx(() {
                          final file = controller.governmentIdImage.value;
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  if (file != null)
                                    Image.file(
                                      file,
                                      width: 50.w,
                                      height: 35.h,
                                      fit: BoxFit.cover,
                                      errorBuilder: (c, e, s) => Icon(Icons.broken_image, color: AppColors.alertRed),
                                    ),
                                  if (file != null) Spacing.width(8),
                                  CommonText(
                                    text: file != null ? 'Aadhar Card(Verified)' : 'Upload Government ID',
                                    color: AppColors.buttonColor,
                                    fontSize: AppDimensions.fontMedium,
                                    fontWeight: AppFontWeights.medium,
                                  ),
                                ],
                              ),
                              IconButton(
                                onPressed: controller.pickGovernmentIdImage,
                                icon: Icon(Icons.camera_alt, color: AppColors.slateGrayDark),
                              )
                            ],
                          );
                        }),
                      ),
                    Spacing.height(24),

                  ],
                ),
              ),
            ),
            CommonButton(
              width: double.infinity,
              text: 'Update',
              onPressed: () {},
            ),
            Spacing.height(40),
          ],
        ),
      ),
    );
  }
}
