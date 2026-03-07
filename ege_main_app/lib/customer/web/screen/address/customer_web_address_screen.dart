import 'package:ege_main_app/customer/controller/address/address_controller.dart';
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_address_card.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../widgets/common_loader/common_loader.dart';
import '../../../controller/settings/settings_controller.dart';
import '../../../mobile/screens/settings/address/address_screen.dart';
import '../../../mobile/screens/settings/address/new_address_screen.dart';
import '../../../widgets/constant_widget.dart';

class CustomerWebAddressScreen extends StatelessWidget {
  final ProductSearchController searchController = Get.put(ProductSearchController());

  CustomerWebAddressScreen({super.key});
  final SettingsController controller = Get.put(SettingsController());

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child:Container(
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.borderColor),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Padding(
          padding: AppDimensions.paddingAllMedium,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [
              CommonText(
                  text: AppTexts.selectAddress,
                  color: AppColors.buttonColor,
                  fontSize:
                  AppDimensions.fontSmall,
                  fontWeight: AppFontWeights.bold
              ),
              CommonButton(height: 40,
                text: AppTexts.edit,
                backgroundColor:
                Colors.transparent,
                textColor: AppColors.darkOrange,
                borderColor: AppColors.darkOrange,
                icon: getSvgImage(ImagePath.edit, color: AppColors.darkOrange),
                onPressed: () {
                  final selectedAddress = controller.filteredAddressList[controller.selectedAddIndex.value];
                  controller.populateFormForEdit(selectedAddress);
                  showDialog(
                    context: context,
                    builder: (_) {
                      return Dialog(
                        clipBehavior: Clip.antiAlias,
                        backgroundColor: AppColors.backGroundColor,insetPadding: EdgeInsets.symmetric(horizontal: 400,vertical: 40),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(45.r)),
                        child:NewAddressScreen(isEditAddress: true),
                      );
                    },
                  );
                },
              ),
            ],
          ),
              Spacing.height(20),
              Obx(() {
                  if (controller.isLoadingAddresses.value) {
                    return CommonLoader();
                  }

                  final addressList = controller.filteredAddressList;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.6
                    ),
                    itemCount:  addressList.length,
                    itemBuilder: (context, index) {
                      return Obx(() => GestureDetector(
                        onTap: () => controller.selectedAddIndex.value = index,
                        child: CWebAddressCard(
                          addressData: addressList[index],
                          isSelected: controller.selectedAddIndex.value == index,
                        ),
                      ));
                    },
                  );
                },),
              Spacing.height(16),
              CommonButton(
            width: double.infinity,
            text: 'New Address',
            backgroundColor: Colors.transparent,
            textColor: AppColors.pinkMagenta,
            borderColor: AppColors.pinkMagenta,
            onPressed: () {
              controller.clearAddressForm();

              showDialog(
                context: context,
                builder: (_) {
                  return Dialog(
                    clipBehavior: Clip.antiAlias,
                    backgroundColor: AppColors.backGroundColor,insetPadding: EdgeInsets.symmetric(horizontal: 400,vertical: 40),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(45.r)),
                    child:NewAddressScreen(isEditAddress: false),
                  );
                },
              );
            },
          )
            ],
          ),
        ),
      ),
    );
  }


  Future<void> showCancelReasonDialog(BuildContext context) async {
    String? selectedReason;
    final TextEditingController messageController = TextEditingController();

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(AppTexts.reasonForCancellation),
          content: StatefulBuilder(
            builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RadioListTile<String>(
                    title: Text(AppTexts.wantToChangeOrder),
                    value: AppTexts.wantToChangeOrder,
                    groupValue: selectedReason,
                    onChanged: (value) => setState(() => selectedReason = value),
                  ),
                  RadioListTile<String>(
                    title: Text(AppTexts.wantToEnterOrChangeVoucherCode),
                    value: AppTexts.wantToEnterOrChangeVoucherCode,
                    groupValue: selectedReason,
                    onChanged: (value) => setState(() => selectedReason = value),
                  ),
                  RadioListTile<String>(
                    title: Text(AppTexts.donWantToContinuePayment),
                    value: AppTexts.donWantToContinuePayment,
                    groupValue: selectedReason,
                    onChanged: (value) => setState(() => selectedReason = value),
                  ),
                  RadioListTile<String>(
                    title: Text(AppTexts.findCheaperPricesInOtherStores ),
                    value: AppTexts.findCheaperPricesInOtherStores ,
                    groupValue: selectedReason,
                    onChanged: (value) => setState(() => selectedReason = value),
                  ),
                  RadioListTile<String>(
                    title: Text(AppTexts.donTWantToBuy),
                    value: AppTexts.donTWantToBuy,
                    groupValue: selectedReason,
                    onChanged: (value) => setState(() => selectedReason = value),
                  ),
                  RadioListTile<String>(
                    title: Text(AppTexts.others),
                    value: AppTexts.others,
                    groupValue: selectedReason,
                    onChanged: (value) => setState(() => selectedReason = value),
                  ),
                  if (selectedReason == AppTexts.others)
                    TextField(
                      controller: messageController,
                      decoration: InputDecoration(hintText: AppTexts.writeAMessage),
                    ),
                  const SizedBox(height: 16),
                  if (selectedReason == null)
                    Text(
                      AppTexts.pleaseSelectAReasonForCancellingTheOrder,
                      style: TextStyle(color: Colors.red),
                    ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(AppTexts.cancel),
            ),
            ElevatedButton(
              onPressed: () {
                if (selectedReason != null) {
                  Navigator.of(context).pop();
                }
              },
              child: Text(AppTexts.confirm),
            ),
          ],
        );
      },
    );
  }

}

