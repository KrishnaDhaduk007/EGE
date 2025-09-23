import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/background_container_screen.dart';
import 'package:ege_main_app/farmer/controller/setting/setting_controller.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SettingPasswordScreen extends StatefulWidget {
  const SettingPasswordScreen({super.key});

  @override
  State<SettingPasswordScreen> createState() => _SettingPasswordScreenState();
}

class _SettingPasswordScreenState extends State<SettingPasswordScreen> {
  final FSettingController fSettingController = Get.put(FSettingController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray,
      appBar: FCommonAppBar(
        shadowColor: AppColors.borderColor,
        backgroundColor: AppColors.pinkMagenta,//backGroundColor,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(
              Icons.menu,
              color: AppColors.backGroundColor,
            ),
            onPressed: () {
              Get.back();
              // Scaffold.of(context).openDrawer();
            },
          ),
        ),
        title: '',
        // actions: [
        //   getSvgImage('mail.svg', color: AppColors.buttonColor),
        //   Spacing.width(12),
        //   InkWell(
        //     onTap: () {
        //       Get.to(FNotificationsScreen());
        //     },
        //     child: getSvgImage(
        //       'notification.svg',
        //       color: AppColors.buttonColor,
        //       height: 20,
        //       width: 20,
        //     ),
        //   ),
        //   Spacing.width(12),
        //   InkWell(
        //     child: getAssetImage("avatar.png", height: 35, width: 35),
        //     onTap: () {},
        //   ),
        //   Spacing.width(12),
        // ],
      ),
      drawer: const CommonDrawer(),
      body: BackgroundContainer(
        child: SingleChildScrollView(
          child: Padding(
            padding: AppDimensions.paddingAllXMedium,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.backGroundColor,
                    borderRadius: BorderRadiusDirectional.circular(12),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(16.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonText(
                          text: 'Password',
                          fontSize: AppDimensions.fontLarge,
                          fontWeight: FontWeight.bold,
                        ),
                        Spacing.height(5),
                        CommonText(
                          text: 'Change or view your password.',
                          fontSize: AppDimensions.fontMedium,
                          color: AppColors.slateGray,
                          fontWeight: AppFontWeights.medium,
                        ),
                        Spacing.height(30),
                        CommonText(
                          text: 'Old password',
                          fontSize: AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.medium,
                          color: AppColors.slateGray,
                        ),
                        Spacing.height(8),
                        FCustomTextField(
                          controller: fSettingController.oldPasswordCtrl,
                          hintText: '',
                          suffixIconColor: AppColors.slateGray,
                          isPassword: true,
                          fillColorCheck: true,
                          fillColor: AppColors.gray,
                          focusedBorderColor:AppColors.pinkMagenta,// AppColors.greenColor,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            if (value.length < 8) {
                              return 'Your password needs to be at least 8 characters long. Includes some words and phrases to make it even safer';
                            }
                            return null;
                          },
                          onChanged: (_) => fSettingController.validateFields(),
                        ),
                        Obx(() => fSettingController.errorMessage.value.isNotEmpty
                            ? Padding(
                          padding: EdgeInsets.only(top: 6),
                          child: CommonText(
                            text: fSettingController.errorMessage.value,
                            fontSize: 12,
                            color: Colors.red,
                          ),
                        )
                            : SizedBox.shrink()),
                        Spacing.height(20),
                        CommonText(
                          text: 'New password',
                          fontSize: AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.medium,
                          color: AppColors.slateGray,
                        ),
                        Spacing.height(8),
                        FCustomTextField(
                          controller: fSettingController.newPasswordCtrl,
                          hintText: '',
                          suffixIconColor: AppColors.slateGray,
                          isPassword: true,
                          fillColorCheck: true,
                          fillColor: AppColors.gray,
                          focusedBorderColor: AppColors.pinkMagenta,//AppColors.greenColor,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            if (value.length < 8) {
                              return 'Your password needs to be at least 8 characters long. Includes some words and phrases to make it even safer';
                            }
                            return null;
                          },
                          onChanged: (_) => fSettingController.validateFields(),
                        ),
                        Obx(() => fSettingController.newPasswordError.value.isNotEmpty
                            ? Padding(
                          padding: EdgeInsets.only(top: 6),
                          child: CommonText(
                            text: fSettingController.newPasswordError.value,
                            fontSize: 12,
                            color: Colors.red,
                          ),
                        )
                            : CommonText(
                          text: 'Minimum 6 characters',
                          fontSize: AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.medium,
                          color: AppColors.slateGray,
                        )),
                        Spacing.height(20),
                        CommonText(
                          text: 'Confirm password',
                          fontSize: AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.medium,
                          color: AppColors.slateGray,
                        ),
                        Spacing.height(8),
                        FCustomTextField(
                          controller: fSettingController.confirmPasswordCtrl,
                          hintText: '',
                          suffixIconColor: AppColors.slateGray,
                          isPassword: true,
                          fillColorCheck: true,
                          fillColor: AppColors.gray,
                          focusedBorderColor: AppColors.pinkMagenta,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please confirm your password';
                            }
                            if (value != fSettingController.newPasswordCtrl.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                          onChanged: (_) => fSettingController.validateFields(),
                        ),
                        Obx(() => fSettingController.confirmPasswordError.value.isNotEmpty
                            ? Padding(
                          padding: EdgeInsets.only(top: 6),
                          child: CommonText(
                            text: fSettingController.confirmPasswordError.value,
                            fontSize: 12,
                            color: Colors.red,
                          ),
                        )
                            : SizedBox.shrink()),

                        Spacing.height(30),
                        Obx(() => CommonButton(
                          width: double.infinity,
                          text: "Save Changes",
                          fontSize: 13,
                          isLoading: fSettingController.isPasswordLoading.value,
                          backgroundColor: fSettingController.isSaveEnabled.value
                              ? AppColors.pinkMagenta
                              : AppColors.lightPinkMagenta,

                          onPressed: () {
                            if(fSettingController.isSaveEnabled.value){
                              fSettingController.changePassword();
                            }
                          }
                        ))
                      ]
                    )
                  )
                )
              ]
            )
          )
        )
      ),
    );
  }
}
