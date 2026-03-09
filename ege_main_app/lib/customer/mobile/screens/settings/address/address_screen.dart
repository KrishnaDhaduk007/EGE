import 'package:ege_main_app/customer/controller/settings/settings_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/address/new_address_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/checkout/customer_mobile_detail_checkout_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_map_preview_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerAddressScreen extends StatefulWidget {
  final String? deliveryType;
  final bool? isFromCheckout;
  const CustomerAddressScreen({super.key, this.deliveryType, this.isFromCheckout});

  @override
  State<CustomerAddressScreen> createState() => _CustomerAddressScreenState();
}

class _CustomerAddressScreenState extends State<CustomerAddressScreen> {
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
            Get.back();
          },
          child: Icon(
            Icons.arrow_back,
            color: AppColors.buttonColor,
          ),
        ),
        actions: [
          Obx(() {
            final selectedIndex = controller.selectedAddIndex.value;
            final addressList = controller.filteredAddressList;
            final canEdit = addressList.isNotEmpty && selectedIndex < addressList.length;

            return InkWell(
              onTap: canEdit
                  ? () {
                      final selectedAddress = addressList[selectedIndex];
                      controller.populateFormForEdit(selectedAddress);
                      Get.to(NewAddressScreen(isEditAddress: true));
                    }
                  : null,
              child: Row(
                children: [
                  getSvgImage("edit.svg", color: canEdit ? AppColors.pinkMagenta : AppColors.lightGray, height: 20.h, width: 20.w),
                  Spacing.width(4),
                  CommonText(
                    text: "Edit",
                    color: canEdit ? AppColors.pinkMagenta : AppColors.lightGray,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: FontWeight.w700,
                  ),
                  Spacing.width(24)
                ],
              ),
            );
          }),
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
              if (controller.isLoadingAddresses.value) {
                return CommonLoader();
              }

              final addressList = controller.filteredAddressList;
              if (addressList.isEmpty) {
                return _newAddressButton();
              } else {
                return Expanded(
                  child: ListView.builder(
                    itemCount: addressList.length + 1,
                    itemBuilder: (context, index) {
                      if (index < addressList.length) {
                        final item = addressList[index];
                        final fullAddress = '${item.address}, ${item.city}, ${item.province}, ${item.postalCode}, ${item.country}';
                        return GestureDetector(
                          onTap: () => controller.selectedAddIndex.value = index,
                          child: Obx(() {
                            final isSelected = controller.selectedAddIndex.value == index;
                            return Padding(
                              padding: EdgeInsets.only(bottom: 14.0.h),
                              child: _addressCard(
                                title: item.label,
                                address: fullAddress,
                                phone: item.phone,
                                isSelected: isSelected,
                                latitude: item.latitude,
                                longitude: item.longitude,
                                addressId: item.id,
                              ),
                            );
                          }),
                        );
                      } else {
                        return Column(
                          children: [
                            Spacing.height(20),
                            (widget.isFromCheckout ?? false)
                                ? CommonButton(
                                    width: double.infinity,
                                    text: 'Save',
                                    onPressed: () {
                                      final addressList = controller.filteredAddressList;
                                      if (addressList.isNotEmpty && controller.selectedAddIndex.value < addressList.length) {
                                        final selectedAddress = addressList[controller.selectedAddIndex.value];
                                        final selectedAddressId = controller.addressList.isNotEmpty && controller.selectedAddIndex.value < controller.addressList.length ? controller.addressList[controller.selectedAddIndex.value].id : '';
                                        final fullAddress = '${selectedAddress.address}, ${selectedAddress.city}, ${selectedAddress.province}, ${selectedAddress.postalCode}, ${selectedAddress.country}';

                                        Get.to(() => CustomerMobileDetailCheckoutScreen(
                                              deliveryType: "${widget.deliveryType}",
                                              selectedAddress: selectedAddress,
                                              fullAddress: fullAddress,
                                              addressLabel: selectedAddress.label,
                                              selectAddressId: selectedAddressId,
                                            ));
                                      } else {
                                        Get.to(() => CustomerMobileDetailCheckoutScreen(deliveryType: "${widget.deliveryType}"));
                                      }
                                    },
                                  ).paddingOnly(bottom: 16.h)
                                : SizedBox.shrink(),
                            _newAddressButton(),
                            Spacing.height(30),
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

  Widget _addressCard({String? title, String? address, String? phone, bool? isSelected, double? latitude, double? longitude, String? addressId}) {
    return Container(
      padding: AppDimensions.paddingAllXMedium,
      decoration: BoxDecoration(color: AppColors.backGroundColor, borderRadius: BorderRadius.circular(16.r), border: Border.all(color: (isSelected ?? false) ? AppColors.pinkMagenta : AppColors.lightGray, width: 1.w)),
      child: Column(
        children: [
          Row(
            children: [
              getSvgImage((title ?? '') == 'Home' ? "home-address.svg" : "office_address.svg", color: AppColors.buttonColor, boxFit: BoxFit.cover),
              Spacing.width(8),
              CommonText(
                text: title ?? '',
                color: AppColors.buttonColor,
                fontSize: AppDimensions.fontMedium,
                fontWeight: FontWeight.w700,
              ),
              Spacer(),
              if (isSelected ?? false) ...[
                Icon(Icons.check_rounded, color: AppColors.pinkMagenta, size: 24),
                Spacing.width(8),
              ],
              GestureDetector(
                onTap: () {
                  _showDeleteConfirmationDialog();
                },
                child: Icon(Icons.delete_outline, color: AppColors.alertRed, size: 24.sp),
              ),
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
                      text: address ?? '',
                      color: AppColors.buttonColor,
                      fontSize: AppDimensions.fontSmall,
                      fontWeight: FontWeight.w500,
                    ),
                    Spacing.height(8),
                    CommonText(
                      text: phone ?? '',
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
                  latitude: latitude ?? 19.0760,
                  longitude: longitude ?? 72.8777,
                  // markerLabel: title ?? "Address",
                  height: 180.h,
                  borderRadius: 16.r,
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
      text: AppTexts.newAddress,
      backgroundColor: Colors.transparent,
      textColor: AppColors.pinkMagenta,
      borderColor: AppColors.pinkMagenta,
      onPressed: () {
        Get.to(NewAddressScreen(isEditAddress: false));
      },
    );
  }

  void _showDeleteConfirmationDialog() {
    Get.dialog(
      Center(
        child: Container(
          padding: EdgeInsets.all(20.w),
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          decoration: BoxDecoration(
            color: AppColors.backGroundColor,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Material(
            color: Colors.transparent,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                CommonText(
                  text: AppTexts.deleteAddress,
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: FontWeight.bold,
                ),
                Spacing.height(10.h),
                CommonText(
                  text: AppTexts.areYouSureYouWantToDeleteThisAddress,
                  fontSize: AppDimensions.fontMedium,
                  maxLines: 3,
                  softWrap: true,
                ),
                Spacing.height(20.h),
                Row(
                  children: [
                    Expanded(
                      child: CommonButton(
                        text: AppTexts.cancel,
                        isLoading: controller.isDeletingAddress.value,
                        textColor: AppColors.pinkMagenta,
                        backgroundColor: AppColors.transparent,
                        borderColor: AppColors.pinkMagenta,
                        onPressed: () {
                          Get.back();
                        },
                      ),
                    ),
                    Spacing.width(10.h),
                    Obx(() => Expanded(
                          child: CommonButton(
                            text: AppTexts.delete,
                            isLoading: controller.isDeletingAddress.value,
                            backgroundColor: AppColors.pinkMagenta,
                            onPressed: () {
                              Get.back();

                              if (controller.filteredAddressList.isNotEmpty && controller.selectedAddIndex.value < controller.filteredAddressList.length) {
                                final selectedAddress = controller.filteredAddressList[controller.selectedAddIndex.value];

                                controller.deleteAddress(addressId: selectedAddress.id);
                              }
                            },
                          ),
                        )),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
