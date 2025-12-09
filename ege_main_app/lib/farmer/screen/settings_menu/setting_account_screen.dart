import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/controller/setting/setting_controller.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../background_container_screen.dart';

class SettingAccountScreen extends StatefulWidget {
  const SettingAccountScreen({super.key});

  @override
  State<SettingAccountScreen> createState() => _SettingAccountScreenState();
}

class _SettingAccountScreenState extends State<SettingAccountScreen> {
  final FSettingController fSettingController = Get.put(FSettingController());

  @override
  void initState() {
    super.initState();
    fSettingController.getFAccountSettingData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.gray,
        appBar: FCommonAppBar(
          shadowColor: AppColors.borderColor,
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
          child: Obx(
            () => fSettingController.isAccountLoading.value
                ? Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                    child: Padding(
                      padding: AppDimensions.paddingAllXMedium,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.backGroundColor,
                              borderRadius:
                                  BorderRadiusDirectional.circular(12),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(16.r),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CommonText(
                                    text: AppTexts.accountSetting, //'Get Paid',
                                    fontSize: AppDimensions.fontLarge,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  Spacing.height(5),
                                  CommonText(
                                    text: AppTexts.viewAndUpdateAccountDetails, //'Direct to Local Bank (GBP) - Account ending in 3230',
                                    fontSize: AppDimensions.fontMedium,
                                    color: AppColors.slateGray,
                                    fontWeight: AppFontWeights.medium,
                                  ),
                                  Spacing.height(25),
                                  CommonText(
                                    text: AppTexts.firstName,
                                    fontSize: AppDimensions.fontMedium,
                                    fontWeight: AppFontWeights.medium,
                                    color: AppColors.slateGray,
                                  ),
                                  Spacing.height(8),
                                  FCustomTextField(
                                    controller:
                                        fSettingController.aFirstNameCtrl,
                                    hintText: AppTexts.firstName,
                                    fillColor: AppColors.gray,
                                    fillColorCheck: true,
                                    focusedPrefixIconColor:
                                        AppColors.buttonColor,
                                    focusedBorderColor: Colors.transparent,
                                    keyboardType: TextInputType.name,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return AppTexts.pleaseEnterFirstName;
                                      }
                                      return null;
                                    },
                                    onChanged: (_) =>
                                        fSettingController.checkIfChanged(),
                                  ),
                                  Spacing.height(20),
                                  CommonText(
                                    text: AppTexts.lastName,
                                    fontSize: AppDimensions.fontMedium,
                                    fontWeight: AppFontWeights.medium,
                                    color: AppColors.slateGray,
                                  ),
                                  Spacing.height(8),
                                  FCustomTextField(
                                    controller:
                                        fSettingController.aLastNameController,
                                    hintText: AppTexts.lastName,
                                    fillColor: AppColors.gray,
                                    fillColorCheck: true,
                                    focusedPrefixIconColor:
                                        AppColors.buttonColor,
                                    focusedBorderColor: Colors.transparent,
                                    keyboardType: TextInputType.name,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return AppTexts.pleaseEnterLastName;
                                      }
                                      return null;
                                    },
                                    onChanged: (_) =>
                                        fSettingController.checkIfChanged(),
                                  ),
                                  Spacing.height(20),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      CommonText(
                                        text: AppTexts.email,
                                        fontSize: AppDimensions.fontMedium,
                                        fontWeight: AppFontWeights.medium,
                                        color: AppColors.slateGray,
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          fSettingController.isEmailEditable.value = !fSettingController.isEmailEditable.value;
                                        },
                                        child: Obx(() => CommonText(
                                          text: fSettingController.isEmailEditable.value ? AppTexts.cancel : AppTexts.change,
                                          // text: 'Change',
                                          fontSize: AppDimensions.fontMedium,
                                          fontWeight: AppFontWeights.bold,
                                          color: AppColors.pinkMagenta, //slateGray,
                                        ),)
                                      ),
                                    ],
                                  ),
                                  Spacing.height(8),
                                  FCustomTextField(
                                    controller:
                                        fSettingController.aEmailController,
                                    hintText: AppTexts.email,
                                    fillColor: AppColors.gray,
                                    fillColorCheck: true,
                                    focusedPrefixIconColor:
                                        AppColors.buttonColor,
                                    focusedBorderColor: Colors.transparent,
                                    keyboardType: TextInputType.name,
                                    enabled: fSettingController.isEmailEditable.value,
                                    onChanged: (_) =>
                                        fSettingController.checkIfChanged(),
                                  ),
                                  Spacing.height(20),
                                  CommonText(
                                    text: AppTexts.phoneNumberOptional,
                                    fontSize: AppDimensions.fontMedium,
                                    fontWeight: AppFontWeights.medium,
                                    color: AppColors.slateGray,
                                  ),
                                  Spacing.height(8),
                                  FCustomTextField(
                                    controller: fSettingController.aMobileNubCtrl,
                                    hintText: AppTexts.number,
                                    fillColor: AppColors.gray,
                                    fillColorCheck: true,
                                    focusedPrefixIconColor:
                                        AppColors.buttonColor,
                                    focusedBorderColor: Colors.transparent,
                                    keyboardType: TextInputType.number,
                                    onChanged: (_) =>
                                        fSettingController.checkIfChanged(),
                                  ),
                                  Spacing.height(20),
                                  Obx(() => CommonButton(
                                        width: double.infinity,
                                        text: fSettingController.fAccountSettingList.value == null ? AppTexts.createAccount : AppTexts.saveChanges,
                                        backgroundColor: fSettingController.isChangedMode.value ? AppColors.pinkMagenta : AppColors.lightPinkMagenta,
                                      onPressed: () {
                                        if(fSettingController.isChangedMode.value){
                                          fSettingController.saveAccountData();
                                        }
                                      },
                                        // onPressed: fSettingController
                                        //         .isChangedMode.value
                                        //     ? () => fSettingController
                                        //         .saveAccountData()
                                        //     : (){},
                                      ))
                                  // Obx(() => CommonButton(
                                  //   width: double.infinity,
                                  //   text: "Save Changes",
                                  //   backgroundColor: fSettingController.isChangedMode.value
                                  //       ? AppColors.pinkMagenta
                                  //       : AppColors.lightPinkMagenta,
                                  //   onPressed: fSettingController.isChangedMode.value
                                  //       ? () => fSettingController.putFAccountSettingData()
                                  //       : () {},
                                  // )),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
          ),
        ));
  }
}
