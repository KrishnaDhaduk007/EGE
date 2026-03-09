import 'package:ege_main_app/customer/controller/settings/settings_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/address/pin_point_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_map_preview_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class NewAddressScreen extends StatefulWidget {
  final bool isEditAddress;
  const NewAddressScreen({super.key, this.isEditAddress = false});

  @override
  NewAddressScreenState createState() => NewAddressScreenState();
}

class NewAddressScreenState extends State<NewAddressScreen> {
  final SettingsController controller = Get.put(SettingsController());

  @override
  void initState() {
    super.initState();
    if (!widget.isEditAddress) {
      controller.clearAddressForm();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        title: widget.isEditAddress ? AppTexts.editAddress : AppTexts.newAddress,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: const Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        actions: [],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Spacing.height(24),
              CustomTextField(
                controller: controller.fullNameController,
                hintText: AppTexts.fullName,
                focusedPrefixIconColor: AppColors.buttonColor,
                textCapitalization: TextCapitalization.words,
                keyboardType: TextInputType.name,
                validator: (name) {
                  if (name == null || name.trim().isEmpty) {
                    return AppTexts.fullNameIsRequired;
                  }
                  if (name.trim().length < 3) {
                    return AppTexts.fullNameMustBeAtLeast;
                  }
                  return null;
                },
              ),
              Spacing.height(16),
              CustomTextField(
                controller: controller.phoneController,
                hintText: AppTexts.phoneNumber,
                focusedPrefixIconColor: AppColors.buttonColor,
                keyboardType: TextInputType.number,
                suffixIconWidget: Padding(
                  padding: EdgeInsets.all(14.0.r),
                  child: getSvgImage("phone_dial.svg", color: AppColors.buttonColor, height: 16.h, width: 16.w),
                ),
                validator: (phone) {
                  if (phone == null || phone.isEmpty) {
                    return AppTexts.pleaseEnterPhoneNumber;
                  }
                  if (phone.length < 10) {
                    return AppTexts.pleaseEnterValidPhoneNumber;
                  }
                  return null;
                },
              ),
              Spacing.height(16),
              CustomTextField(
                controller: controller.addressController,
                hintText: AppTexts.fullAddress,
                focusedPrefixIconColor: AppColors.buttonColor,
                keyboardType: TextInputType.streetAddress,
                textCapitalization: TextCapitalization.words,
                validator: (address) {
                  if (address == null || address.isEmpty) {
                    return AppTexts.pleaseEnterAddress;
                  }
                  if (address.length < 5) {
                    return AppTexts.pleaseEnterAValidAddress;
                  }
                  return null;
                },
              ),
              Spacing.height(16),
              Obx(() => dropdownField(
                    controller.selectedProvince.value.isEmpty ? AppTexts.pleaseSelectProvince : controller.selectedProvince.value,
                    controller.provinces,
                    (value) {
                      controller.selectedProvince.value = value!;
                      controller.updateCitiesForProvince(value);
                    },
                    hint: AppTexts.pleaseSelectProvince,
                  )),
              Spacing.height(16),
              Obx(() => dropdownField(
                    controller.selectedCity.value.isEmpty || controller.selectedCity.value == '' || controller.selectedCity.value == 'Please choose one' ? 'Please select city' : controller.selectedCity.value,
                    controller.cities,
                    (value) {
                        controller.selectedCity.value = value!;
                    },
                    hint: AppTexts.pleaseSelectCity,
                  )),
              Spacing.height(16),
              CustomTextField(
                controller: controller.pinCodeController,
                hintText: AppTexts.postalCode,
                focusedPrefixIconColor: AppColors.buttonColor,
                keyboardType: TextInputType.number,
                maxLength: 6,
                onChanged: (value) {
                  if (value.length == 6) {
                    final locationUpdated = controller.validateAndUpdateLocation(value);
                    if (locationUpdated) {
                      Constant().showCommonSnackBar(message: "Location auto-updated: ${controller.selectedProvince.value}, ${controller.selectedCity.value}", isError: false);
                    }
                  }
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return AppTexts.pleaseEnterPostalCode;
                  }
                  if (value.length != 6) {
                    return AppTexts.pleaseEnterAValidDigitPostalCode;
                  }
                  return null;
                },
              ),
              Spacing.height(16),
              _mapPreviewCard(),
              Spacing.height(12),
              Obx(() => CommonButton(
                width: double.infinity,
                text: controller.isAddingAddress.value ? (widget.isEditAddress ? '${AppTexts.updating}...' : '${AppTexts.saving}...') : AppTexts.save,
                onPressed: controller.isAddingAddress.value
                    ? null
                    : () {
                  if (widget.isEditAddress) {
                    controller.updateAddress();
                  } else {
                    controller.addAddress();
                  }
                },
              )),
              Spacing.height(40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _mapPreviewCard() {
    return Obx(() => Container(
      height: 150.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey[300]!, width: 1.w),
      ),
      child: controller.addressController.text.isEmpty && controller.selectedLatitude.value == 0.0
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.location_on_outlined, color: Colors.grey, size: 32.r),
                SizedBox(height: 8.h),
                CommonText(
                  text: 'Enter an address to see location',
                  fontSize: AppDimensions.fontSmall,
                  color: Colors.grey,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          )
        : controller.isGeocodingAddress.value
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: AppColors.buttonColor),
                  SizedBox(height: 8.h),
                  CommonText(
                    text: 'Getting location...',
                    fontSize: AppDimensions.fontSmall,
                    color: AppColors.blueGrey,
                  ),
                ],
              ),
            )
          : controller.geocodingError.value.isNotEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline, color: Colors.red, size: 24.r),
                      SizedBox(height: 8.h),
                      CommonText(
                        text: controller.geocodingError.value,
                        fontSize: AppDimensions.fontSmall,
                        color: AppColors.alertRed,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                )
              : MapPreviewCard(
                  latitude: controller.selectedLatitude.value != 0.0 
                      ? controller.selectedLatitude.value : 28.6139,
                  longitude: controller.selectedLongitude.value != 0.0 
                      ? controller.selectedLongitude.value : 77.2090,
                  height: 150.h, borderRadius: 12.r
                ),
    ));
  }

  Widget dropdownField(String value, List<String> items, ValueChanged<String?> onChanged, {String? hint}) {
    return Container(
      constraints: BoxConstraints(minWidth: 100.w, maxWidth: double.infinity),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(30.r)),
      child: DropdownButtonFormField<String>(
        value: (value.isEmpty || value == hint) ? null : (items.contains(value) ? value : null),
        hint: hint != null ?  CommonText(
          text: hint,
          color: AppColors.blueGrey,
          fontWeight: AppFontWeights.medium,
          fontSize: AppDimensions.fontXMedium,
        ) : null,
        isDense: true,
        isExpanded: true,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.r),
            borderSide: BorderSide(color: AppColors.lightGray),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.r),
            borderSide: BorderSide(color: AppColors.lightGray),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.r),
            borderSide: BorderSide(color: AppColors.lightGray),
          ),
          isDense: true,
          contentPadding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 16.h),
        ),
        icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF6B7280)),
        style: TextStyle(color: AppColors.blueColor, fontSize: AppDimensions.fontSmall),
        items: items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: SizedBox(
              width: double.infinity,
              child: CommonText(
                text: item,
                fontSize: AppDimensions.fontXMedium,
                color: AppColors.blueColor,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          );
        }).toList(),
        onChanged: onChanged,
        selectedItemBuilder: (BuildContext context) {
          return items.map((String item) {
            return SizedBox(
              width: double.infinity,
              child: CommonText(
                text: item,
                fontSize: AppDimensions.fontMedium,
                color: AppColors.blueColor,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList();
        },
      ),
    );
  }
}
