/// add new N. 01/06
import 'package:ege_main_app/customer/controller/settings/settings_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/address/pin_point_screen.dart';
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
  _NewAddressScreenState createState() => _NewAddressScreenState();
}

class _NewAddressScreenState extends State<NewAddressScreen> {
  final SettingsController controller = Get.put(SettingsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        title: widget.isEditAddress ? "Edit Address" : "New Address",
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: const Icon(
            Icons.arrow_back,
            color: AppColors.buttonColor,
          ),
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
                hintText: 'Full Name',
                focusedPrefixIconColor: AppColors.buttonColor,
                keyboardType: TextInputType.name,
                validator: (Name) {
                  if (Name == null || Name.trim().isEmpty) {
                    return 'Full Name is required';
                  }
                  if (Name.trim().length < 3) {
                    return 'Full Name must be at least 3 characters';
                  }
                  return null;
                },
              ),
              Spacing.height(16),
              CustomTextField(
                controller: controller.phoneController,
                hintText: 'Phone number',
                focusedPrefixIconColor: AppColors.buttonColor,
                keyboardType: TextInputType.number,
                suffixIconWidget: Padding(
                  padding: EdgeInsets.all(14.0.r),
                  child: getSvgImage("phone_dial.svg", color: AppColors.buttonColor, height: 16.h, width: 16.w),
                ),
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
              Spacing.height(16),
              CustomTextField(
                controller: controller.addressController,
                hintText: 'Full address',
                focusedPrefixIconColor: AppColors.buttonColor,
                keyboardType: TextInputType.number,
                validator: (address) {
                  if (address == null || address.isEmpty) {
                    return 'Please enter address';
                  }
                  if (address.length < 5) {
                    return 'Please enter a valid address';
                  }
                  return null;
                },
              ),
              Spacing.height(16),
              CustomTextField(
                controller: controller.cityController,
                hintText: 'City',
                prefixIconColor: AppColors.blueLightGray,
                keyboardType: TextInputType.number,
                validator: (city) {
                  if (city == null || city.isEmpty) {
                    return 'Please enter city';
                  }
                  if (city.length < 2) {
                    return 'Please enter a valid city';
                  }
                  return null;
                },
              ),
              Spacing.height(16),
              CustomTextField(
                controller: controller.stateNAController,
                hintText: 'State',
                focusedPrefixIconColor: AppColors.buttonColor,
                keyboardType: TextInputType.text,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter state';
                  }
                  return null;
                },
              ),
              Spacing.height(16),
              _selectPinPointTile(),
              Spacing.height(16),
              _mapPreviewCard(),
              Spacing.height(12),
              Obx(() => CommonButton(
                width: double.infinity,
                text: controller.isAddingAddress.value 
                  ? (widget.isEditAddress ? 'Updating...' : 'Saving...') 
                  : 'Save',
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
              text: "Select pin point",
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
    return Container(
      height: 150.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: MapPreviewCard(
        latitude: 28.6139,
        longitude: 77.2090,
        // markerLabel: 'Delhi',
        height: 150,
        borderRadius: 12,
      ),
    );
  }
}
