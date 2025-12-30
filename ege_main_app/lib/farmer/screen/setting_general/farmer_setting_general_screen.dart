// import 'package:country_code_picker/country_code_picker.dart';
// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/farmer/controller/setting/setting_controller.dart';
// import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
// import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import '../../background_container_screen.dart';
//
// class SettingGeneralScreen extends StatefulWidget {
//   const SettingGeneralScreen({super.key});
//
//   @override
//   State<SettingGeneralScreen> createState() => _SettingGeneralScreenState();
// }
//
// class _SettingGeneralScreenState extends State<SettingGeneralScreen> {
//   final FSettingController fSettingController = Get.put(FSettingController());
//   final _formKey = GlobalKey<FormState>();
//
//   @override
//   void initState() {
//     super.initState();
//     // fSettingController.getGeneralSettingData();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.gray,
//       appBar: FCommonAppBar(
//         shadowColor: AppColors.borderColor,
//         backgroundColor: AppColors.pinkMagenta,
//         leading: Builder(
//           builder: (context) => IconButton(
//             icon: Icon(
//               Icons.menu,
//               color: AppColors.backGroundColor,
//             ),
//             onPressed: () {
//               Get.back();
//               // Scaffold.of(context).openDrawer();
//             },
//           ),
//         ),
//         title: '',
//         // actions: [
//         //   getSvgImage('mail.svg', color: AppColors.buttonColor),
//         //   Spacing.width(12),
//         //   InkWell(
//         //     onTap: () {
//         //       Get.to(FNotificationsScreen());
//         //     },
//         //     child: getSvgImage(
//         //       'notification.svg',
//         //       color: AppColors.buttonColor,
//         //       height: 20,
//         //       width: 20,
//         //     ),
//         //   ),
//         //   Spacing.width(12),
//         //   InkWell(
//         //     child: getAssetImage("avatar.png", height: 35, width: 35),
//         //     onTap: () {},
//         //   ),
//         //   Spacing.width(12),
//         // ],
//       ),
//       drawer: const CommonDrawer(),
//       body: BackgroundContainer(child: Obx(
//         () {
//           if (fSettingController.isGeneralLoading.value) {
//             return const Center(child: CircularProgressIndicator());
//           }
//           return SingleChildScrollView(
//             child: Padding(
//               padding: AppDimensions.paddingAllXMedium,
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Container(
//                       decoration: BoxDecoration(
//                         color: AppColors.backGroundColor,
//                         borderRadius: BorderRadiusDirectional.circular(12),
//                       ),
//                       child: Padding(
//                         padding: EdgeInsets.all(16.r),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             CommonText(
//                               text: 'Store Details',
//                               fontSize: AppDimensions.fontLarge,
//                               fontWeight: FontWeight.bold,
//                             ),
//                             Spacing.height(5),
//                             CommonText(
//                               text:
//                                   'EGE and your customers will use this information to contact you.',
//                               fontSize: AppDimensions.fontMedium,
//                               color: AppColors.slateGray,
//                               fontWeight: AppFontWeights.medium,
//                             ),
//                             Spacing.height(20),
//                             CommonText(
//                               text: 'Store name',
//                               fontSize: AppDimensions.fontMedium,
//                               fontWeight: AppFontWeights.medium,
//                               color: AppColors.slateGray,
//                             ),
//                             Spacing.height(8),
//                             FCustomTextField(
//                               controller: fSettingController.storeNameCtrl,
//                               hintText: 'Store name',
//                               fillColor: AppColors.gray,
//                               fillColorCheck: true,
//                               focusedPrefixIconColor: AppColors.buttonColor,
//                               focusedBorderColor: Colors.transparent,
//                               keyboardType: TextInputType.name,
//                               validator: (value) {
//                                 if (value == null || value.isEmpty) {
//                                   return 'Please enter product name';
//                                 }
//                                 return null;
//                               },
//                             ),
//                             Spacing.height(20),
//                             CommonText(
//                               text: 'Industry',
//                               fontSize: AppDimensions.fontMedium,
//                               fontWeight: AppFontWeights.medium,
//                               color: AppColors.slateGray,
//                             ),
//                             _buildDropdown(
//                               fSettingController.selectedIndustry,
//                               fSettingController.industryList.toList(),
//                               (value) => setState(() =>
//                                   fSettingController.selectedIndustry = value!),
//                             ),
//                             Spacing.height(20),
//                             CommonText(
//                               text: 'Store currency',
//                               fontSize: AppDimensions.fontMedium,
//                               fontWeight: AppFontWeights.medium,
//                               color: AppColors.slateGray,
//                             ),
//                             Spacing.height(8),
//                             _buildDropdown(
//                               fSettingController.selectedCurrency,
//                               fSettingController.currencyList,
//                               (value) => setState(() =>
//                                   fSettingController.selectedCurrency = value!),
//                             ),
//                             Spacing.height(20),
//                             CommonText(
//                               text: 'Timezone',
//                               fontSize: AppDimensions.fontMedium,
//                               fontWeight: AppFontWeights.medium,
//                               color: AppColors.slateGray,
//                             ),
//                             Spacing.height(8),
//                             _buildDropdown(
//                               fSettingController.selectedTimezone,
//                               fSettingController.timezoneList,
//                               (value) => setState(() =>
//                                   fSettingController.selectedTimezone = value!),
//                             ),
//                             Spacing.height(20),
//                             CommonText(
//                               text: 'Weight unit',
//                               fontSize: AppDimensions.fontMedium,
//                               fontWeight: AppFontWeights.medium,
//                               color: AppColors.slateGray,
//                             ),
//                             Spacing.height(8),
//                             _buildDropdown(
//                               fSettingController.selectedWeightUnit,
//                               fSettingController.weightUnitList,
//                               (value) => setState(() => fSettingController
//                                   .selectedWeightUnit = value!),
//                             ),
//                             Spacing.height(30),
//                             CommonText(
//                               text: 'Store Address',
//                               fontSize: AppDimensions.fontLarge,
//                               fontWeight: FontWeight.bold,
//                             ),
//                             Spacing.height(5),
//                             CommonText(
//                               text:
//                                   'This address will appear on your invoices.',
//                               fontSize: AppDimensions.fontMedium,
//                               color: AppColors.slateGray,
//                               fontWeight: AppFontWeights.medium,
//                             ),
//                             Spacing.height(20),
//                             CommonText(
//                               text: 'Legal name of company',
//                               fontSize: AppDimensions.fontMedium,
//                               fontWeight: AppFontWeights.medium,
//                               color: AppColors.slateGray,
//                             ),
//                             Spacing.height(8),
//                             FCustomTextField(
//                               controller: fSettingController.companyCtrl,
//                               hintText: 'Hoodstone Farm',
//                               fillColor: AppColors.gray,
//                               fillColorCheck: true,
//                               focusedPrefixIconColor: AppColors.buttonColor,
//                               focusedBorderColor: Colors.transparent,
//                               keyboardType: TextInputType.name,
//                               validator: (value) {
//                                 if (value == null || value.isEmpty) {
//                                   return 'Please enter product name';
//                                 }
//                                 return null;
//                               },
//                             ),
//                             Spacing.height(20),
//                             CommonText(
//                               text: 'Apartment, suite, or etc.',
//                               fontSize: AppDimensions.fontMedium,
//                               fontWeight: AppFontWeights.medium,
//                               color: AppColors.slateGray,
//                             ),
//                             Spacing.height(8),
//                             FCustomTextField(
//                               controller: fSettingController.apartmentOrEtcCtrl,
//                               hintText: 'Makostore',
//                               fillColor: AppColors.gray,
//                               fillColorCheck: true,
//                               focusedPrefixIconColor: AppColors.buttonColor,
//                               focusedBorderColor: Colors.transparent,
//                               keyboardType: TextInputType.name,
//                               validator: (value) {
//                                 if (value == null || value.isEmpty) {
//                                   return 'Please enter product name';
//                                 }
//                                 return null;
//                               },
//                             ),
//                             Spacing.height(20),
//                             CommonText(
//                               text: 'Address',
//                               fontSize: AppDimensions.fontMedium,
//                               fontWeight: AppFontWeights.medium,
//                               color: AppColors.slateGray,
//                             ),
//                             Spacing.height(8),
//                             FCustomTextField(
//                               controller: fSettingController.addressCtrl,
//                               hintText: '39 Southend Avenue',
//                               fillColor: AppColors.gray,
//                               fillColorCheck: true,
//                               focusedPrefixIconColor: AppColors.buttonColor,
//                               focusedBorderColor: Colors.transparent,
//                               keyboardType: TextInputType.name,
//                               validator: (value) {
//                                 if (value == null || value.isEmpty) {
//                                   return 'Please enter product name';
//                                 }
//                                 return null;
//                               },
//                             ),
//                             Spacing.height(20),
//                             CommonText(
//                               text: 'City',
//                               fontSize: AppDimensions.fontMedium,
//                               fontWeight: AppFontWeights.medium,
//                               color: AppColors.slateGray,
//                             ),
//                             Spacing.height(8),
//                             FCustomTextField(
//                               controller: fSettingController.cityCtrl,
//                               hintText: 'City',
//                               fillColor: AppColors.gray,
//                               fillColorCheck: true,
//                               focusedPrefixIconColor: AppColors.buttonColor,
//                               focusedBorderColor: Colors.transparent,
//                               keyboardType: TextInputType.name,
//                               validator: (value) {
//                                 if (value == null || value.isEmpty) {
//                                   return 'Please enter product name';
//                                 }
//                                 return null;
//                               },
//                             ),
//                             Spacing.height(20),
//                             CommonText(
//                               text: 'Country or region',
//                               fontSize: AppDimensions.fontMedium,
//                               fontWeight: AppFontWeights.medium,
//                               color: AppColors.slateGray,
//                             ),
//                             Spacing.height(8),
//                             Container(
//                               width: double.infinity,
//                               padding: AppDimensions.paddingAllMedium,
//                               decoration: BoxDecoration(
//                                 color: AppColors.gray,
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: CountryCodePicker(
//                                 onChanged: (country) {
//                                   setState(() {
//                                     fSettingController.countryName =
//                                         country.name ?? 'Unknown';
//                                   });
//                                 },
//                                 initialSelection: 'IN',
//                                 favorite: ['+91', 'IN'],
//                                 showCountryOnly: true,
//                                 showOnlyCountryWhenClosed: false,
//                                 alignLeft: true,
//                                 builder: (country) {
//                                   return Row(
//                                     children: [
//                                       Image.asset(
//                                         country!.flagUri!,
//                                         package: 'country_code_picker',
//                                         width: 32.w,
//                                         height: 30.h,
//                                         fit: BoxFit.fill,
//                                       ),
//                                       Spacing.width(8),
//                                       Text(
//                                         '${country.name}',
//                                         style: TextStyle(fontSize: 16),
//                                       ),
//                                     ],
//                                   );
//                                 },
//                               ),
//                             ),
//                             Spacing.height(20),
//                             CommonText(
//                               text: 'Postal code',
//                               fontSize: AppDimensions.fontMedium,
//                               fontWeight: AppFontWeights.medium,
//                               color: AppColors.slateGray,
//                             ),
//                             Spacing.height(8),
//                             FCustomTextField(
//                               controller: fSettingController.postalCodeCtrl,
//                               hintText: '',
//                               fillColor: AppColors.gray,
//                               fillColorCheck: true,
//                               focusedPrefixIconColor: AppColors.buttonColor,
//                               focusedBorderColor: Colors.transparent,
//                               keyboardType: TextInputType.number,
//                               validator: (value) {
//                                 if (value == null || value.isEmpty) {
//                                   return 'Please enter product name';
//                                 }
//                                 return null;
//                               },
//                             ),
//                             Spacing.height(20),
//                             CommonButton(
//                               width: double.infinity,
//                               text: "Save Changes",
//                               backgroundColor: fSettingController.validateGeneralForm() == null ? AppColors.pinkMagenta : AppColors.lightPinkMagenta,
//                               onPressed: () {
//                                 final error = fSettingController.validateGeneralForm();
//
//                                 if (error != null) {
//                                   Constant().showCommonSnackBar(message: error, isError: true);
//                                 } else {
//                                   fSettingController.postGeneralSettingData();
//                                 }
//                               },
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       )),
//     );
//   }
//
//   Widget _buildDropdown(
//     String? value,
//     List<String> items,
//     ValueChanged<String?> onChanged,
//   ) {
//     return Container(
//       decoration: BoxDecoration(
//         color: AppColors.gray,
//         borderRadius: BorderRadius.circular(8.r),
//       ),
//       child: DropdownButtonFormField<String>(
//         value: value,
//         isDense: true,
//         decoration: InputDecoration(
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8.r),
//             borderSide: const BorderSide(color: Colors.transparent),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8.r),
//             borderSide: const BorderSide(color: Colors.transparent),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8.r),
//             borderSide: const BorderSide(color: Colors.transparent),
//           ),
//           isDense: true,
//           contentPadding:
//               EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
//         ),
//         icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF6B7280)),
//         style: TextStyle(
//           color: AppColors.blueColor,
//           fontSize: AppDimensions.fontXMedium,
//         ),
//         items: items.map((String item) {
//           return DropdownMenuItem<String>(
//             value: item,
//             child: CommonText(
//               text: item,
//               fontSize: AppDimensions.fontXMedium,
//               color: AppColors.blueColor,
//             ),
//           );
//         }).toList(),
//         onChanged: onChanged,
//         selectedItemBuilder: (BuildContext context) {
//           return items.map((String item) {
//             return CommonText(
//               text: item,
//               fontSize: AppDimensions.fontXMedium,
//               color: AppColors.blueColor,
//             );
//           }).toList();
//         },
//       ),
//     );
//   }
// }
import 'package:country_code_picker/country_code_picker.dart';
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
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../background_container_screen.dart';

class FarmerSettingGeneralScreen extends StatefulWidget {
  const FarmerSettingGeneralScreen({super.key});

  @override
  State<FarmerSettingGeneralScreen> createState() => _FarmerSettingGeneralScreenState();
}

class _FarmerSettingGeneralScreenState extends State<FarmerSettingGeneralScreen> {
  final FSettingController fSettingController = Get.put(FSettingController());
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    fSettingController.getGeneralSettingData();

    fSettingController.storeNameCtrl.addListener(fSettingController.checkFormValidity);
    fSettingController.companyCtrl.addListener(fSettingController.checkFormValidity);
    fSettingController.apartmentOrEtcCtrl.addListener(fSettingController.checkFormValidity);
    fSettingController.postalCodeCtrl.addListener(fSettingController.checkFormValidity);
    fSettingController.addressCtrl.addListener(fSettingController.checkFormValidity);
    fSettingController.cityCtrl.addListener(fSettingController.checkFormValidity);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray,
      appBar: FCommonAppBar(
        shadowColor: AppColors.borderColor,
        backgroundColor: AppColors.pinkMagenta,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(
              Icons.menu,
              color: AppColors.backGroundColor,
            ),
            onPressed: () {
              Get.back();
            },
          ),
        ),
        title: '',
      ),
      drawer: const CommonDrawer(),
      body: BackgroundContainer(
        child: Obx(() {
          if (fSettingController.isGeneralLoading.value) {
            return const Center(child: CommonLoader());
          }

          return SingleChildScrollView(
            child: Padding(
              padding: AppDimensions.paddingAllXMedium,
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.backGroundColor,
                        borderRadius: BorderRadiusDirectional.circular(12),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(16.r),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonText(
                              text: AppTexts.storeDetails,
                              fontSize: AppDimensions.fontLarge,
                              fontWeight: FontWeight.bold,
                            ),
                            Spacing.height(5),
                            CommonText(
                              text: AppTexts.storeDetailsDescription,
                              fontSize: AppDimensions.fontMedium,
                              color: AppColors.slateGray,
                              fontWeight: AppFontWeights.medium,
                            ),
                            Spacing.height(20),
                            CommonText(
                              text: AppTexts.storeName,
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: AppFontWeights.medium,
                              color: AppColors.slateGray,
                            ),
                            Spacing.height(8),
                            FCustomTextField(
                              controller: fSettingController.storeNameCtrl,
                              hintText: AppTexts.storeName,
                              fillColor: AppColors.gray,
                              fillColorCheck: true,
                              focusedPrefixIconColor: AppColors.buttonColor,
                              focusedBorderColor: Colors.transparent,
                              keyboardType: TextInputType.name,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppTexts.pleaseEnterStoreName;
                                }
                                return null;
                              },
                            ),
                            Spacing.height(20),
                            CommonText(
                              text: AppTexts.industry,
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: AppFontWeights.medium,
                              color: AppColors.slateGray,
                            ),
                            _buildDropdown(
                              fSettingController.selectedIndustry,
                              fSettingController.industryList.toList(),
                                  (value) {
                                fSettingController.selectedIndustry = value!;
                                fSettingController.checkFormValidity();
                                setState(() {});
                              },
                            ),
                            Spacing.height(20),
                            CommonText(
                              text: AppTexts.storeCurrency,
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: AppFontWeights.medium,
                              color: AppColors.slateGray,
                            ),
                            Spacing.height(8),
                            _buildDropdown(
                              fSettingController.selectedCurrency,
                              fSettingController.currencyList,
                                  (value) {
                                fSettingController.selectedCurrency = value!;
                                fSettingController.checkFormValidity();
                                setState(() {});
                              },
                            ),
                            Spacing.height(20),
                            CommonText(
                              text: AppTexts.timezone,
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: AppFontWeights.medium,
                              color: AppColors.slateGray,
                            ),
                            Spacing.height(8),
                            _buildDropdown(
                              fSettingController.selectedTimezone,
                              fSettingController.timezoneList,
                                  (value) {
                                fSettingController.selectedTimezone = value!;
                                fSettingController.checkFormValidity();
                                setState(() {});
                              },
                            ),
                            Spacing.height(20),
                            CommonText(
                              text:AppTexts.weightUnit,
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: AppFontWeights.medium,
                              color: AppColors.slateGray,
                            ),
                            Spacing.height(8),
                            _buildDropdown(
                              fSettingController.selectedWeightUnit,
                              fSettingController.weightUnitList,
                                  (value) {
                                fSettingController.selectedWeightUnit = value!;
                                fSettingController.checkFormValidity();
                                setState(() {});
                              },
                            ),
                            Spacing.height(30),
                            CommonText(
                              text: AppTexts.storeAddress,
                              fontSize: AppDimensions.fontLarge,
                              fontWeight: FontWeight.bold,
                            ),
                            Spacing.height(5),
                            CommonText(
                              text: AppTexts.addressOnInvoices,
                              fontSize: AppDimensions.fontMedium,
                              color: AppColors.slateGray,
                              fontWeight: AppFontWeights.medium,
                            ),
                            Spacing.height(20),
                            CommonText(
                              text: AppTexts.legalCompanyName,
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: AppFontWeights.medium,
                              color: AppColors.slateGray,
                            ),
                            Spacing.height(8),
                            FCustomTextField(
                              controller: fSettingController.companyCtrl,
                              hintText: AppTexts.hoodStoneFarm,
                              fillColor: AppColors.gray,
                              fillColorCheck: true,
                              focusedPrefixIconColor: AppColors.buttonColor,
                              focusedBorderColor: Colors.transparent,
                              keyboardType: TextInputType.name,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppTexts.pleaseEnterLegalCompanyName;
                                }
                                return null;
                              },
                            ),
                            Spacing.height(20),
                            CommonText(
                              text: AppTexts.apartmentSuiteEtc,
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: AppFontWeights.medium,
                              color: AppColors.slateGray,
                            ),
                            Spacing.height(8),
                            FCustomTextField(
                              controller: fSettingController.apartmentOrEtcCtrl,
                              hintText: AppTexts.makoStore,
                              fillColor: AppColors.gray,
                              fillColorCheck: true,
                              focusedPrefixIconColor: AppColors.buttonColor,
                              focusedBorderColor: Colors.transparent,
                              keyboardType: TextInputType.name,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppTexts.pleaseEnterApartmentSuiteEtc;
                                }
                                return null;
                              },
                            ),
                            Spacing.height(20),
                            CommonText(
                              text: AppTexts.address,
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: AppFontWeights.medium,
                              color: AppColors.slateGray,
                            ),
                            Spacing.height(8),
                            FCustomTextField(
                              controller: fSettingController.addressCtrl,
                              hintText: AppTexts.sampleAddress,
                              fillColor: AppColors.gray,
                              fillColorCheck: true,
                              focusedPrefixIconColor: AppColors.buttonColor,
                              focusedBorderColor: Colors.transparent,
                              keyboardType: TextInputType.name,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppTexts.pleaseEnterAddress;
                                }
                                return null;
                              },
                            ),
                            Spacing.height(20),
                            CommonText(
                              text: AppTexts.city,
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: AppFontWeights.medium,
                              color: AppColors.slateGray,
                            ),
                            Spacing.height(8),
                            FCustomTextField(
                              controller: fSettingController.cityCtrl,
                              hintText: AppTexts.city,
                              fillColor: AppColors.gray,
                              fillColorCheck: true,
                              focusedPrefixIconColor: AppColors.buttonColor,
                              focusedBorderColor: Colors.transparent,
                              keyboardType: TextInputType.name,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppTexts.pleaseEnterCity;
                                }
                                return null;
                              },
                            ),
                            Spacing.height(20),
                            CommonText(
                              text: AppTexts.countryOrRegion,
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: AppFontWeights.medium,
                              color: AppColors.slateGray,
                            ),
                            Spacing.height(8),
                            Container(
                              width: double.infinity,
                              padding: AppDimensions.paddingAllMedium,
                              decoration: BoxDecoration(
                                color: AppColors.gray,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: CountryCodePicker(
                                onChanged: (country) {
                                  fSettingController.countryName =
                                      country.name ?? '-';
                                  fSettingController.checkFormValidity();
                                  setState(() {});
                                },
                                initialSelection: 'IN',
                                favorite: ['+91', 'IN'],
                                showCountryOnly: true,
                                showOnlyCountryWhenClosed: false,
                                alignLeft: true,
                                builder: (country) {
                                  return Row(
                                    children: [
                                      Image.asset(
                                        country!.flagUri!,
                                        package: 'country_code_picker',
                                        width: 32.w,
                                        height: 30.h,
                                        fit: BoxFit.fill,
                                      ),
                                      Spacing.width(8),
                                      Text(
                                        '${country.name}',
                                        style: TextStyle(fontSize: 16),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                            Spacing.height(20),
                            CommonText(
                              text: AppTexts.postalCode,
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: AppFontWeights.medium,
                              color: AppColors.slateGray,
                            ),
                            Spacing.height(8),
                            FCustomTextField(
                              controller: fSettingController.postalCodeCtrl,
                              hintText: '',
                              fillColor: AppColors.gray,
                              fillColorCheck: true,
                              focusedPrefixIconColor: AppColors.buttonColor,
                              focusedBorderColor: Colors.transparent,
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppTexts.pleaseEnterPostalCode;
                                }
                                return null;
                              },
                            ),
                            Spacing.height(20),
                            Obx(() => CommonButton(
                              width: double.infinity,
                              text: AppTexts.saveChanges,
                              backgroundColor: fSettingController.isGeneralFormValid.value
                                  ? AppColors.pinkMagenta
                                  : AppColors.lightPinkMagenta,
                              onPressed: () {
                                if(fSettingController.isGeneralFormValid.value){
                                  fSettingController.postGeneralSettingData();
                                }
                              }
                            )),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildDropdown(
      String? value,
      List<String> items,
      ValueChanged<String?> onChanged,
      ) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.gray,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        isDense: true,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Colors.transparent),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Colors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Colors.transparent),
          ),
          isDense: true,
          contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
        ),
        icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF6B7280)),
        style: TextStyle(
          color: AppColors.blueColor,
          fontSize: AppDimensions.fontXMedium,
        ),
        items: items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: CommonText(
              text: item,
              fontSize: AppDimensions.fontXMedium,
              color: AppColors.blueColor,
            ),
          );
        }).toList(),
        onChanged: onChanged,
        selectedItemBuilder: (BuildContext context) {
          return items.map((String item) {
            return CommonText(
              text: item,
              fontSize: AppDimensions.fontXMedium,
              color: AppColors.blueColor,
            );
          }).toList();
        },
      ),
    );
  }
}
