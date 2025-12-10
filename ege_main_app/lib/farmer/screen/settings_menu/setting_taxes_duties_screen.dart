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
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:get/get.dart';
import '../../background_container_screen.dart';

class SettingTaxesDutiesScreen extends StatefulWidget {
  const SettingTaxesDutiesScreen({super.key});

  @override
  State<SettingTaxesDutiesScreen> createState() => _SettingTaxesDutiesScreenState();
}

class _SettingTaxesDutiesScreenState extends State<SettingTaxesDutiesScreen> {
  final FSettingController fSettingController = Get.put(FSettingController());

  @override
  void initState() {
    super.initState();
    fSettingController.getTaxAndDutiesData();
    fSettingController.setupListeners();
  }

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
              color: AppColors.backGroundColor,//buttonColor,
            ),
            onPressed: () {
              Get.back();
              // Scaffold.of(context).openDrawer();
            },
          ),
        ),
        title: '',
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
                    borderRadius: BorderRadiusDirectional.circular(12.r),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(16.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonText(
                          text: AppTexts.taxesAndDuties,
                          fontSize: AppDimensions.fontLarge,
                          fontWeight: FontWeight.bold,
                        ),
                        Spacing.height(5),
                        CommonText(
                          text: AppTexts.manageWhereYouCollectTaxesAndDuties,
                          fontSize: AppDimensions.fontMedium,
                          color: AppColors.slateGray,
                          fontWeight: AppFontWeights.medium,
                        ),
                        Spacing.height(20),
                        Divider(
                          color: AppColors.borderColor,
                        ),
                        Spacing.height(15),
                        Obx(() {
                          final regions = fSettingController.taxAndDutiesData.value?.taxRegions ?? [];

                          if (fSettingController.getTaxDutiesLoading.value) {
                            return CommonLoader();
                          }

                          if (regions.isEmpty) {
                            return NoDataFound(message:AppTexts.noTaxRegionsFound);
                          }
                          return Column(
                            children: regions.map((region) {
                              return _buildCountrySection(
                                countryName: region.country ?? "",
                                collectingValue: region.collecting == true ? AppTexts.taxes : "-",
                                percentageValue: "${region.percentage ?? 0}%",
                                isUS: region.country == AppTexts.unitedStates,
                              );
                            }).toList(),
                          );
                        }),
                        Spacing.height(20),
                        InkResponse(
                          onTap: () {
                            _showAddRegionDialog();
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.pinkMagenta,
                              borderRadius: BorderRadius.circular(10.r)
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 14.0.h),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add, color: AppColors.backGroundColor),
                                  Spacing.width(10),
                                  CommonText(
                                    text: AppTexts.taxRegions,
                                    fontSize: AppDimensions.fontMedium,
                                    fontWeight: FontWeight.bold,color: AppColors.backGroundColor,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Spacing.height(25),
                        CommonText(
                          text: AppTexts.taxFormReview,
                          fontSize: AppDimensions.fontLarge,
                          fontWeight: FontWeight.bold,
                        ),
                        Spacing.height(8),
                        CommonText(
                          text: AppTexts.manageWhereYouCollectTaxesAndDutiesWithSpace,
                          fontSize: AppDimensions.fontSmall,
                          color: AppColors.slateGray,
                        ),
                        Spacing.height(20),
                        CommonText(
                          text: AppTexts.name,
                          fontSize: AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.medium,
                          color: AppColors.slateGray,
                        ),
                        Spacing.height(8),
                        FCustomTextField(
                          controller: fSettingController.nameCtrl,
                          hintText: AppTexts.name,
                          fillColor: AppColors.gray,
                          fillColorCheck: true,
                          focusedPrefixIconColor: AppColors.buttonColor,
                          focusedBorderColor: Colors.transparent,
                          keyboardType: TextInputType.name,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppTexts.pleaseEnterName;
                            }
                            return null;
                          },
                        ),
                        Spacing.height(20),
                        CommonText(
                          text: AppTexts.permanentResidence,
                          fontSize: AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.medium,
                          color: AppColors.slateGray,
                        ),
                        Spacing.height(8),
                        FCustomTextField(
                          controller: fSettingController.permanentResidenceCtrl,
                          hintText: AppTexts.permanentResidence,
                          fillColor: AppColors.gray,
                          fillColorCheck: true,
                          focusedPrefixIconColor: AppColors.buttonColor,
                          focusedBorderColor: Colors.transparent,
                          keyboardType: TextInputType.name,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppTexts.pleaseEnterValue;
                            }
                            return null;
                          },
                        ),
                        Spacing.height(20),
                        CommonText(
                          text: AppTexts.mailingAddress,
                          fontSize: AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.medium,
                          color: AppColors.slateGray,
                        ),
                        Spacing.height(8),
                        FCustomTextField(
                          controller: fSettingController.mailingAddressCtrl,
                          hintText: AppTexts.mailingAddress,
                          fillColor: AppColors.gray,
                          fillColorCheck: true,
                          focusedPrefixIconColor: AppColors.buttonColor,
                          focusedBorderColor: Colors.transparent,
                          keyboardType: TextInputType.name,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppTexts.pleaseEnterValue;
                            }
                            return null;
                          },
                        ),
                        Spacing.height(20),
                        CommonText(
                          text: AppTexts.treatycountry,
                          fontSize: AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.medium,
                          color: AppColors.slateGray,
                        ),
                        Spacing.height(8),
                        FCustomTextField(
                          controller: fSettingController.treatyCountryCtrl,
                          hintText: AppTexts.treatycountry,
                          fillColor: AppColors.gray,
                          fillColorCheck: true,
                          focusedPrefixIconColor: AppColors.buttonColor,
                          focusedBorderColor: Colors.transparent,
                          keyboardType: TextInputType.name,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppTexts.pleaseEnterValue;
                            }
                            return null;
                          },
                        ),
                        Spacing.height(8),
                        Obx(() {
                          return CommonButton(
                            width: double.infinity,
                            text: AppTexts.saveChanges,
                            isLoading: fSettingController.isTaxDutiesLoading.value,
                            backgroundColor: fSettingController.isFormValidTaxDuties.value
                                ? AppColors.pinkMagenta
                                : AppColors.lightPinkMagenta,
                            onPressed: () {
                              if(fSettingController.isFormValidTaxDuties.value){
                                fSettingController.postTaxAndDutiesData();
                              }
                            }
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCountrySection({
    required String countryName,
    // required IconData flagIcon,
    required String collectingValue,
    required String percentageValue,
    required bool isUS,
    // required String image,
  }) {
    String? countryCode = fSettingController.countryIsoMap[countryName]?.toLowerCase();
    String defaultFlag = 'assets/svg_image/global.svg';
    String flagPath = countryCode != null
        ? 'packages/country_icons/icons/flags/svg/$countryCode.svg'
        : defaultFlag;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Spacing.height(12),
        Row(
          children: [
            // getSvgImage(image),
            Container(
              width: 40,
              height: 35,
              decoration: BoxDecoration(
                // shape: BoxShape.circle,
                // color: AppColors.greenColor,
              ),
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: SvgPicture.asset(
                  flagPath,
                  fit: BoxFit.cover,clipBehavior: Clip.hardEdge,
                  placeholderBuilder: (context) => SvgPicture.asset(
                    defaultFlag,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Spacing.width(12),
            CommonText(
              text: countryName,
              fontSize: AppDimensions.fontMedium,
              fontWeight: AppFontWeights.semiBold
            )
          ]
        ),
        Spacing.height(15),
        Divider(
          color: AppColors.borderColor,
        ),
        Spacing.height(10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommonText(
              text: AppTexts.collecting,
              fontSize: AppDimensions.fontMedium,
              color: AppColors.slateGray,
              fontWeight: AppFontWeights.medium,
            ),
            CommonText(
              text: collectingValue,
              fontSize: AppDimensions.fontMedium,
              fontWeight: AppFontWeights.semiBold,
            ),
          ],
        ),
        Spacing.height(10),
        Divider(
          color: AppColors.borderColor,
        ),
        Spacing.height(10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommonText(
              text: AppTexts.percentage,
              fontSize: AppDimensions.fontMedium,
              color: AppColors.slateGray,
              fontWeight: AppFontWeights.medium,
            ),
            CommonText(
              text: percentageValue,
              fontSize: AppDimensions.fontMedium,
              fontWeight: AppFontWeights.semiBold,
            ),
          ],
        ),
        Spacing.height(12),
        Divider(
          color: AppColors.borderColor,
        ),
        // Spacing.height(12),
      ],
    );
  }

  void _showAddRegionDialog() {
    final TextEditingController countryCtrl = TextEditingController();
    final TextEditingController percentageCtrl = TextEditingController();
    bool isCollecting = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.backGroundColor,
              borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
            ),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Spacing.height(20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonText(
                      text: AppTexts.addTaxRegion,
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: FontWeight.bold,
                    ),
                    InkWell(
                      child: Icon(Icons.close, color: AppColors.buttonColor, size: 24),
                      onTap: () => Get.back(),
                    ),
                  ],
                ),
                Spacing.height(20),
                TypeAheadField<String>(
                  suggestionsCallback: (pattern) {
                    return fSettingController.countryIsoMap.keys.where((country) => country.toLowerCase().contains(pattern.toLowerCase())).toList();
                  },
                  itemBuilder: (context, suggestion) {
                    return ListTile(title: Text(suggestion));
                  },
                  onSelected: (suggestion) {
                    countryCtrl.text = suggestion;
                  },
                  builder: (context, textEditingController, focusNode) {
                    return TextField(
                      controller: countryCtrl,
                      focusNode: focusNode,
                      decoration: InputDecoration(
                        hintText: AppTexts.countryName,
                        hintStyle: TextStyle(
                          color: AppColors.blueGrey,
                          fontSize: AppDimensions.fontMedium,
                        ),
                        filled: true,
                        fillColor: AppColors.gray,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: BorderSide(color: AppColors.lightGray),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: BorderSide(color: AppColors.pinkMagenta),
                        ),
                      ),
                    );
                  },
                ),
                Spacing.height(10),
                FCustomTextField(
                  controller: percentageCtrl,
                  hintText: AppTexts.percentage,
                  keyboardType: TextInputType.number,
                  fillColorCheck: true,
                  fillColor: AppColors.gray,
                  focusedBorderColor: AppColors.pinkMagenta,
                  borderColor: AppColors.lightGray,
                ),
                Spacing.height(15),
                Row(
                  children: [
                    CommonText(
                      text: AppTexts.collecting,
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: FontWeight.w800,
                    ),
                    Spacing.width(15),
                    StatefulBuilder(
                      builder: (context, setState) {
                        return FlutterSwitch(
                          width: 55.0.w,
                          height: 30.0.h,
                          toggleSize: 25.0,
                          value: isCollecting,
                          activeColor: AppColors.pinkMagenta,
                          inactiveColor: AppColors.lightGray,
                          toggleColor: AppColors.backGroundColor,
                          onToggle: (value) {
                            setState(() {
                              isCollecting = value;
                            });
                          },
                        );
                      },
                    )
                  ],
                ),
                Spacing.height(40),
                CommonButton(
                  width: double.infinity,
                  text: AppTexts.save,
                  backgroundColor: AppColors.pinkMagenta,
                  onPressed: () {
                    fSettingController.addTaxRegion(
                      country: countryCtrl.text,
                      collecting: isCollecting,
                      percentage: int.tryParse(percentageCtrl.text) ?? 0,
                    );
                    Navigator.pop(context);
                  },
                ),
                Spacing.height(10),
              ],
            ),
          ),
        );
      },
    );
  }
}
