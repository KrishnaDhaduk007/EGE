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
import 'package:get/get.dart';

import '../../../widgets/constant_widget.dart';

class CustomerWebAddressScreen extends StatelessWidget {
  final ProductSearchController searchController = Get.put(ProductSearchController());
  final AddressController controller = Get.put(AddressController());

  CustomerWebAddressScreen({super.key});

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
                    text: AppTexts.selectLanguage,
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
                      // Add new address logic here
                    },
                  ),
                ],
              ),
              Spacing.height(20),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     CommonText(
              //       text: "Address",
              //       // text: "Address",
              //       color: AppColors.buttonColor,
              //       fontSize: AppDimensions.fontXLarge32,
              //       fontWeight: AppFontWeights.bold,
              //     ),
              //     CommonButton(
              //       text: 'New Address',
              //       backgroundColor: Colors.transparent,
              //       textColor: AppColors.buttonColor,
              //       borderColor: AppColors.buttonColor,
              //       onPressed: () {
              //         // Add new address logic here
              //       },
              //     ),
              //   ],
              // ),
              // Spacing.height(30),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.6
                ),
                itemCount: controller.addressList.length,
                itemBuilder: (context, index) {
                  final address = controller.addressList[index];
                  return Obx(() => GestureDetector(
                    onTap: () {
                      controller.selectAddress(index);
                      // showDialog(
                      //   context: context,
                      //   builder: (context) {
                      //     return Dialog(
                      //       insetPadding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 24.h),
                      //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                      //       child: SizedBox(
                      //         width: 600,
                      //         child: CancelOrderScreen(isCancelOrderDialog: true),
                      //       ),
                      //     );
                      //   },
                      // );
                    },
                    child: CWebAddressCard(
                      addressData: address,
                      isSelected: controller.selectedIndex.value == index,
                    ),
                  ));
                },
              ),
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

