import 'package:country_code_picker/country_code_picker.dart';
import 'package:ege_main_app/customer/controller/tell_us_about_your_self/tell_us_about_your_self_controller.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class EgeOnboardingFlow extends StatefulWidget {
  const EgeOnboardingFlow({super.key});

  @override
  State<EgeOnboardingFlow> createState() => _EgeOnboardingFlowState();
}

class _EgeOnboardingFlowState extends State<EgeOnboardingFlow>
    with SingleTickerProviderStateMixin {
  final TellUsAboutYourSelfController controller =
      TellUsAboutYourSelfController();
  @override
  void initState() {
    super.initState();
    controller.tabController = TabController(length: 2, vsync: this);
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
      backgroundColor: AppColors.backGroundColor,
      body: Column(
        children: [
          // Progress indicator
          Container(
            color: AppColors.backGroundColor,
            padding: AppDimensions.paddingAllLarge,
            child: Row(
              children: [
                getSvgImage(ImagePath.egeLogoNew, height: 65.h, width: 65.w),
                // getSvgImage(ImagePath.appLogoPinkMagenta, height: 44, width: 44),
                Spacing.width(12),
                CommonText(
                  text: 'EGE',
                  fontSize: 26,
                  fontWeight: AppFontWeights.bold,
                ),
              ],
            ),
          ),

          // Progress bar
          SizedBox(
            height: 4.h,
            child: LinearProgressIndicator(
              value: (controller.currentStep + 1) / 2,
              backgroundColor: const Color(0xFFE5E7EB),
              valueColor:
                  const AlwaysStoppedAnimation<Color>(Color(0xFF10B981)),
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
        ],
      ),
    );
  }

  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Spacing.height(40),
        CommonText(
          text: 'Tell us about yourself',
          fontSize: 30,
          fontWeight: AppFontWeights.bold,
          color: AppColors.blueColor,
          // textAlign: TextAlign.center,
        ),
        Spacing.height(8),
        CommonText(
          text: "We'll help you get started based on your responses",
          fontSize: AppDimensions.fontXMedium,
          fontWeight: AppFontWeights.bold,
          color: AppColors.slateGray,
          // textAlign: TextAlign.center,
        ),
        Spacing.height(30),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 120.w,
            ),
            child: Container(
              width: double.infinity,
              padding: AppDimensions.paddingAllXLarge,
              decoration: BoxDecoration(
                // color: Colors.white,
                border: Border.all(color: AppColors.borderColor),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: 'Are you already selling?',
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: AppFontWeights.bold,
                      color: AppColors.blueColor,
                      // textAlign: TextAlign.center,
                    ),
                    Spacing.height(12),
                    _buildDropdown(
                      controller.selectedSelling,
                      controller.sellingOptions,
                      (value) =>
                          setState(() => controller.selectedSelling = value!),
                    ),

                    Spacing.height(35),

                    // Where did you hear about us?
                    CommonText(
                      text: 'Where did you hear about us?',
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: AppFontWeights.bold,
                      color: AppColors.blueColor,
                      // textAlign: TextAlign.center,
                    ),
                    Spacing.height(5),
                    CommonText(
                      text: "We'd love to know what brought you here.",
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.medium,
                      color: AppColors.slateGray,
                      // textAlign: TextAlign.center,
                    ),
                    Spacing.height(16),
                    _buildCheckboxGrid(
                        controller.sourceOptions, controller.selectedSources),

                    Spacing.height(35),

                    CommonText(
                      text: 'What is your current revenue?',
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: AppFontWeights.bold,
                      color: AppColors.blueColor,
                      // textAlign: TextAlign.center,
                    ),
                    Spacing.height(12),
                    _buildDropdown(
                      controller.selectedRevenue,
                      controller.revenueOptions,
                      (value) =>
                          setState(() => controller.selectedRevenue = value!),
                    ),

                    Spacing.height(35),
                    CommonText(
                      text: 'Which farming industry will you be operating in?',
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: AppFontWeights.bold,
                      color: AppColors.blueColor,
                      // textAlign: TextAlign.center,
                    ),
                    Spacing.height(12),
                    _buildDropdown(
                      controller.selectedIndustry,
                      controller.industryOptions,
                      (value) =>
                          setState(() => controller.selectedIndustry = value!),
                    ),

                    Spacing.height(40),
                  ],
                ),
              ),
            ),
          ),
        ),
        Spacing.height(24),
        Divider(color: AppColors.borderColor),
        Spacing.height(10),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 120.w,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              CommonButton(
                // width: 150.w,
                padding: EdgeInsets.symmetric(horizontal: 40.w),
                text: 'Skip',
                backgroundColor: AppColors.transparent,
                textColor: AppColors.buttonColor,
                borderColor: AppColors.lightGray,
                onPressed: () {
                  print('Skip pressed');
                },
              ),
              Spacing.width(16),
              CommonButton(
                // width: 160.w,
                padding: AppDimensions.paddingHorizontalLarge,
                text: 'Continue',
                backgroundColor: AppColors.pinkMagenta, // Blue until valid
                onPressed: goToNextStep,
              )
            ],
          ),
        ),
        Spacing.height(24),
      ],
    );
  }

  String countryName = 'India';
  // final TextEditingController _phoneController = TextEditingController();
  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Spacing.height(40),
        CommonText(
          text: 'Add an address',
          fontSize: 30,
          fontWeight: AppFontWeights.bold,
          color: AppColors.blueColor,
          // textAlign: TextAlign.center,
        ),
        Spacing.height(8),
        CommonText(
          text:
              "This will be used as your default business address. You can change it later",
          fontSize: AppDimensions.fontXMedium,
          fontWeight: AppFontWeights.bold,
          color: AppColors.slateGray,
          // textAlign: TextAlign.center,
        ),
        Spacing.height(32),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 120.w,
            ),
            child: Container(
              width: double.infinity,
              padding: AppDimensions.paddingAllXLarge,
              decoration: BoxDecoration(
                // color: Colors.white,
                border: Border.all(color: AppColors.borderColor),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: 'Country or region',
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: AppFontWeights.bold,
                      color: AppColors.blueColor,
                      // textAlign: TextAlign.center,
                    ),
                    Spacing.height(8),
                    Container(
                      width: double.infinity,
                      padding: AppDimensions.paddingAllMedium,
                      decoration: BoxDecoration(
                        color: AppColors
                            .gray, // Apna desired color yahan set karen
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: CountryCodePicker(
                        onChanged: (country) {
                          setState(() {
                            countryName = country.name ?? 'Unknown';
                          });
                        },
                        initialSelection:
                            'IN', // Country code use karen, name nahi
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
                                // textAlign: TextAlign.center,
                              ),
                              Spacing.height(8),
                              CustomTextField(
                                controller: controller.firstNameController,
                                hintText: 'First name',
                                focusedPrefixIconColor: AppColors.buttonColor,
                                keyboardType: TextInputType.number,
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
                                // textAlign: TextAlign.center,
                              ),
                              Spacing.height(8),
                              CustomTextField(
                                controller: controller.lastNameController,
                                hintText: 'Last name',
                                focusedPrefixIconColor: AppColors.buttonColor,
                                keyboardType: TextInputType.number,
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
                      // textAlign: TextAlign.center,
                    ),
                    Spacing.height(8),
                    CustomTextField(
                      controller: controller.addressController,
                      hintText: 'Address',
                      focusedPrefixIconColor: AppColors.buttonColor,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter address';
                        }

                        return null;
                      },
                    ),
                    Spacing.height(32),
                    CommonText(
                      text: 'City',
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: AppFontWeights.bold,
                      color: AppColors.blueColor,
                      // textAlign: TextAlign.center,
                    ),
                    Spacing.height(8),
                    CustomTextField(
                      controller: controller.cityController,
                      hintText: 'City',
                      focusedPrefixIconColor: AppColors.buttonColor,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter city';
                        }

                        return null;
                      },
                    ),
                    Spacing.height(32),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommonText(
                                text: 'Province',
                                fontSize: AppDimensions.fontXMedium,
                                fontWeight: AppFontWeights.bold,
                                color: AppColors.blueColor,
                                // textAlign: TextAlign.center,
                              ),
                              Spacing.height(8),
                              Obx(() => _buildDropdown(
                                controller.selectedProvince.value.isEmpty
                                    ? 'Please choose one'
                                    : controller.selectedProvince.value,
                                controller.provinces,
                                (value) {
                                  controller.selectedProvince.value = value!;
                                  controller.updatePostalCodesForProvince(value);
                                },
                              )),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommonText(
                                text: 'Postal Code',
                                fontSize: AppDimensions.fontXMedium,
                                fontWeight: AppFontWeights.bold,
                                color: AppColors.blueColor,
                                // textAlign: TextAlign.center,
                              ),
                              Spacing.height(8),
                              Obx(() => _buildDropdown(
                                controller.selectedPostalCode.value.isEmpty
                                    ? 'Please choose one'
                                    : controller.selectedPostalCode.value,
                                controller.postalCodes,
                                (value) => controller.selectedPostalCode.value = value!,
                              )),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Spacing.height(24),
        Divider(color: AppColors.borderColor),
        Spacing.height(10),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 120.w,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              CommonButton(
                // width: 150.w,
                padding: EdgeInsets.symmetric(horizontal: 40.w),
                text: 'Back',
                backgroundColor: AppColors.transparent,
                textColor: AppColors.buttonColor,
                borderColor: AppColors.lightGray,
                onPressed: goToPreviousStep,
              ),
              Spacing.width(16),
              CommonButton(
                // width: 160.w,
                padding: AppDimensions.paddingHorizontalLarge,
                text: 'Continue',
                backgroundColor: AppColors.pinkMagenta,
                // onPressed: controller.handleFinalSubmit,
                onPressed: () {
                  controller.submitOnboardingStep2(context, () {
                    print("Step 2 completed successfully");
                  });
                },
              )
            ],
          ),
        ),
        Spacing.height(24),
      ],
    );
  }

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
  //           borderRadius:
  //               BorderRadius.circular(8.r), // 🔁 Set your desired radius
  //           borderSide: const BorderSide(color: Colors.transparent),
  //         ),
  //         enabledBorder: OutlineInputBorder(
  //           borderRadius: BorderRadius.circular(8.r),
  //           borderSide: const BorderSide(color: Colors.transparent),
  //         ),
  //         focusedBorder: OutlineInputBorder(
  //           borderRadius: BorderRadius.circular(8.r),
  //           borderSide:
  //               const BorderSide(color: Colors.transparent), // blue on focus
  //         ),
  //         contentPadding:
  //             EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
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
  //       onChanged: (value) =>
  //           setState(() => controller.selectedCountry = value!),
  //     ),
  //   );
  // }

  Widget _buildDropdown(
    String value,
    List<String> items,
    ValueChanged<String?> onChanged,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.gray,
        // border: Border.all(color: const Color(0xFFD1D5DB)),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        isDense: true,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(8.r), // 🔁 Set your desired radius
            borderSide: const BorderSide(color: AppColors.transparent),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: AppColors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide:
                const BorderSide(color: AppColors.transparent), // blue on focus
          ),
          isDense: true,
          contentPadding:
              EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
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

  Widget _buildCheckboxGrid(List<String> options, List<String> selected) {
    return Container(
      width: 500.w,
      child: GridView.builder(
        shrinkWrap:
            true, // important to avoid infinite height error inside scrollable parents
        physics:
            NeverScrollableScrollPhysics(), // disable scrolling if inside another scroll view
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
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
                  width: 30.w,
                  height: 30.h,
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFF2E7D4A) :AppColors.backGroundColor,
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF2E7D4A)
                          : const Color(0xFFD1D5DB),
                      width: 2.w,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: isSelected
                      ? Icon(
                          Icons.check,
                          size: 13,
                          color: AppColors.backGroundColor,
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
}
