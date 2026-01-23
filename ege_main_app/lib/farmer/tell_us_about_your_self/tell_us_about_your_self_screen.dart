// import 'package:country_code_picker/country_code_picker.dart';
// import 'package:country_picker/country_picker.dart';
// import 'package:ege_main_app/customer/controller/tell_us_about_your_self/tell_us_about_your_self_controller.dart';
// import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/utils/images.dart';
// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// class EgeOnboardingFlow extends StatefulWidget {
//   const EgeOnboardingFlow({super.key});
//
//   @override
//   State<EgeOnboardingFlow> createState() => _EgeOnboardingFlowState();
// }
//
// class _EgeOnboardingFlowState extends State<EgeOnboardingFlow> with SingleTickerProviderStateMixin {
//   final TellUsAboutYourSelfController controller = TellUsAboutYourSelfController();
//   @override
//   void initState() {
//     super.initState();
//     controller.tabController = TabController(length: 2, vsync: this);
//   }
//
//   @override
//   void dispose() {
//     controller.tabController.dispose();
//     controller.firstNameController.dispose();
//     controller.lastNameController.dispose();
//     controller.addressController.dispose();
//     controller.cityController.dispose();
//     super.dispose();
//   }
//
//   void goToNextStep() {
//     setState(() {
//       controller.currentStep = 1;
//     });
//     controller.tabController.animateTo(1);
//   }
//
//   void goToPreviousStep() {
//     setState(() {
//       controller.currentStep = 0;
//     });
//     controller.tabController.animateTo(0);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: FCommonAppBar(
//         textColor: AppColors.buttonColor,
//       ),
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           Spacing.height(5),
//           SizedBox(
//             height: 2.h,
//             child: LinearProgressIndicator(
//               value: (controller.currentStep + 1) / 2,
//               backgroundColor: const Color(0xFFE5E7EB),
//               valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF10B981)),
//             ),
//           ),
//
//           // TabBar content
//           Expanded(
//             child: TabBarView(
//               controller: controller.tabController,
//               physics: const NeverScrollableScrollPhysics(),
//               children: [
//                 _buildStep1(),
//                 _buildStep2(),
//               ],
//             ),
//           ),
//           Spacing.height(24),
//           Padding(
//             padding: AppDimensions.paddingHorizontalMedium,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 Expanded(
//                   child: CommonButton(
//                     // width: 150.w,
//                     // padding: EdgeInsets.symmetric(horizontal: 40.w),
//                     text: controller.currentStep == 0 ? "Skip" : 'Back',
//                     backgroundColor: Colors.transparent,
//                     textColor: AppColors.buttonColor,
//                     borderColor: AppColors.lightGray,
//                     onPressed: controller.currentStep == 0 ? () {} : goToPreviousStep,
//                   ),
//                 ),
//                 Spacing.width(16),
//                 Expanded(
//                   child: CommonButton(
//                     // width: 160.w,
//                     // padding: AppDimensions.paddingHorizontalLarge,
//                     text: 'Continue',
//                     backgroundColor: AppColors.darkGreen, // Blue until valid
//                     onPressed: controller.currentStep == 0 ? goToNextStep : controller.handleFinalSubmit,
//                   ),
//                 )
//               ],
//             ),
//           ),
//           Spacing.height(24),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildStep1() {
//     return Column(
//       // crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         Spacing.height(40),
//         CommonText(
//           text: 'Tell us about yourself',
//           fontSize: 24,
//           fontWeight: AppFontWeights.bold,
//           color: AppColors.blueColor,
//           // textAlign: TextAlign.center,
//         ),
//         Spacing.height(5),
//         CommonText(
//           text: "We’ll help you get started based on your responses",
//           fontSize: AppDimensions.fontSmall,
//           fontWeight: AppFontWeights.medium,
//           color: AppColors.slateGray,
//           // textAlign: TextAlign.center,
//         ),
//         Spacing.height(30),
//         Expanded(
//           child: Padding(
//             padding: AppDimensions.paddingHorizontalMedium,
//             child: Container(
//               width: double.infinity,
//               padding: AppDimensions.paddingAllLarge,
//               decoration: BoxDecoration(
//                 // color: Colors.white,
//                 border: Border.all(color: AppColors.borderColor),
//                 borderRadius: BorderRadius.circular(12.r),
//               ),
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CommonText(
//                       text: 'Are you already selling?',
//                       fontSize: AppDimensions.fontXMedium,
//                       fontWeight: AppFontWeights.bold,
//                       color: AppColors.blueColor,
//                       // textAlign: TextAlign.center,
//                     ),
//                     Spacing.height(12),
//                     _buildDropdown(
//                       controller.selectedSelling,
//                       controller.sellingOptions,
//                       (value) => setState(() => controller.selectedSelling = value!),
//                     ),
//
//                     Spacing.height(35),
//
//                     // Where did you hear about us?
//                     CommonText(
//                       text: 'Where did you hear about us?',
//                       fontSize: AppDimensions.fontXMedium,
//                       fontWeight: AppFontWeights.bold,
//                       color: AppColors.blueColor,
//                       // textAlign: TextAlign.center,
//                     ),
//                     Spacing.height(5),
//                     CommonText(
//                       text: "We'd love to know what brought you here.",
//                       fontSize: AppDimensions.fontMedium,
//                       fontWeight: AppFontWeights.medium,
//                       color: AppColors.slateGray,
//                       // textAlign: TextAlign.center,
//                     ),
//                     Spacing.height(16),
//                     _buildCheckboxGrid(controller.sourceOptions, controller.selectedSources),
//
//                     Spacing.height(35),
//
//                     CommonText(
//                       text: 'What is your current revenue?',
//                       fontSize: AppDimensions.fontXMedium,
//                       fontWeight: AppFontWeights.bold,
//                       color: AppColors.blueColor,
//                       // textAlign: TextAlign.center,
//                     ),
//                     Spacing.height(12),
//                     _buildDropdown(
//                       controller.selectedRevenue,
//                       controller.revenueOptions,
//                       (value) => setState(() => controller.selectedRevenue = value!),
//                     ),
//
//                     Spacing.height(35),
//                     CommonText(
//                       text: 'Which farming industry will you be operating in?',
//                       fontSize: AppDimensions.fontXMedium,
//                       fontWeight: AppFontWeights.bold,
//                       color: AppColors.blueColor,
//                       // textAlign: TextAlign.center,
//                     ),
//                     Spacing.height(12),
//                     _buildDropdown(
//                       controller.selectedIndustry,
//                       controller.industryOptions,
//                       (value) => setState(() => controller.selectedIndustry = value!),
//                     ),
//
//                     Spacing.height(40),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//         Spacing.height(24),
//         Divider(color: AppColors.borderColor),
//         // Spacing.height(10),
//         // Padding(
//         //   padding: AppDimensions.paddingHorizontalMedium,
//         //   child: Row(
//         //     mainAxisAlignment: MainAxisAlignment.end,
//         //     children: [
//         //       Expanded(
//         //         child: CommonButton(
//         //           // width: 150.w,
//         //           // padding: EdgeInsets.symmetric(horizontal: 40.w),
//         //           text: 'Skip',
//         //           backgroundColor: Colors.transparent,
//         //           textColor: AppColors.buttonColor,
//         //           borderColor: AppColors.lightGray,
//         //           onPressed: () {
//         //             print('Skip pressed');
//         //           },
//         //         ),
//         //       ),
//         //       Spacing.width(16),
//         //       Expanded(
//         //         child: CommonButton(
//         //           // width: 160.w,
//         //           // padding: AppDimensions.paddingHorizontalLarge,
//         //           text: 'Continue',
//         //           backgroundColor: AppColors.darkGreen, // Blue until valid
//         //           onPressed: goToNextStep,
//         //         ),
//         //       )
//         //     ],
//         //   ),
//         // ),
//         // Spacing.height(24),
//       ],
//     );
//   }
//
//   String _countryName = 'India';
//   final TextEditingController _phoneController = TextEditingController();
//   Widget _buildStep2() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         Spacing.height(40),
//         CommonText(
//           text: 'Add an address',
//           fontSize: 24,
//           fontWeight: AppFontWeights.bold,
//           color: AppColors.blueColor,
//           // textAlign: TextAlign.center,
//         ),
//         Spacing.height(8),
//         Padding(
//           padding: AppDimensions.paddingHorizontalMedium,
//           child: CommonText(
//             text: "This will be used as your default business address. You can change it later",
//             fontSize: AppDimensions.fontMedium,
//             fontWeight: AppFontWeights.bold,
//             color: AppColors.slateGray,
//             textAlign: TextAlign.center,
//             // textAlign: TextAlign.center,
//           ),
//         ),
//         Spacing.height(32),
//         Expanded(
//           child: Padding(
//             padding: AppDimensions.paddingHorizontalMedium,
//             child: Container(
//               width: double.infinity,
//               padding: AppDimensions.paddingAllLarge,
//               decoration: BoxDecoration(
//                 // color: Colors.white,
//                 border: Border.all(color: AppColors.borderColor),
//                 borderRadius: BorderRadius.circular(12.r),
//               ),
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CommonText(
//                       text: 'Country or region',
//                       fontSize: AppDimensions.fontXMedium,
//                       fontWeight: AppFontWeights.bold,
//                       color: AppColors.blueColor,
//                       // textAlign: TextAlign.center,
//                     ),
//                     Spacing.height(8),
//                     Container(
//                       width: double.infinity,
//                       padding: AppDimensions.paddingAllMedium,
//                       decoration: BoxDecoration(
//                         color: AppColors.gray, // Apna desired color yahan set karen
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: CountryCodePicker(
//                         onChanged: (country) {
//                           setState(() {
//                             _countryName = country.name ?? 'Unknown';
//                           });
//                         },
//                         initialSelection: 'IN', // Country code use karen, name nahi
//                         favorite: ['+91', 'IN'],
//                         showCountryOnly: true,
//                         showOnlyCountryWhenClosed: false,
//                         alignLeft: true,
//                         builder: (country) {
//                           return Row(
//                             children: [
//                               Image.asset(
//                                 country!.flagUri!,
//                                 package: 'country_code_picker',
//                                 width: 32.w,
//                                 height: 30.h,
//                                 fit: BoxFit.fill,
//                               ),
//                               Spacing.width(8),
//                               Text(
//                                 '${country.name}',
//                                 style: TextStyle(fontSize: 16),
//                               ),
//                             ],
//                           );
//                         },
//                       ),
//                     ),
//                     Spacing.height(32),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               CommonText(
//                                 text: 'First name',
//                                 fontSize: AppDimensions.fontXMedium,
//                                 fontWeight: AppFontWeights.bold,
//                                 color: AppColors.blueColor,
//                                 // textAlign: TextAlign.center,
//                               ),
//                               Spacing.height(8),
//                               FCustomTextField(
//                                 controller: controller.firstNameController,
//                                 hintText: 'First name',
//                                 fillColor: AppColors.gray,
//                                 fillColorCheck: true,
//                                 focusedPrefixIconColor: AppColors.buttonColor,
//                                 focusedBorderColor: Colors.transparent,
//                                 keyboardType: TextInputType.name,
//                                 validator: (value) {
//                                   if (value == null || value.isEmpty) {
//                                     return 'Please enter first name';
//                                   }
//                                   return null;
//                                 },
//                               ),
//                             ],
//                           ),
//                         ),
//                         Spacing.width(16),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               CommonText(
//                                 text: 'Last name',
//                                 fontSize: AppDimensions.fontXMedium,
//                                 fontWeight: AppFontWeights.bold,
//                                 color: AppColors.blueColor,
//                                 // textAlign: TextAlign.center,
//                               ),
//                               Spacing.height(8),
//                               FCustomTextField(
//                                 controller: controller.lastNameController,
//                                 hintText: 'Last name',
//                                 fillColor: AppColors.gray,
//                                 fillColorCheck: true,
//                                 focusedPrefixIconColor: AppColors.buttonColor,
//                                 focusedBorderColor: Colors.transparent,
//                                 keyboardType: TextInputType.name,
//                                 validator: (value) {
//                                   if (value == null || value.isEmpty) {
//                                     return 'Please enter last name';
//                                   }
//
//                                   return null;
//                                 },
//                               )
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                     Spacing.height(32),
//                     CommonText(
//                       text: 'Address',
//                       fontSize: AppDimensions.fontXMedium,
//                       fontWeight: AppFontWeights.bold,
//                       color: AppColors.blueColor,
//                       // textAlign: TextAlign.center,
//                     ),
//                     Spacing.height(8),
//                     FCustomTextField(
//                       controller: controller.addressController,
//                       hintText: 'Address',
//                       fillColor: AppColors.gray,
//                       fillColorCheck: true,
//                       focusedPrefixIconColor: AppColors.buttonColor,
//                       focusedBorderColor: Colors.transparent,
//                       keyboardType: TextInputType.streetAddress,
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Please enter address';
//                         }
//
//                         return null;
//                       },
//                       maxLines: 4, // Maximum 5 lines tak expand ho sakta hai
//                       minLines: 1,
//                     ),
//                     Spacing.height(32),
//                     CommonText(
//                       text: 'City',
//                       fontSize: AppDimensions.fontXMedium,
//                       fontWeight: AppFontWeights.bold,
//                       color: AppColors.blueColor,
//                       // textAlign: TextAlign.center,
//                     ),
//                     Spacing.height(8),
//                     FCustomTextField(
//                       controller: controller.cityController,
//                       hintText: 'City',
//                       fillColorCheck: true,
//                       fillColor: AppColors.gray,
//                       focusedPrefixIconColor: AppColors.buttonColor,
//                       focusedBorderColor: Colors.transparent,
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Please enter city';
//                         }
//
//                         return null;
//                       },
//                     ),
//                     Spacing.height(32),
//                     CommonText(
//                       text: 'Province',
//                       fontSize: AppDimensions.fontXMedium,
//                       fontWeight: AppFontWeights.bold,
//                       color: AppColors.blueColor,
//                       // textAlign: TextAlign.center,
//                     ),
//                     Spacing.height(8),
//                     _buildDropdown(
//                       controller.selectedProvince.isEmpty ? 'Please choose one' : controller.selectedProvince,
//                       controller.provinces,
//                       (value) => setState(() => controller.selectedProvince = value!),
//                     ),
//                     Spacing.height(32),
//                     CommonText(
//                       text: 'Postal Code',
//                       fontSize: AppDimensions.fontXMedium,
//                       fontWeight: AppFontWeights.bold,
//                       color: AppColors.blueColor,
//                       // textAlign: TextAlign.center,
//                     ),
//                     Spacing.height(8),
//                     _buildDropdown(
//                       controller.selectedPostalCode.isEmpty ? 'Please choose one' : controller.selectedPostalCode,
//                       controller.postalCodes,
//                       (value) => setState(() => controller.selectedPostalCode = value!),
//                     ),
//                     Spacing.height(32),
//                     CommonText(
//                       text: 'Phone number',
//                       fontSize: AppDimensions.fontXMedium,
//                       fontWeight: AppFontWeights.bold,
//                       color: AppColors.blueColor,
//                       // textAlign: TextAlign.center,
//                     ),
//                     Spacing.height(8),
//                     FCustomTextField(
//                       controller: controller.numberController,
//                       hintText: '',
//                       fillColorCheck: true,
//                       fillColor: AppColors.gray,
//                       focusedPrefixIconColor: AppColors.buttonColor,
//                       focusedBorderColor: Colors.transparent,
//                       keyboardType: TextInputType.number,
//                       maxLength: 10,
//                       validator: (phone) {
//                         if (phone == null || phone.isEmpty) {
//                           return 'Please enter mobile number';
//                         }
//                         if (phone.length < 10) {
//                           return 'Please enter valid mobile number';
//                         }
//                         return null;
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//         Spacing.height(24),
//         Divider(color: AppColors.borderColor),
//         Spacing.height(10),
//         // Padding(
//         //   padding: AppDimensions.paddingHorizontalMedium,
//         //   child: Row(
//         //     mainAxisAlignment: MainAxisAlignment.end,
//         //     children: [
//         //       Expanded(
//         //         child: CommonButton(
//         //           // width: 150.w,
//         //           // padding: EdgeInsets.symmetric(horizontal: 40.w),
//         //           text: 'Back',
//         //           backgroundColor: Colors.transparent,
//         //           textColor: AppColors.buttonColor,
//         //           borderColor: AppColors.lightGray,
//         //           onPressed: goToPreviousStep,
//         //         ),
//         //       ),
//         //       Spacing.width(16),
//         //       Expanded(
//         //         child: CommonButton(
//         //           // width: 160.w,
//         //           // padding: AppDimensions.paddingHorizontalLarge,
//         //           text: 'Continue',
//         //           backgroundColor: AppColors.darkGreen, // Blue until valid
//         //           onPressed: controller.handleFinalSubmit,
//         //         ),
//         //       )
//         //     ],
//         //   ),
//         // ),
//         // Spacing.height(24),
//       ],
//     );
//   }
//
//   Widget _buildCountryDropdown(String value, List<String> items) {
//     return Container(
//       decoration: BoxDecoration(
//         border: Border.all(color: const Color(0xFFD1D5DB)),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: DropdownButtonFormField<String>(
//         value: value,
//         decoration: InputDecoration(
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8.r), // 🔁 Set your desired radius
//             borderSide: const BorderSide(color: Colors.transparent),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8.r),
//             borderSide: const BorderSide(color: Colors.transparent),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8.r),
//             borderSide: const BorderSide(color: Colors.transparent), // blue on focus
//           ),
//           contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
//           prefixIcon: Padding(
//             padding: EdgeInsets.all(12.0),
//             child: Text(
//               '🇺🇸',
//               style: TextStyle(fontSize: 20),
//             ),
//           ),
//         ),
//         icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF6B7280)),
//         items: items.map((String item) {
//           return DropdownMenuItem<String>(
//             value: item,
//             child: Text(
//               item,
//               style: const TextStyle(
//                 fontSize: 16,
//                 color: Color(0xFF1A1A1A),
//               ),
//             ),
//           );
//         }).toList(),
//         onChanged: (value) => setState(() => controller.selectedCountry = value!),
//       ),
//     );
//   }
//
//   Widget _buildDropdown(
//     String value,
//     List<String> items,
//     ValueChanged<String?> onChanged,
//   ) {
//     return Container(
//       decoration: BoxDecoration(
//         color: AppColors.gray,
//         // border: Border.all(color: const Color(0xFFD1D5DB)),
//         borderRadius: BorderRadius.circular(8.r),
//       ),
//       child: DropdownButtonFormField<String>(
//         value: value,
//         isDense: true,
//         decoration: InputDecoration(
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8.r), // 🔁 Set your desired radius
//             borderSide: const BorderSide(color: Colors.transparent),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8.r),
//             borderSide: const BorderSide(color: Colors.transparent),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8.r),
//             borderSide: const BorderSide(color: Colors.transparent), // blue on focus
//           ),
//           isDense: true,
//           contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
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
//
//   Widget _buildCheckboxGrid(List<String> options, List<String> selected) {
//     return Container(
//       width: 500.w,
//       child: GridView.builder(
//         shrinkWrap: true,
//         physics: NeverScrollableScrollPhysics(), // disable scrolling if inside another scroll view
//         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 1,
//           mainAxisSpacing: 5,
//           childAspectRatio: 10.4,
//         ),
//         itemCount: options.length,
//         itemBuilder: (context, index) {
//           final option = options[index];
//           final isSelected = selected.contains(option);
//
//           return GestureDetector(
//             onTap: () {
//               setState(() {
//                 if (isSelected) {
//                   selected.remove(option);
//                 } else {
//                   selected.add(option);
//                 }
//               });
//             },
//             child: Row(
//               children: [
//                 Container(
//                   width: 20.w,
//                   height: 20.h,
//                   decoration: BoxDecoration(
//                     color: isSelected ? const Color(0xFF2E7D4A) : Colors.white,
//                     border: Border.all(
//                       color: isSelected ? const Color(0xFF2E7D4A) : const Color(0xFFD1D5DB),
//                       width: 2.w,
//                     ),
//                     shape: BoxShape.circle,
//                   ),
//                   child: isSelected
//                       ? Icon(
//                           Icons.check,
//                           size: 13,
//                           color: Colors.white,
//                         )
//                       : null,
//                 ),
//                 Spacing.width(10),
//                 CommonText(
//                   text: option,
//                   fontSize: AppDimensions.fontXMedium,
//                   fontWeight: AppFontWeights.medium,
//                   color: AppColors.blueColor,
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:country_code_picker/country_code_picker.dart';
import 'package:ege_main_app/config/app_config.dart';
import 'package:ege_main_app/customer/controller/tell_us_about_your_self/tell_us_about_your_self_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/home/customer_mobile_home_screen.dart';
import 'package:ege_main_app/delivery/screen/home/delivery_home_screen.dart';
import 'package:ege_main_app/farmer/screen/home/farmer_home_screen.dart';
import 'package:ege_main_app/farmer/screen/sign_up/f_sign_up_controller.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../customer/controller/profile/profile_controller.dart';
import '../../customer/models/profile/get_profile_model.dart';

class FEgeOnboardingFlow extends StatefulWidget {
  const FEgeOnboardingFlow({super.key});

  @override
  State<FEgeOnboardingFlow> createState() => _FEgeOnboardingFlowState();
}

class _FEgeOnboardingFlowState extends State<FEgeOnboardingFlow> with SingleTickerProviderStateMixin {
  final TellUsAboutYourSelfController controller = TellUsAboutYourSelfController();
  final FSignUpController signUpController = FSignUpController();
  final ProfileController profileController = Get.put(ProfileController());

  @override
  void initState() {
    super.initState();
    controller.tabController = TabController(length: 2, vsync: this);
    profileController.getProfileData();
    
    // Fill controller fields with profile data after API call completes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fillControllersWithProfileData();
    });
  }

  void _fillControllersWithProfileData() {
    // Wait for profile data to be loaded
    ever(profileController.profileData, (GetProfileModel? profile) {
      if (profile != null) {
        // Fill all controller fields with profile data
        controller.firstNameController.text = profile.firstName.isNotEmpty ? profile.firstName : '';
        controller.lastNameController.text = profile.lastName.isNotEmpty ? profile.lastName : '';
        controller.addressController.text = profile.address?.isNotEmpty == true ? profile.address! : '';
        controller.cityController.text = profile.city.isNotEmpty ? profile.city : '';
        controller.numberController.text = profile.mobile.isNotEmpty ? profile.mobile : '';
        controller.postalCodeController.text = profile.postalCode.isNotEmpty ? profile.postalCode : '';
        
        if (profile.province.isNotEmpty) {
          controller.selectedProvince.value = profile.province;
          controller.updateCitiesForProvince(profile.province);
        }
        if (profile.city.isNotEmpty) {
          controller.selectedCity.value = profile.city;
        }
        
        print('Controllers filled with profile data');
      }
    });
  }

  @override
  void dispose() {
    controller.tabController.dispose();
    controller.firstNameController.dispose();
    controller.lastNameController.dispose();
    controller.addressController.dispose();
    controller.cityController.dispose();
    super.dispose();
  }

  void goToNextStep() {
    setState(() {
      controller.currentStep = 1;
    });
    controller.tabController.animateTo(1);
  }

  void goToPreviousStep() {
    setState(() {
      controller.currentStep = 0;
    });
    controller.tabController.animateTo(0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FCommonAppBar(
        fontSize: 18,
        textColor: AppColors.buttonColor,
        iconColor: AppColors.buttonColor,
        isAuth: true,
        showGradient: true,isAuthSection: true,
      ),
      backgroundColor: AppColors.backGroundColor,
      body: Column(
        children: [
          Spacing.height(5),
          SizedBox(
            height: 2.h,
            child: LinearProgressIndicator(
              value: (controller.currentStep + 1) / 2,
              backgroundColor: const Color(0xFFE5E7EB),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.pinkMagenta),
              // valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF10B981)),
            ),
          ),

          // TabBar content
          Expanded(
            child: TabBarView(
              controller: controller.tabController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildStep1(),
                _buildStep2(),
              ],
            ),
          ),
          // Spacing.height(24),
          // Padding(
          //   padding: AppDimensions.paddingHorizontalMedium,
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.end,
          //     children: [
          //       Expanded(
          //         child: CommonButton(
          //           text: controller.currentStep == 0 ? "Skip" : 'Back',
          //           backgroundColor: Colors.transparent,
          //           textColor: AppColors.buttonColor,
          //           borderColor: AppColors.lightGray,
          //           onPressed: controller.currentStep == 0 ? () {} : goToPreviousStep,
          //         ),
          //       ),
          //       Spacing.width(16),
          //       Expanded(
          //         child: CommonButton(
          //           text: 'Continue',
          //           backgroundColor: AppColors.darkGreen,
          //           onPressed: controller.currentStep == 0 ? goToNextStep : controller.handleFinalSubmit,
          //         ),
          //       )
          //     ],
          //   ),
          // ),
          // Spacing.height(24),
        ],
      ),
    );
  }

  Widget _buildStep1() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Spacing.height(40),
          CommonText(
            text: 'Tell us about yourself',
            fontSize: 24,
            fontWeight: AppFontWeights.bold,
            color: AppColors.blueColor,
          ),
          Spacing.height(5),
          CommonText(
            text: "We'll help you get started based on your responses",
            fontSize: AppDimensions.fontSmall,
            fontWeight: AppFontWeights.medium,
            color: AppColors.slateGray,
          ),
          Spacing.height(30),
          Padding(
            padding: AppDimensions.paddingHorizontalMedium,
            child: Container(
              width: double.infinity,
              padding: AppDimensions.paddingAllLarge,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.borderColor),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: 'Are you already selling?',
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.blueColor,
                  ),
                  Spacing.height(12),
                  _buildDropdown(
                    controller.selectedSelling,
                    controller.sellingOptions,
                    (value) => setState(() => controller.selectedSelling = value!),
                  ),
                  Spacing.height(35),
                  CommonText(
                    text: 'Where did you hear about us?',
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.blueColor,
                  ),
                  Spacing.height(5),
                  CommonText(
                    text: "We'd love to know what brought you here.",
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.medium,
                    color: AppColors.slateGray,
                  ),
                  Spacing.height(16),
                  _buildCheckboxGrid(controller.sourceOptions, controller.selectedSources),
                  Spacing.height(35),
                  CommonText(
                    text: 'What is your current revenue?',
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.blueColor,
                  ),
                  Spacing.height(12),
                  _buildDropdown(
                    controller.selectedRevenue,
                    controller.revenueOptions,
                    (value) => setState(() => controller.selectedRevenue = value!),
                  ),
                  Spacing.height(35),
                  CommonText(
                    text: 'Which farming industry will you be operating in?',
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.blueColor,
                  ),
                  Spacing.height(12),
                  _buildDropdown(
                    controller.selectedIndustry,
                    controller.industryOptions,
                    (value) => setState(() => controller.selectedIndustry = value!),
                  ),
                  Spacing.height(40),
                ],
              ),
            ),
          ),
          Spacing.height(24),
          Divider(color: AppColors.borderColor),
          Spacing.height(10),
          Padding(
            padding: AppDimensions.paddingHorizontalMedium,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  child: CommonButton(
                    // width: 150.w,
                    // padding: EdgeInsets.symmetric(horizontal: 40.w),
                    text: 'Skip',
                    backgroundColor: Colors.transparent,
                    textColor: AppColors.pinkMagenta,
                    borderColor: AppColors.pinkMagenta,
                    onPressed: () {
                      goToNextStep();
                    },
                  ),
                ),
                Spacing.width(16),
                Expanded(
                  child: Obx(
                    () {
                      return CommonButton(
                        text: 'Continue',
                        backgroundColor: AppColors.pinkMagenta,
                        isLoading:controller.isOnboardingStep1.value,
                        onPressed: () {
                          controller.submitOnboardingStep1(context,goToNextStep);
                        },
                        // onPressed: goToNextStep,
                      );
                    },
                  )
                )
              ],
            ),
          ),
          Spacing.height(20),
        ],
      ),
    );
  }

  Widget _buildStep2() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Spacing.height(40),
          CommonText(
            text: 'Add an address',
            fontSize: 24,
            fontWeight: AppFontWeights.bold,
            color: AppColors.blueColor,
          ),
          Spacing.height(8),
          Padding(
            padding: AppDimensions.paddingHorizontalMedium,
            child: CommonText(
              text: "This will be used as your default business address. You can change it later",
              fontSize: AppDimensions.fontMedium,
              fontWeight: AppFontWeights.bold,
              color: AppColors.slateGray,
              textAlign: TextAlign.center,
            ),
          ),
          Spacing.height(32),
          Padding(
            padding: AppDimensions.paddingHorizontalMedium,
            child: Container(
              width: double.infinity,
              padding: AppDimensions.paddingAllLarge,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.borderColor),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: 'Country or region',
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.blueColor,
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
                        setState(() {
                          controller.selectedCountry = country.name ?? 'Unknown';
                        });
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
                  Spacing.height(32),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonText(
                              text: 'First name',
                              fontSize: AppDimensions.fontXMedium,
                              fontWeight: AppFontWeights.bold,
                              color: AppColors.blueColor,
                            ),
                            Spacing.height(8),
                            FCustomTextField(
                              controller: controller.firstNameController,
                              hintText: 'First name',
                              fillColor: AppColors.gray,
                              fillColorCheck: true,
                              focusedPrefixIconColor: AppColors.buttonColor,
                              focusedBorderColor: Colors.transparent,
                              keyboardType: TextInputType.name,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter first name';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      Spacing.width(16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonText(
                              text: 'Last name',
                              fontSize: AppDimensions.fontXMedium,
                              fontWeight: AppFontWeights.bold,
                              color: AppColors.blueColor,
                            ),
                            Spacing.height(8),
                            FCustomTextField(
                              controller: controller.lastNameController,
                              hintText: 'Last name',
                              fillColor: AppColors.gray,
                              fillColorCheck: true,
                              focusedPrefixIconColor: AppColors.buttonColor,
                              focusedBorderColor: Colors.transparent,
                              keyboardType: TextInputType.name,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter last name';
                                }
                                return null;
                              },
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                  Spacing.height(32),
                  CommonText(
                    text: 'Address',
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.blueColor,
                  ),
                  Spacing.height(8),
                  FCustomTextField(
                    controller: controller.addressController,
                    hintText: 'Address',
                    fillColor: AppColors.gray,
                    fillColorCheck: true,
                    focusedPrefixIconColor: AppColors.buttonColor,
                    focusedBorderColor: Colors.transparent,
                    keyboardType: TextInputType.streetAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter address';
                      }
                      return null;
                    },
                    maxLines: 4,
                    minLines: 1,
                  ),
                  Spacing.height(32),
                  CommonText(
                    text: 'Province',
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.blueColor,
                  ),
                  Spacing.height(8),
                  Obx(() {
                    return _buildDropdown(
                      controller.selectedProvince.value.isEmpty ||
                          controller.selectedProvince.value == 'Please choose one'
                          ? 'Please choose one'
                          : controller.selectedProvince.value,
                      controller.provinces,
                          (value) {
                        controller.selectedProvince.value = value!;
                        controller.updateCitiesForProvince(value);
                      },
                    );
                  }),
                  Spacing.height(32),
                  CommonText(
                    text: 'City',
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.blueColor,
                  ),
                  Spacing.height(8),
                  Obx(() {
                    return _buildDropdown(
                      controller.selectedCity.value.isEmpty ||
                          controller.selectedCity.value == '' ||
                          controller.selectedCity.value == 'Please choose one'
                          ? 'Please choose one'
                          : controller.selectedCity.value,
                      controller.cities,
                      // controller.cities.value,
                          (value) {
                        controller.selectedCity.value = value!;
                      },
                    );
                  }),
                  Spacing.height(32),
                  CommonText(
                    text: 'Postal Code',
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.blueColor,
                  ),
                  Spacing.height(8),
                  // Dropdown code commented out - using text field instead
                  // Obx(() => _buildDropdown(
                  //   controller.selectedPostalCode.value.isEmpty ? 'Please choose one' : controller.selectedPostalCode.value,
                  //   controller.postalCodes,
                  //   (value) => controller.selectedPostalCode.value = value!,
                  // )),
                  FCustomTextField(
                    controller: controller.postalCodeController,
                    hintText: 'Postal Code',
                    fillColorCheck: true,
                    fillColor: AppColors.gray,
                    focusedPrefixIconColor: AppColors.buttonColor,
                    focusedBorderColor: Colors.transparent,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter postal code';
                      }
                      return null;
                    },
                  ),
                  Spacing.height(32),
                  CommonText(
                    text: 'Phone number',
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.blueColor,
                  ),
                  Spacing.height(8),
                  FCustomTextField(
                    controller: controller.numberController,
                    hintText: '',
                    fillColorCheck: true,
                    fillColor: AppColors.gray,
                    focusedPrefixIconColor: AppColors.buttonColor,
                    focusedBorderColor: Colors.transparent,
                    keyboardType: TextInputType.number,
                    maxLength: 10,
                    validator: (phone) {
                      if (phone == null || phone.isEmpty) {
                        return 'Please enter mobile number';
                      }
                      if (phone.length < 10) {
                        return 'Please enter valid mobile number';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          Spacing.height(24),
          Divider(color: AppColors.borderColor),
          Spacing.height(10),
          Padding(
            padding: AppDimensions.paddingHorizontalMedium,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  child: CommonButton(
                    // width: 150.w,
                    // padding: EdgeInsets.symmetric(horizontal: 40.w),
                    text: 'Skip',
                    // text: 'Back',
                    backgroundColor: Colors.transparent,
                    textColor: AppColors.pinkMagenta,
                    borderColor: AppColors.pinkMagenta,
                    onPressed: () {
                      // signUpController.showVerificationDialog(context);
                    },
                    // onPressed: goToPreviousStep,
                  ),
                ),
                Spacing.width(16),
                Expanded(
                  child: Obx(() {
                    return CommonButton(
                      // width: 160.w,
                      // padding: AppDimensions.paddingHorizontalLarge,
                      text: 'Continue',
                      isLoading:controller.isOnboardingStep2.value ,
                      backgroundColor: AppColors.pinkMagenta,
                      onPressed: () {
                        controller.submitOnboardingStep2(context, () {
                          /// Added 28/08
                          // signUpController.showVerificationDialog(context);
                          if (signUpController.selectedFlavor.value == AppFlavor.farmer) {
                            Get.offAll(FarmerHomeScreen());
                          } else if (signUpController.selectedFlavor.value == AppFlavor.customer) {
                            Get.offAll(CustomerMobileHomeScreen());
                          } else if (signUpController.selectedFlavor.value == AppFlavor.delivery) {
                            Get.offAll(DeliveryHomeScreen());
                          } else {
                            Constant().showCommonSnackBar(message: "Invalid role selected");
                          }
                        });
                      },
                    );
                  },),
                )
              ],
            ),
          ),
          Spacing.height(20),
        ],
      ),
    );
  }

  Widget _buildDropdown(
    String value,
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
              fontSize: AppDimensions.fontSmall,
              color: AppColors.blueColor,
            );
          }).toList();
        },
      ),
    );
  }

  Widget _buildCheckboxGrid(List<String> options, List<String> selected) {
    return SizedBox(
      width: 500.w,
      child: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          mainAxisSpacing: 5,
          childAspectRatio: 10.4,
        ),
        itemCount: options.length,
        itemBuilder: (context, index) {
          final option = options[index];
          final isSelected = selected.contains(option);

          return GestureDetector(
            onTap: () {
              setState(() {
                if (isSelected) {
                  selected.remove(option);
                } else {
                  selected.add(option);
                }
              });
            },
            child: Row(
              children: [
                Container(
                  width: 20.w,
                  height: 20.h,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.pinkMagenta : AppColors.backGroundColor,
                    border: Border.all(
                      color: isSelected ? AppColors.pinkMagenta  : AppColors.lightGrayBorder,
                      width: 2.w,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: isSelected
                      ? Icon(
                          Icons.check,
                          size: 13,
                          color:AppColors.backGroundColor,
                        )
                      : null,
                ),
                Spacing.width(10),
                CommonText(
                  text: option,
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.medium,
                  color: AppColors.blueColor,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // String countryName = 'India';
  // final TextEditingController _phoneController = TextEditingController();
  // Widget _buildCountryDropdown(String value, List<String> items) {
  //   return Container(
  //     decoration: BoxDecoration(
  //       border: Border.all(color: const Color(0xFFD1D5DB)),
  //       borderRadius: BorderRadius.circular(8),
  //     ),
  //     child: DropdownButtonFormField<String>(
  //       value: value,
  //       decoration: InputDecoration(
  //         border: OutlineInputBorder(
  //           borderRadius: BorderRadius.circular(8.r),
  //           borderSide: const BorderSide(color: Colors.transparent),
  //         ),
  //         enabledBorder: OutlineInputBorder(
  //           borderRadius: BorderRadius.circular(8.r),
  //           borderSide: const BorderSide(color: Colors.transparent),
  //         ),
  //         focusedBorder: OutlineInputBorder(
  //           borderRadius: BorderRadius.circular(8.r),
  //           borderSide: const BorderSide(color: Colors.transparent),
  //         ),
  //         contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
  //         prefixIcon: Padding(
  //           padding: EdgeInsets.all(12.0),
  //           child: Text(
  //             '🇺🇸',
  //             style: TextStyle(fontSize: 20),
  //           ),
  //         ),
  //       ),
  //       icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF6B7280)),
  //       items: items.map((String item) {
  //         return DropdownMenuItem<String>(
  //           value: item,
  //           child: Text(
  //             item,
  //             style: const TextStyle(
  //               fontSize: 16,
  //               color: Color(0xFF1A1A1A),
  //             ),
  //           ),
  //         );
  //       }).toList(),
  //       onChanged: (value) => setState(() => controller.selectedCountry = value!),
  //     ),
  //   );
  // }


}
