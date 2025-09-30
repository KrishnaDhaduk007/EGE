import 'package:country_code_picker/country_code_picker.dart';
import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/custom_rating_bar.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../background_container_screen.dart';

// Center(
//   child: Stack(
//     clipBehavior: Clip.none,
//     alignment: Alignment.bottomCenter,
//     children: [
//       Obx(() {
//         return Container(
//           width: 100.w,
//           height: 100.w,
//           padding: EdgeInsets.all(4.w),
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             border: Border.all(color: AppColors.pinkMagenta, width: 5.w,),
//             image: profileController.profileImageFile.value != null
//                 ? DecorationImage(image: FileImage(profileController.profileImageFile.value!), fit: BoxFit.cover,) : null,
//           ),
//           child: profileController.profileImageFile.value == null ? Center(child: Icon(Icons.person, size: 50, color: AppColors.pinkMagenta,),) : null,
//         );
//       }),
//       Positioned(
//         bottom: -6,
//         child: Container(
//           padding: EdgeInsets.all(4),
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: AppColors.pinkMagenta,
//           ),
//           child: Icon(Icons.star,
//               color: AppColors.starYellow,
//               size: 20),
//         ),
//       ),
//     ],
//   ),
// ),
// CommonButton(
//   width: double.infinity,
//   text: "Edit Profile",
//   fontSize: 13,
//   backgroundColor: AppColors.pinkMagenta,
//   onPressed: () {
//     if (profileController.isEditMode.value) {
//       profileController.updateProfileData(
//         firstName: profileController.fFirstNameController.text.trim(),
//         lastName: profileController.fLastNameController.text.trim(),
//         email: profileController.fEmailController.text.trim(),
//         mobile: profileController.fNumberController.text.trim(),
//         address: profileController.fAddressController.text.trim(),
//         city: profileController.fCityController.text.trim(),
//         province: '',
//         postalCode: profileController.fPostalController.text.trim(),
//         country: profileController.countryName ?? 'India',
//         industry: '',
//       );
//
//       profileController.isEditMode.value = false;
//     } else {
//       profileController.isEditMode.value = true;
//     }
//   },
//
// )
// Center(
//   child: Stack(
//     clipBehavior: Clip.none,
//     alignment: Alignment.bottomCenter,
//     children: [
//       Obx(() {
//         return Container(
//           width: 100.w,
//           height: 100.w,
//           padding: EdgeInsets.all(4.w),
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             border: Border.all(color: AppColors.pinkMagenta, width: 5.w),
//             image: profileController.profileImageFile.value != null
//                 ? DecorationImage(
//               image: FileImage(profileController.profileImageFile.value!),fit: BoxFit.cover
//             )
//                 : (profileController.profileData.value?.profileImage != null &&
//                 profileController.profileData.value!.profileImage!.isNotEmpty)
//                 ? DecorationImage(
//               image: NetworkImage(profileController.profileData.value!.profileImage!),
//               fit: BoxFit.cover,
//             )
//                 : null,
//           ),
//           child: (profileController.profileImageFile.value == null &&
//               (profileController.profileData.value?.profileImage == null ||
//                   profileController.profileData.value!.profileImage!.isEmpty))
//               ? Center(
//             child: Icon(
//               Icons.person,
//               size: 50,
//               color: AppColors.pinkMagenta,
//             ),
//           )
//               : null,
//         );
//       }),
//       Positioned(
//         bottom: -6,
//         child: Container(
//           padding: EdgeInsets.all(4),
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: AppColors.pinkMagenta,
//           ),
//           child: Icon(
//             Icons.star,
//             color: AppColors.starYellow,
//             size: 20,
//           ),
//         ),
//       ),
//     ],
//   ),
// ),
class SettingEditProfileScreen extends StatefulWidget {
  const SettingEditProfileScreen({super.key});

  @override
  State<SettingEditProfileScreen> createState() => _SettingEditProfileScreenState();
}

// Obx(() {
//   return Center(
//     child: Container(
//       width: 100.w,
//       height: 100.h,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         border: Border.all(color: AppColors.pinkMagenta, width: 5.w),
//         image: profileController.profileImageFile.value != null
//             ? DecorationImage(image: FileImage(profileController.profileImageFile.value!), fit: BoxFit.cover,)
//             : (profileController.profileImageUrl.value.isNotEmpty)
//                 ? DecorationImage(image: NetworkImage(profileController.profileImageUrl.value), fit: BoxFit.cover)
//                 : null,
//       ),
//       child: (profileController.profileImageFile.value == null && profileController.profileImageUrl.value.isEmpty)
//           ? Center(child: Icon(Icons.person, size: 50.sp, color: AppColors.pinkMagenta),)
//           : null
//     )
//   );
// }),

class _SettingEditProfileScreenState extends State<SettingEditProfileScreen> {
  final ProfileController profileController = ProfileController();

  @override
  void initState() {
    super.initState();
    profileController.getProfileData();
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
                    icon: Icon(Icons.menu, color: AppColors.backGroundColor),
                    onPressed: () {
                      Get.back(); // Scaffold.of(context).openDrawer();
                    },
                  )),
          title: '',
        ),
        drawer: const CommonDrawer(),
        body: Obx(() {
          if (profileController.isProfileLoading.value) {
            return const Center(child: CircularProgressIndicator(),);
          }
          return BackgroundContainer(
              child: SingleChildScrollView(
                  child: Padding(
                      padding: AppDimensions.paddingAllXMedium,
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                                decoration: BoxDecoration(color: AppColors.backGroundColor, borderRadius: BorderRadiusDirectional.circular(12.r),),
                                child: Padding(
                                    padding: EdgeInsets.all(16.r),
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CommonText(text: 'Personal Informations', fontSize: AppDimensions.fontLarge, fontWeight: AppFontWeights.bold),
                                          Spacing.height(10),
                                          Divider(color: AppColors.borderColor),
                                          Spacing.height(10),
                                          Obx(() {
                                            String initials = '';
                                            if (profileController.fFirstNameController.text.isNotEmpty) {
                                              initials += profileController.fFirstNameController.text[0].toUpperCase();
                                            }
                                            if (profileController.fLastNameController.text.isNotEmpty) {
                                              initials += profileController.fLastNameController.text[0].toUpperCase();
                                            }

                                            return Center(
                                              child: Container(
                                                width: 100.w,
                                                height: 100.h,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  border: Border.all(color: AppColors.pinkMagenta, width: 5.w),
                                                  image: profileController.profileImageFile.value != null
                                                      ? DecorationImage(image: FileImage(profileController.profileImageFile.value!), fit: BoxFit.cover)
                                                      : (profileController.profileImageUrl.value.isNotEmpty)
                                                      ? DecorationImage(image: NetworkImage(profileController.profileImageUrl.value), fit: BoxFit.cover) : null,
                                                  color: AppColors.backGroundColor,
                                                ),
                                                child: (profileController.profileImageFile.value == null && profileController.profileImageUrl.value.isEmpty )
                                                    ? Center(
                                                  child:  CommonText(
                                                    text: initials.isNotEmpty
                                                        ? initials
                                                        : (profileController.fEmailController.text.isNotEmpty
                                                        ? profileController.fEmailController.text[0].toUpperCase()
                                                        : ''),
                                                    // text: initials.isNotEmpty ? initials : '👤..',
                                                    fontSize: AppDimensions.fontXLarge32,
                                                    fontWeight: AppFontWeights.extraBold,
                                                    color: AppColors.pinkMagenta,
                                                  ),
                                                ) : null,
                                              ),
                                            );
                                          }),
                                          // Obx(() {
                                          //   return Center(
                                          //     child: Container(
                                          //       width: 100.w,
                                          //       height: 100.h,
                                          //       decoration: BoxDecoration(
                                          //         shape: BoxShape.circle,
                                          //         border: Border.all(color: AppColors.pinkMagenta, width: 5.w),
                                          //         image: profileController.profileImageFile.value != null
                                          //             ? DecorationImage(
                                          //           image: FileImage(profileController.profileImageFile.value!),
                                          //           fit: BoxFit.cover,
                                          //         )
                                          //             : (profileController.profileImageUrl.value.isNotEmpty)
                                          //             ? DecorationImage(
                                          //           image: NetworkImage(profileController.profileImageUrl.value),
                                          //           fit: BoxFit.cover,
                                          //         )
                                          //             : null,
                                          //       ),
                                          //       child: (profileController.profileImageFile.value == null &&
                                          //           profileController.profileImageUrl.value.isEmpty)
                                          //           ? Center(
                                          //         child: Icon(
                                          //           Icons.person,
                                          //           size: 50.sp,
                                          //           color: AppColors.pinkMagenta,
                                          //         ),
                                          //       )
                                          //           : null,
                                          //     ),
                                          //   );
                                          // }),
                                          Spacing.height(24),
                                          Center(
                                            child: CommonText(
                                              text: 'We only support .JPG, .JPEG, or .PNG file.',
                                              fontSize: AppDimensions.fontMedium,
                                              fontWeight: AppFontWeights.medium,
                                              color: AppColors.slateGray
                                            )
                                          ),
                                          Spacing.height(16),
                                          Row(
                                            children: [
                                              CommonButton(
                                                width: 170,
                                                text: "Upload your photo",
                                                fontSize: 13,
                                                backgroundColor: AppColors.pinkMagenta,
                                                onPressed: () {
                                                  // if (profileController.isEditMode.value) {
                                                    profileController.pickProfileImage();
                                                  // }
                                                },
                                              ),
                                              Spacer(),
                                              CommonButton(
                                                text: "Delete Image",
                                                fontSize: 14,
                                                backgroundColor: AppColors.transparent,
                                                textColor: AppColors.pinkMagenta,
                                                onPressed: () {
                                                  if (profileController.isEditMode.value) {
                                                    profileController.deleteProfileImage();
                                                  }
                                                },
                                              ),
                                            ],
                                          ),
                                          Spacing.height(25),
                                          Center(
                                            child: Container(
                                              decoration: BoxDecoration(color: AppColors.pinkMagenta, borderRadius: BorderRadius.circular(12),),
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 14.h),
                                                child: Column(
                                                  children: [
                                                    Obx(
                                                      () => CustomRatingBar(
                                                        currentRating: profileController.rating2.value,
                                                        onRatingChanged: (rating) {
                                                          profileController.rating2.value = rating;
                                                          profileController.setProfileRating(rating);
                                                        },
                                                        allowHalfRating: true,
                                                        size: 23,
                                                        activeColor: Color(0xffFFEC1A),
                                                      ),
                                                    ),
                                                    CommonText(
                                                      text: 'Star rated profile',
                                                      fontSize: AppDimensions.fontXMedium,
                                                      fontWeight: AppFontWeights.semiBold,
                                                      color: AppColors.backGroundColor,
                                                    ),
                                                    Spacing.height(2),
                                                    /// Added 08/09
                                                    Obx(() {
                                                      final profile = profileController.profileData.value;
                                                      final points = profile?.referralEarnings ?? 0;
                                                      return CommonText(
                                                        text: '$points points earned',//'524 points earned',
                                                        fontSize: AppDimensions.fontSmall,
                                                        fontWeight: AppFontWeights.medium,
                                                        color: AppColors.backGroundColor,
                                                      );
                                                    }),
                                                  ]
                                                )
                                              )
                                            ),
                                          ),
                                          Spacing.height(30),
                                          CommonText(
                                            text: 'First Name',
                                            fontSize: AppDimensions.fontMedium,
                                            fontWeight: AppFontWeights.medium,
                                            color: AppColors.slateGray,
                                          ),
                                          Spacing.height(8),
                                          FCustomTextField(
                                            readOnly: !profileController.isEditMode.value,
                                            controller: profileController.fFirstNameController,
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
                                          Spacing.height(20),
                                          CommonText(
                                            text: 'Last Name',
                                            fontSize: AppDimensions.fontMedium,
                                            fontWeight: AppFontWeights.medium,
                                            color: AppColors.slateGray,
                                          ),
                                          Spacing.height(8),
                                          FCustomTextField(
                                            readOnly: !profileController.isEditMode.value,
                                            controller: profileController.fLastNameController,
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
                                          ),
                                          Spacing.height(20),
                                          CommonText(
                                            text: 'Email',
                                            fontSize: AppDimensions.fontMedium,
                                            fontWeight: AppFontWeights.medium,
                                            color: AppColors.slateGray,
                                          ),
                                          Spacing.height(8),
                                          FCustomTextField(
                                            readOnly: !profileController.isEditMode.value,
                                            controller: profileController.fEmailController,
                                            hintText: 'Email',
                                            fillColor: AppColors.gray,
                                            fillColorCheck: true,
                                            focusedPrefixIconColor: AppColors.buttonColor,
                                            focusedBorderColor: Colors.transparent,
                                            keyboardType: TextInputType.name,
                                          ),
                                          Spacing.height(20),
                                          CommonText(
                                            text: 'Phone Number (Optional)',
                                            fontSize: AppDimensions.fontMedium,
                                            fontWeight: AppFontWeights.medium,
                                            color: AppColors.slateGray,
                                          ),
                                          Spacing.height(8),
                                          FCustomTextField(
                                            readOnly: !profileController.isEditMode.value,
                                            controller: profileController.fNumberController,
                                            hintText: 'Number',
                                            fillColor: AppColors.gray,
                                            fillColorCheck: true,
                                            focusedPrefixIconColor: AppColors.buttonColor,
                                            focusedBorderColor: Colors.transparent,
                                            keyboardType: TextInputType.number,
                                          ),
                                          Spacing.height(20),
                                          CommonText(
                                            text: 'Personal Address',
                                            fontSize: AppDimensions.fontLarge,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          Spacing.height(20),
                                          CommonText(
                                            text: 'Country or Region',
                                            fontSize: AppDimensions.fontMedium,
                                            fontWeight: AppFontWeights.medium,
                                            color: AppColors.slateGray,
                                          ),
                                          Spacing.height(8),
                                          Container(
                                            width: double.infinity,
                                            padding: AppDimensions.paddingAllMedium,
                                            decoration: BoxDecoration(
                                              color: AppColors.gray, borderRadius: BorderRadius.circular(8),
                                            ),
                                            child: CountryCodePicker(
                                              onChanged: (country) {
                                                final name = country.name ?? 'Unknown';
                                                profileController.onCountrySelected(name);
                                                setState(() {});
                                              },
                                              initialSelection: profileController.countryName,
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
                                                    CommonText(
                                                      text: '${country.name}',
                                                      fontSize: AppDimensions.fontXMedium,
                                                      fontWeight: AppFontWeights.medium,
                                                      color: AppColors.slateGray,
                                                    )
                                                  ]
                                                );
                                              }
                                            )
                                          ),
                                          Spacing.height(20),
                                          CommonText(
                                            text: 'City',
                                            fontSize: AppDimensions.fontMedium,
                                            fontWeight: AppFontWeights.medium,
                                            color: AppColors.slateGray,
                                          ),
                                          Spacing.height(8),
                                          Obx(() {
                                            final cities = profileController.availableCities;
                                            final isEnabled = cities.isNotEmpty;
                                            final selected = profileController.selectedCity.value.isNotEmpty
                                                ? profileController.selectedCity.value
                                                : null;

                                            return Container(
                                              width: double.infinity,
                                              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                                              decoration: BoxDecoration(
                                                color: AppColors.gray,
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              child: DropdownButtonFormField<String>(
                                                value: selected,
                                                isExpanded: true,
                                                menuMaxHeight: 320,
                                                items: cities
                                                    .map((c) => DropdownMenuItem<String>(
                                                          value: c,
                                                          child: CommonText(
                                                            text: c,
                                                            fontSize: AppDimensions.fontMedium,
                                                            fontWeight: AppFontWeights.medium,
                                                            color: AppColors.slateGray,
                                                          ),
                                                        ))
                                                    .toList(),
                                                onChanged: isEnabled
                                                    ? (val) {
                                                        if (val != null) {
                                                          profileController.selectedCity.value = val;
                                                          profileController.fCityController.text = val;
                                                        }
                                                      }
                                                    : null,
                                                decoration: const InputDecoration(
                                                  border: InputBorder.none,
                                                  enabledBorder: InputBorder.none,
                                                  focusedBorder: InputBorder.none,
                                                  contentPadding: EdgeInsets.zero,
                                                ),
                                                hint: CommonText(
                                                  text: isEnabled ? 'Select city' : 'No cities available',
                                                  fontSize: AppDimensions.fontSmall,
                                                  fontWeight: AppFontWeights.medium,
                                                  color: AppColors.slateGray,
                                                ),
                                              ),
                                            );
                                          }),
                                          Spacing.height(20),
                                          CommonText(
                                            text: 'Address',
                                            fontSize: AppDimensions.fontMedium,
                                            fontWeight: AppFontWeights.medium,
                                            color: AppColors.slateGray,
                                          ),
                                          Spacing.height(8),
                                          FCustomTextField(
                                            readOnly: !profileController.isEditMode.value,
                                            controller: profileController.fAddressController,
                                            hintText: '39 Southend Avenue',
                                            fillColor: AppColors.gray,
                                            fillColorCheck: true,
                                            focusedPrefixIconColor: AppColors.buttonColor,
                                            focusedBorderColor: Colors.transparent,
                                            keyboardType: TextInputType.name,
                                            validator: (value) {
                                              if (value == null || value.isEmpty) {
                                                return 'Please enter address';
                                              }
                                              return null;
                                            },
                                          ),
                                          Spacing.height(20),
                                          CommonText(
                                            text: 'Postal code',
                                            fontSize: AppDimensions.fontMedium,
                                            fontWeight: AppFontWeights.medium,
                                            color: AppColors.slateGray,
                                          ),
                                          Spacing.height(8),
                                          FCustomTextField(
                                            readOnly: !profileController.isEditMode.value,
                                            controller: profileController.fPostalController,
                                            hintText: '',
                                            fillColor: AppColors.gray,
                                            fillColorCheck: true,
                                            focusedPrefixIconColor: AppColors.buttonColor,
                                            focusedBorderColor: Colors.transparent,
                                            keyboardType: TextInputType.name,
                                            validator: (value) {
                                              if (value == null ||value.isEmpty) {
                                                return 'Please enter postal code';
                                              }
                                              return null;
                                            },
                                          ),
                                          Spacing.height(20),
                                          Obx(() {
                                            return CommonButton(
                                                width: double.infinity,
                                                text: profileController.isEditMode.value ? (profileController.isProfileLoading.value ? "Saving..." : "Save Profile") : "Edit Profile",
                                                fontSize: 13,
                                                backgroundColor:
                                                AppColors.pinkMagenta,
                                                isLoading: profileController.isProfileLoading.value,
                                                onPressed: () async {
                                                  if (profileController.isProfileLoading.value) {
                                                    return;
                                                  }

                                                  if (profileController.isEditMode.value) {
                                                    profileController.updateProfileData(
                                                        firstName: profileController.fFirstNameController.text.trim(),
                                                        lastName: profileController.fLastNameController.text.trim(),
                                                        email: profileController.fEmailController.text.trim(),
                                                        mobile: profileController.fNumberController.text.trim(),
                                                        address: profileController.fAddressController.text.trim(),
                                                        city: profileController.fCityController.text.trim(),
                                                        province: '',
                                                        industry: '',
                                                        postalCode: profileController.fPostalController.text.trim(),
                                                        country: profileController.countryName ?? 'India',
                                                        profileImage: profileController.profileImageFile.value
                                                    );
                                                         profileController.isEditMode.value = false;
                                                  } else {
                                                    profileController.isEditMode.value = true;
                                                  }
                                                });
                                          })
                                        ])))
                          ]))));
        }));
  }
}
