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
              CustomTextField(
                controller: controller.cityController,
                hintText: AppTexts.city,
                prefixIconColor: AppColors.blueLightGray,
                keyboardType: TextInputType.text,
                textCapitalization: TextCapitalization.words,
                validator: (city) {
                  if (city == null || city.isEmpty) {
                    return AppTexts.pleaseEnterCity;
                  }
                  if (city.length < 2) {
                    return AppTexts.pleaseEnterAValidCity;
                  }
                  return null;
                },
              ),
              Spacing.height(16),
              CustomTextField(
                controller: controller.stateNAController,
                hintText: AppTexts.state,
                focusedPrefixIconColor: AppColors.buttonColor,
                textCapitalization: TextCapitalization.words,
                keyboardType: TextInputType.text,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return AppTexts.pleaseEnterState;
                  }
                  return null;
                },
              ),
              Spacing.height(16),
              CustomTextField(
                controller: controller.pinCodeController,
                hintText: AppTexts.pincode,
                focusedPrefixIconColor: AppColors.buttonColor,
                keyboardType: TextInputType.number,
                validator: validatePinCode,
              ),
              // Spacing.height(16),
              // _selectPinPointTile(),
              Spacing.height(16),
              _mapPreviewCard(),
              Spacing.height(12),
              Obx(() => CommonButton(
                width: double.infinity,
                text: controller.isAddingAddress.value 
                  ? (widget.isEditAddress ? '${AppTexts.updating}...' : '${AppTexts.saving}...')
                  : AppTexts.save,
                onPressed: controller.isAddingAddress.value ? null : () {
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

  // Widget _buildDropdownField() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text(
  //         'Country',
  //         style: TextStyle(
  //           fontSize: 14,
  //           color: Colors.grey[600],
  //           fontWeight: FontWeight.w500,
  //         ),
  //       ),
  //       SizedBox(height: 8),
  //       Container(
  //         decoration: BoxDecoration(
  //           color: AppColors.backGroundColor,
  //           borderRadius: BorderRadius.circular(12),
  //           border: Border.all(color: Colors.grey[300]!, width: 1),
  //         ),
  //         child: DropdownButtonHideUnderline(
  //           child: DropdownButton<String>(
  //             value: controller.selectedCountry.value,
  //             isExpanded: true,
  //             padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
  //             items: ['United States', 'Canada', 'Mexico'].map((String value) {
  //               return DropdownMenuItem<String>(
  //                 value: value,
  //                 child: Text(value),
  //               );
  //             }).toList(),
  //             onChanged: (String? newValue) {
  //               setState(() {
  //                 controller.selectedCountry.value = newValue!;
  //               });
  //             },
  //           ),
  //         ),
  //       ),
  //     ],
  //   );
  // }

  Widget _selectPinPointTile() {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PinpointScreen()),
        );
      },
      child: Container(
        // height: 56.h,
        padding: AppDimensions.paddingAllMedium,
        decoration: BoxDecoration(
            color: AppColors.backGroundColor,
            borderRadius: BorderRadius.circular(30.r),
            border: Border.all(color: AppColors.lightGray, width: 1.5.w)),
        child: Row(
          children: [
            getSvgImage("location.svg", color: AppColors.buttonColor),
            Spacing.width(10),
            CommonText(
              text: AppTexts.selectPinPoint,
              color: AppColors.buttonColor,
              fontSize: AppDimensions.fontMedium,
              fontWeight: FontWeight.w500,
            ),
            Spacer(),
            Icon(Icons.arrow_forward_ios, size: 16.r, color: AppColors.blueLightGray),
          ],
        ),
      ),
    );
  }

  Widget _mapPreviewCard() {
    return Obx(() => Container(
      height: 150.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: MapPreviewCard(
        latitude: controller.selectedLatitude.value != 0.0 
            ? controller.selectedLatitude.value 
            : 28.6139,
        longitude: controller.selectedLongitude.value != 0.0 
            ? controller.selectedLongitude.value 
            : 77.2090,
        // markerLabel: controller.selectedLatitude.value != 0.0
        //     ? 'Selected Location'
        //     : 'Default Location',
        height: 150,
        borderRadius: 12,
      ),
    ));
  }
}
