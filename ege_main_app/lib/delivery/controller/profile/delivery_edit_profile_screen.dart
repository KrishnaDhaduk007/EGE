import 'package:ege_main_app/delivery/controller/profile/delivery_profile_controller.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/config/app_config.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';

class DeliveryEditProfileScreen extends StatefulWidget {
  const DeliveryEditProfileScreen({super.key});

  @override
  DeliveryEditProfileScreenState createState() => DeliveryEditProfileScreenState();
}

class DeliveryEditProfileScreenState extends State<DeliveryEditProfileScreen> {
  late final DeliveryProfileController controller;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    try {
      controller = Get.find<DeliveryProfileController>();
    } catch (e) {
      controller = Get.put(DeliveryProfileController(), permanent: true);
    }
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.profileData.value == null) {
        controller.getProfileData();
      }
    });
  }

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
          child: Obx(
            () {
              return controller.isProfileLoading.value
                  ? CommonLoader()
                  : Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Spacing.height(40),
                          Center(
                            child: GestureDetector(
                              onTap: () {
                                if (!controller.isProfileImageUploading.value) {
                                  controller.pickProfileImage();
                                }
                              },
                              child: Stack(
                                children: [
                                  Obx(() {
                                    final imageUrl = controller.profileImageUrl.value;
                                    final selectedFile = controller.profileImageFile.value;
                                    final error = controller.profileImageError.value;
                                    final isUploading = controller.isProfileImageUploading.value;

                                    return Container(
                                      height: 104.h,
                                      width: 104.w,
                                      decoration: BoxDecoration(
                                        color: AppColors.backGroundColor,
                                        shape: BoxShape.circle,
                                        border: Border.all(color: AppColors.lightGray, width: 2),
                                        image: !error && selectedFile != null
                                            ? DecorationImage(
                                                image: FileImage(selectedFile),
                                                fit: BoxFit.cover,
                                                onError: (exception, stackTrace) {
                                                  controller.setProfileImageError(true);
                                                },
                                              )
                                            : !error && imageUrl.isNotEmpty
                                                ? DecorationImage(
                                                    image: NetworkImage(imageUrl),
                                                    fit: BoxFit.cover,
                                                    onError: (exception, stackTrace) {
                                                      controller.setProfileImageError(true);
                                                    },
                                                  )
                                                : !error
                                                    ? DecorationImage(
                                                        image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSg5rJ9bo6bWmO5V55oahnFe3fH8B38cp6guQ&s"),
                                                        fit: BoxFit.cover,
                                                        onError: (exception, stackTrace) {
                                                          controller.setProfileImageError(true);
                                                        },
                                                      )
                                                    : null,
                                      ),
                                      child: isUploading
                                          ? Container(
                                              decoration: BoxDecoration(
                                                color: Colors.black.withOpacity(0.5),
                                                shape: BoxShape.circle,
                                              ),
                                              child: Center(
                                                child: SizedBox(
                                                  width: 30.w,
                                                  height: 30.h,
                                                  child: CircularProgressIndicator(
                                                    strokeWidth: 2,
                                                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.backGroundColor),
                                                  ),
                                                ),
                                              ),
                                            )
                                          : error
                                              ? Center(
                                                  child: Icon(
                                                    Icons.error,
                                                    color: AppColors.alertRed,
                                                    size: 40.r,
                                                  ),
                                                )
                                              : null,
                                    );
                                  }),
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: GestureDetector(
                                      onTap: () {
                                        if (!controller.isProfileImageUploading.value) {
                                          controller.pickProfileImage();
                                        }
                                      },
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
                                  ),
                                ],
                              ),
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
                                    validator: (value) => validateName(value, fieldName: AppTexts.firstName),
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
                                        if (email != null && email.trim().isNotEmpty) {
                                          if (!isValidEmail(email, isRequired: true)) {
                                            return 'Please enter valid email';
                                          }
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
                                      if (phone != null && phone.trim().isNotEmpty) {
                                        return validateMobile(phone);
                                      }
                                      return null;
                                    },
                                  ),
                                  Spacing.height(24),
                                  if (AppConfig.appFlavor == AppFlavor.delivery) ...[
                                    CommonText(
                                      text: AppTexts.pinCode,
                                      color: AppColors.blueLightGray,
                                      fontSize: AppDimensions.fontMedium,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    Spacing.height(12),
                                    CustomTextField(
                                      controller: controller.pinCodeController,
                                      hintText: AppTexts.pinCode,
                                      focusedPrefixIconColor: AppColors.buttonColor,
                                      prefixIcon: Icons.location_on_outlined,
                                      prefixIconColor: AppColors.blueLightGray,
                                      keyboardType: TextInputType.number,
                                      // maxLength: 6,
                                      validator: validatePinCode,
                                    ),
                                    Spacing.height(24),
                                  ],
                                  if (AppConfig.appFlavor == AppFlavor.delivery) ...[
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
                                        final isUploading = controller.isGovIdUploading.value;
                                        final hasExistingId = controller.governmentIdImageUrl.value.isNotEmpty;

                                        return Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Row(
                                                children: [
                                                  if (isUploading)
                                                    Container(
                                                      width: 20.w,
                                                      height: 20.h,
                                                      margin: EdgeInsets.only(right: 8.w),
                                                      child: CircularProgressIndicator(
                                                        strokeWidth: 2,
                                                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.buttonColor),
                                                      ),
                                                    )
                                                  else if (file != null)
                                                    Container(
                                                      margin: EdgeInsets.only(right: 8.w),
                                                      child: ClipRRect(
                                                        borderRadius: BorderRadius.circular(4.r),
                                                        child: Image.file(
                                                          file,
                                                          width: 50.w,
                                                          height: 35.h,
                                                          fit: BoxFit.cover,
                                                          errorBuilder: (c, e, s) => Container(
                                                            width: 50.w,
                                                            height: 35.h,
                                                            color: AppColors.lightGray,
                                                            child: Icon(
                                                              Icons.broken_image,
                                                              color: AppColors.alertRed,
                                                              size: 20.r,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                  else if (hasExistingId)
                                                    Container(
                                                      margin: EdgeInsets.only(right: 8.w),
                                                      child: Icon(
                                                        Icons.verified,
                                                        color: AppColors.buttonColor,
                                                        size: 24.r,
                                                      ),
                                                    ),
                                                  Flexible(
                                                    child: CommonText(
                                                      text: isUploading
                                                          ? 'Uploading...'
                                                          : file != null
                                                              ? 'Government ID Selected'
                                                              : hasExistingId
                                                                  ? 'Government ID (Verified)'
                                                                  : 'Select Government ID',
                                                      color: isUploading ? AppColors.blueLightGray : AppColors.buttonColor,
                                                      fontSize: AppDimensions.fontMedium,
                                                      fontWeight: AppFontWeights.medium,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            IconButton(
                                              onPressed: isUploading ? null : controller.pickGovernmentIdFromGallery,
                                              icon: Icon(
                                                Icons.photo_library,
                                                color: isUploading ? AppColors.lightGray : AppColors.slateGrayDark,
                                              ),
                                            )
                                          ],
                                        );
                                      }),
                                    ),
                                  ],
                                  Spacing.height(24),
                                  Obx(
                                    () {
                                      return CommonButton(
                                        width: double.infinity,
                                        text: AppTexts.update,
                                        isLoading: controller.isUpdateProfileLoading.value,
                                        onPressed: () {
                                          if (_formKey.currentState?.validate() ?? false) {
                                            controller.updateProfileData(
                                              email: controller.emailController.text,
                                              firstName: controller.nameController.text,
                                              mobile: controller.phoneController.text,
                                              pinCode: controller.pinCodeController.text,
                                              profileImage: controller.profileImageFile.value,
                                            );
                                          }
                                        },
                                      );
                                    },
                                  ),
                                  Spacing.height(40),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
            },
          )),
    );
  }
}
