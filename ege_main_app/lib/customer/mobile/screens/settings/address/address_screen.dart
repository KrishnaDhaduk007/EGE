import 'package:ege_main_app/customer/controller/settings/settings_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/address/new_address_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_map_preview_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CAddressScreen extends StatefulWidget {
  const CAddressScreen({super.key});

  @override
  State<CAddressScreen> createState() => _CAddressScreenState();
}

class _CAddressScreenState extends State<CAddressScreen> {
  final SettingsController controller = Get.put(SettingsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        title: "Address",
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Icon(
            Icons.arrow_back,
            color: AppColors.buttonColor,
          ),
        ),
        actions: [
          InkWell(
            onTap: () {
              Get.to(NewAddressScreen(isEditAddress: true));
            },
            child: Row(
              children: [
                getSvgImage("edit.svg", color: AppColors.darkOrange, height: 20.h, width: 20.w),
                Spacing.width(4),
                InkWell(
                  child: CommonText(
                    text: "Edit",
                    color: AppColors.darkOrange,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: FontWeight.w700,
                  ),
                  onTap: () {},
                ),
                Spacing.width(24)
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
        child: Column(
          children: [
            Spacing.height(24),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.lightGray),
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: TextField(
                controller: controller.searchController,
                focusNode: controller.searchFocusNode,
                decoration: InputDecoration(
                  hintText: 'Search',
                  hintStyle: TextStyle(
                    color: AppColors.blueGrey,
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: FontWeight.w500,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: AppColors.iconGrayColor,
                  ),
                  suffixIcon: controller.showClearButton.value
                      ? IconButton(
                          icon: Icon(
                            Icons.close,
                            color: AppColors.iconGrayColor,
                            size: 20.r,
                          ),
                          onPressed: controller.clearSearch,
                        )
                      : SizedBox(),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium, vertical: AppDimensions.paddingMedium - 4),
                ),
                textInputAction: TextInputAction.search,
              ),
            ),
            Spacing.height(24),
            Obx(() {
              final addressList = controller.addressList;
              if (addressList.isEmpty) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Spacing.height(24),
                    CommonText(
                      text: "No address found",
                      color: AppColors.buttonColor,
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: FontWeight.w600,
                    ),
                    Spacing.height(16),
                    _newAddressButton(),
                  ],
                );
              } else {
                return Expanded(
                  child: ListView.builder(
                    itemCount: addressList.length + 1,
                    itemBuilder: (context, index) {
                      if (index < addressList.length) {
                        final item = addressList[index];
                        return GestureDetector(
                          onTap: () => controller.selectedAddIndex.value = index,
                          child: Obx(() {
                            final isSelected = controller.selectedAddIndex.value == index;
                            return Column(
                              children: [
                                _addressCard(
                                  item['title'] ?? '',
                                  item['address'] ?? '',
                                  item['phone'] ?? '',
                                  isSelected,
                                ),
                                Spacing.height(16),
                              ],
                            );
                          }),
                        );
                      } else {
                        return Column(
                          children: [
                            Spacing.height(26),
                            _newAddressButton(),
                            Spacing.height(16),
                          ],
                        );
                      }
                    },
                  ),
                );
              }
            }),
          ],
        ),
      ),
    );
  }

  Widget _addressCard(String title, String address, String phone, bool isSelected) {
    return Container(
      padding: AppDimensions.paddingAllXMedium,
      decoration: BoxDecoration(
          color: AppColors.backGroundColor,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: isSelected ? AppColors.darkOrange : AppColors.lightGray, width: 1.w)),
      child: Column(
        children: [
          Row(
            children: [
              getSvgImage(title == 'Home' ? "home-address.svg" : "office_address.svg", color: AppColors.buttonColor, boxFit: BoxFit.cover),
              Spacing.width(8),
              CommonText(
                text: title,
                color: AppColors.buttonColor,
                fontSize: AppDimensions.fontMedium,
                fontWeight: FontWeight.w700,
              ),
              Spacer(),
              if (isSelected) Icon(Icons.check_rounded, color: AppColors.darkOrange, size: 24),
            ],
          ),
          Spacing.height(16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: address,
                      color: AppColors.buttonColor,
                      fontSize: AppDimensions.fontSmall,
                      fontWeight: FontWeight.w500,
                    ),
                    Spacing.height(8),
                    CommonText(
                      text: phone,
                      color: AppColors.buttonColor,
                      fontSize: AppDimensions.fontSmall,
                      fontWeight: FontWeight.w500,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Container(
                height: 64.h,
                width: 64.w,
                decoration: BoxDecoration(
                  color: AppColors.blueGrey,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: MapPreviewCard(
                  latitude: 19.0760,
                  longitude: 72.8777,
                  // markerLabel: "Office",
                  height: 180,
                  borderRadius: 16,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _newAddressButton() {
    return CommonButton(
      width: double.infinity,
      text: 'New Address',
      backgroundColor: Colors.transparent,
      textColor: AppColors.buttonColor,
      borderColor: AppColors.buttonColor,
      onPressed: () {
        Get.to(NewAddressScreen(isEditAddress: false));
      },
    );
  }
}
