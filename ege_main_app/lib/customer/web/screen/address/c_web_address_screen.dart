// import 'package:ege_main_app/customer/controller/address/address_controller.dart';
// import 'package:ege_main_app/customer/controller/search/search_controller.dart';
// import 'package:ege_main_app/customer/states/cancel_order_screen.dart';
// import 'package:ege_main_app/customer/web/widgets/c_web_address_card.dart';
// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/common_web_appbar.dart';
// import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class CWebAddressScreen extends StatelessWidget {
//   final ProductSearchController searchController = Get.put(ProductSearchController());
//   final AddressController controller = Get.put(AddressController());
//
//   CWebAddressScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final isTabletOrMobile = constraints.maxWidth < 900;
//
//         return Scaffold(
//           backgroundColor: AppColors.backGroundColor,
//           body: SingleChildScrollView(
//             padding: AppDimensions.paddingAllMedium,
//             child: Center(
//               child: ConstrainedBox(
//                 constraints: const BoxConstraints(maxWidth: 1200),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     if (!isTabletOrMobile)
//                     CommonWebAppbar(
//                       controller: searchController.searchValueController,
//                       focusNode: searchController.searchFocusNode,
//                       onChanged: searchController.onTextChanged,
//                       searchItems: searchController.performSearch(searchController.searchText.value),
//                       onSearchItemSelected: (item) {
//                         searchController.onSearchSubmitted(item.title);
//                       },
//                       bagTap: () {},
//                       notificationTap: () {},
//                       padding: EdgeInsets.zero,
//                     ),
//                     Spacing.height(34),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         CommonText(
//                           text: "Address",
//                           color: AppColors.buttonColor,
//                           fontSize: AppDimensions.fontXLarge32,
//                           fontWeight: AppFontWeights.bold,
//                         ),
//                         CommonButton(
//                           text: 'New Address',
//                           backgroundColor: Colors.transparent,
//                           textColor: AppColors.buttonColor,
//                           borderColor: AppColors.buttonColor,
//                           onPressed: () {
//                             // Add new address logic here
//                           },
//                         ),
//                       ],
//                     ),
//                     Spacing.height(50),
//                     GridView.builder(
//                         shrinkWrap: true,
//                         physics: const NeverScrollableScrollPhysics(),
//                         // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                         //   crossAxisCount: isTabletOrMobile ? 1 : 3,
//                         //   crossAxisSpacing: 22,
//                         //   mainAxisSpacing: 22,
//                         //   childAspectRatio: 2.3,
//                         // ),
//                         gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
//                           maxCrossAxisExtent: isTabletOrMobile ? 500 : 400,
//                           crossAxisSpacing: 22,
//                           mainAxisSpacing: 22,
//                           childAspectRatio: 2.3,
//                         ),
//
//                         itemCount: controller.addressList.length,
//                         itemBuilder: (context, index) {
//                           final address = controller.addressList[index];
//                           return Obx(() => GestureDetector(
//                             // onTap: () => controller.selectAddress(index),
//                             onTap: () {
//                               controller.selectAddress(index);
//                               showDialog(
//                                 context: context,
//                                 builder: (context) {
//                                   return Dialog(
//                                     insetPadding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 24.h),
//                                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
//                                     child: SizedBox(
//                                       width: 600,
//                                       child: CancelOrderScreen(isCancelOrderDialog: true,),
//                                     ),
//                                   );
//                                 },
//                               );
//                             },
//
//                             child: CWebAddressCard(
//                               addressData: address,
//                               isSelected: controller.selectedIndex.value == index,
//                             ),
//                           ));
//                         }
//                     ),
//                     if (!isTabletOrMobile) ...[
//                       Spacing.height(90),
//                       CommonWebFooter(padding: EdgeInsets.zero),
//                     ],
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//
//   Future<void> showCancelReasonDialog(BuildContext context) async {
//     String? selectedReason;
//     final TextEditingController messageController = TextEditingController();
//
//     await showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text('Reason for Cancellation'),
//           content: StatefulBuilder(
//             builder: (context, setState) {
//               return Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   RadioListTile<String>(
//                     title: Text("Want to change order"),
//                     value: "Want to change order",
//                     groupValue: selectedReason,
//                     onChanged: (value) => setState(() => selectedReason = value),
//                   ),
//                   RadioListTile<String>(
//                     title: Text("Want to enter/change the voucher code"),
//                     value: "Want to enter/change the voucher code",
//                     groupValue: selectedReason,
//                     onChanged: (value) => setState(() => selectedReason = value),
//                   ),
//                   RadioListTile<String>(
//                     title: Text("Don't want to continue payment"),
//                     value: "Don't want to continue payment",
//                     groupValue: selectedReason,
//                     onChanged: (value) => setState(() => selectedReason = value),
//                   ),
//                   RadioListTile<String>(
//                     title: Text("Find cheaper prices in other stores"),
//                     value: "Find cheaper prices in other stores",
//                     groupValue: selectedReason,
//                     onChanged: (value) => setState(() => selectedReason = value),
//                   ),
//                   RadioListTile<String>(
//                     title: Text("Don’t want to buy"),
//                     value: "Don’t want to buy",
//                     groupValue: selectedReason,
//                     onChanged: (value) => setState(() => selectedReason = value),
//                   ),
//                   RadioListTile<String>(
//                     title: Text("Others"),
//                     value: "Others",
//                     groupValue: selectedReason,
//                     onChanged: (value) => setState(() => selectedReason = value),
//                   ),
//                   if (selectedReason == "Others")
//                     TextField(
//                       controller: messageController,
//                       decoration: InputDecoration(hintText: "Write a message..."),
//                     ),
//                   const SizedBox(height: 16),
//                   if (selectedReason == null)
//                     Text(
//                       "⚠️ Please select a reason for cancelling the order.",
//                       style: TextStyle(color: Colors.red),
//                     ),
//                 ],
//               );
//             },
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: Text("Cancel"),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 if (selectedReason != null) {
//                   // Handle the cancellation with selectedReason and messageController.text
//                   Navigator.of(context).pop(); // Close the dialog
//                 }
//               },
//               child: Text("Confirm"),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
// }
//
import 'package:ege_main_app/customer/controller/address/address_controller.dart';
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/states/cancel_order_screen.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_address_card.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/common_web_appbar.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../widgets/constant_widget.dart';

class CWebAddressScreen extends StatelessWidget {
  final ProductSearchController searchController = Get.put(ProductSearchController());
  final AddressController controller = Get.put(AddressController());

  CWebAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // padding: AppDimensions.paddingAllMedium,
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
                    text: "Select Language",
                    color: AppColors.buttonColor,
                    fontSize:
                    AppDimensions.fontSmall,
                    fontWeight: AppFontWeights.bold,
                  ),
                  CommonButton(height: 40,
                    text: 'Edit',
                    backgroundColor:
                    Colors.transparent,
                    textColor: AppColors.darkOrange,
                    borderColor: AppColors.darkOrange,
                    icon: getSvgImage("edit.svg",
                        color: AppColors.darkOrange),
                    onPressed: () {
                      // Add new address logic here
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),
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
                  childAspectRatio: 1.6,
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
          title: const Text('Reason for Cancellation'),
          content: StatefulBuilder(
            builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RadioListTile<String>(
                    title: Text("Want to change order"),
                    value: "Want to change order",
                    groupValue: selectedReason,
                    onChanged: (value) => setState(() => selectedReason = value),
                  ),
                  RadioListTile<String>(
                    title: Text("Want to enter/change the voucher code"),
                    value: "Want to enter/change the voucher code",
                    groupValue: selectedReason,
                    onChanged: (value) => setState(() => selectedReason = value),
                  ),
                  RadioListTile<String>(
                    title: Text("Don't want to continue payment"),
                    value: "Don't want to continue payment",
                    groupValue: selectedReason,
                    onChanged: (value) => setState(() => selectedReason = value),
                  ),
                  RadioListTile<String>(
                    title: Text("Find cheaper prices in other stores"),
                    value: "Find cheaper prices in other stores",
                    groupValue: selectedReason,
                    onChanged: (value) => setState(() => selectedReason = value),
                  ),
                  RadioListTile<String>(
                    title: Text("Don’t want to buy"),
                    value: "Don’t want to buy",
                    groupValue: selectedReason,
                    onChanged: (value) => setState(() => selectedReason = value),
                  ),
                  RadioListTile<String>(
                    title: Text("Others"),
                    value: "Others",
                    groupValue: selectedReason,
                    onChanged: (value) => setState(() => selectedReason = value),
                  ),
                  if (selectedReason == "Others")
                    TextField(
                      controller: messageController,
                      decoration: InputDecoration(hintText: "Write a message..."),
                    ),
                  const SizedBox(height: 16),
                  if (selectedReason == null)
                    Text(
                      "⚠️ Please select a reason for cancelling the order.",
                      style: TextStyle(color: Colors.red),
                    ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (selectedReason != null) {
                  // Handle the cancellation with selectedReason and messageController.text
                  Navigator.of(context).pop(); // Close the dialog
                }
              },
              child: Text("Confirm"),
            ),
          ],
        );
      },
    );
  }

}

