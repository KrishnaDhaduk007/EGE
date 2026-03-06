// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
//
// class ProfileEditWidget extends StatefulWidget {
//   final String initialName;
//   final String initialEmail;
//   final String initialPhone;
//   final String initialAddress;
//   final Function(Map<String, String>) onSave;
//   final VoidCallback? onCancel;
//
//   const ProfileEditWidget({
//     super.key,
//     required this.initialName,
//     required this.initialEmail,
//     required this.initialPhone,
//     required this.initialAddress,
//     required this.onSave,
//     this.onCancel,
//   });
//
//   @override
//   State<ProfileEditWidget> createState() => _ProfileEditWidgetState();
// }
//
// class _ProfileEditWidgetState extends State<ProfileEditWidget> {
//   late TextEditingController _nameController;
//   late TextEditingController _emailController;
//   late TextEditingController _phoneController;
//   late TextEditingController _addressController;
//   final _formKey = GlobalKey<FormState>();
//
//   @override
//   void initState() {
//     super.initState();
//     _nameController = TextEditingController(text: widget.initialName);
//     _emailController = TextEditingController(text: widget.initialEmail);
//     _phoneController = TextEditingController(text: widget.initialPhone);
//     _addressController = TextEditingController(text: widget.initialAddress);
//   }
//
//   @override
//   void dispose() {
//     _nameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     _addressController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Form(
//       key: _formKey,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           CommonText(
//             text: 'Edit Profile',
//             color: AppColors.buttonColor,
//             fontSize: AppDimensions.fontXLarge,
//             fontWeight: AppFontWeights.bold,
//           ),
//           Spacing.height(24),
//           _buildEditField(
//             label: 'Full Name',
//             controller: _nameController,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Please enter your name';
//               }
//               return null;
//             },
//           ),
//           Spacing.height(16),
//           _buildEditField(
//             label: 'Email Address',
//             controller: _emailController,
//             keyboardType: TextInputType.emailAddress,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Please enter your email';
//               }
//               if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
//                 return 'Please enter a valid email';
//               }
//               return null;
//             },
//           ),
//           Spacing.height(16),
//           _buildEditField(
//             label: 'Phone Number',
//             controller: _phoneController,
//             keyboardType: TextInputType.phone,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Please enter your phone number';
//               }
//               return null;
//             },
//           ),
//           Spacing.height(16),
//           _buildEditField(
//             label: 'Address',
//             controller: _addressController,
//             maxLines: 3,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Please enter your address';
//               }
//               return null;
//             },
//           ),
//           Spacing.height(32),
//           _buildActionButtons(),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildEditField({
//     required String label,
//     required TextEditingController controller,
//     TextInputType? keyboardType,
//     int maxLines = 1,
//     String? Function(String?)? validator,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         CommonText(
//           text: label,
//           color: AppColors.buttonColor,
//           fontSize: AppDimensions.fontMedium,
//           fontWeight: AppFontWeights.medium,
//         ),
//         Spacing.height(8),
//         TextFormField(
//           controller: controller,
//           keyboardType: keyboardType,
//           maxLines: maxLines,
//           validator: validator,
//           decoration: InputDecoration(
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12.r),
//               borderSide: BorderSide(color: AppColors.borderColor),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12.r),
//               borderSide: BorderSide(color: AppColors.borderColor),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12.r),
//               borderSide: BorderSide(color: AppColors.buttonColor, width: 2),
//             ),
//             errorBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12.r),
//               borderSide: BorderSide(color: AppColors.alertRed),
//             ),
//             focusedErrorBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12.r),
//               borderSide: BorderSide(color: AppColors.alertRed, width: 2),
//             ),
//             contentPadding: EdgeInsets.symmetric(
//               horizontal: 16.w,
//               vertical: 12.h,
//             ),
//             fillColor: AppColors.backGroundColor,
//             filled: true,
//           ),
//           style: TextStyle(
//             color: AppColors.buttonColor,
//             fontSize: AppDimensions.fontMedium,
//             fontWeight: AppFontWeights.medium,
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildActionButtons() {
//     return Row(
//       children: [
//         Expanded(
//           child: CommonButton(
//             text: 'Cancel',
//             backgroundColor: AppColors.lightGray,
//             textColor: AppColors.buttonColor,
//             onPressed: () {
//               if (widget.onCancel != null) {
//                 widget.onCancel!();
//               }
//             },
//           ),
//         ),
//         Spacing.width(16),
//         Expanded(
//           child: CommonButton(
//             text: 'Save Changes',
//             backgroundColor: AppColors.buttonColor,
//             textColor: AppColors.backGroundColor,
//             onPressed: () {
//               if (_formKey.currentState!.validate()) {
//                 final updatedData = {
//                   'name': _nameController.text,
//                   'email': _emailController.text,
//                   'phone': _phoneController.text,
//                   'address': _addressController.text,
//                 };
//                 widget.onSave(updatedData);
//               }
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileEditWidget extends StatefulWidget {
  final String initialName;
  final String initialEmail;
  final String initialPhone;
  final String initialAddress;
  final String? profileImageUrl ;
  final Function(Map<String, String>) onSave;
  final VoidCallback? onCancel;
  final bool isShowAddress;
  final bool  isLoading ;


  const ProfileEditWidget({
    super.key,
    required this.initialName,
    required this.initialEmail,
    required this.initialPhone,
    required this.initialAddress,
    this.profileImageUrl,
    required this.onSave,
    this.onCancel,
    this.isShowAddress = true,
    required this.isLoading,
  });

  @override
  State<ProfileEditWidget> createState() => _ProfileEditWidgetState();
}

class _ProfileEditWidgetState extends State<ProfileEditWidget> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _addressController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _emailController = TextEditingController(text: widget.initialEmail);
    _phoneController = TextEditingController(text: widget.initialPhone);
    _addressController = TextEditingController(text: widget.initialAddress);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Container(
        padding: AppDimensions.paddingAllXMedium,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonText(
              text: AppTexts.editProfile,
              color: AppColors.buttonColor,
              fontSize: AppDimensions.fontXMedium+2,
              fontWeight: AppFontWeights.bold,
            ),
            Spacing.height(24),
            Center(
              child: Stack(
                children: [
                  Container(
                    height: 104.h,
                    width: 104.w,
                    decoration: BoxDecoration(
                        color: AppColors.backGroundColor,
                        shape: BoxShape.circle,
                        image: DecorationImage(
                            image: NetworkImage(widget.profileImageUrl ??"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSg5rJ9bo6bWmO5V55oahnFe3fH8B38cp6guQ&s"),fit: BoxFit.cover)),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 6,
                    child: Container(
                      padding: EdgeInsets.all(6.r),
                      decoration: BoxDecoration(
                        color: AppColors.buttonColor,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.backGroundColor,
                          width: 2.w,
                        ),
                      ),
                      child: getSvgImage(
                        "edit.svg",
                        color: AppColors.backGroundColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Spacing.height(24),
            CommonText(
              text: AppTexts.name,
              color: AppColors.blueLightGray,
              fontSize: AppDimensions.fontMedium,
              fontWeight: FontWeight.w700,
            ),
            Spacing.height(12),
            CustomTextField(
              controller: _nameController,
              hintText: AppTexts.fullName,
              prefixIcon: Icons.person_2_outlined,
              prefixIconColor: AppColors.blueLightGray,
              focusedPrefixIconColor: AppColors.buttonColor,
              keyboardType: TextInputType.name,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return AppTexts.nameIsRequired;
                }
                if (value.trim().length < 3) {
                  return AppTexts.nameMustBeAtLeast;
                }
                return null;
              },
            ),
            Spacing.height(24),
            CommonText(
              text: AppTexts.email,
              color: AppColors.blueLightGray,
              fontSize: AppDimensions.fontMedium,
              fontWeight: FontWeight.w700,
            ),
            Spacing.height(12),
            CustomTextField(
              controller: _emailController,
              hintText: AppTexts.emailAddress,
              prefixIcon: Icons.email_outlined,
              prefixIconColor: AppColors.blueLightGray,
              focusedPrefixIconColor: AppColors.buttonColor,
              keyboardType: TextInputType.emailAddress,
              borderRadius: 60.r,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return AppTexts.pleaseEnterYourEmail;
                }
                if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$')
                    .hasMatch(value)) {
                  return AppTexts.invalidEmail;
                }
                return null;
              },
            ),
            Spacing.height(24),
            CommonText(
              text: AppTexts.phoneNumber,
              color: AppColors.blueLightGray,
              fontSize: AppDimensions.fontMedium,
              fontWeight: FontWeight.w700,
            ),
            Spacing.height(12),
            CustomTextField(
              controller: _phoneController,
              hintText: AppTexts.phoneNumber,
              prefixIcon: Icons.phone_outlined,
              prefixIconColor: AppColors.blueLightGray,
              focusedPrefixIconColor: AppColors.buttonColor,
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return AppTexts.pleaseEnterYourPhoneNumber;
                }
                return null;
              },
            ),
            if (widget.isShowAddress) ...[
              Spacing.height(24),
              CommonText(
                text: AppTexts.address,
                color: AppColors.blueLightGray,
                fontSize: AppDimensions.fontMedium,
                fontWeight: FontWeight.w700,
              ),
              Spacing.height(12),
              CustomTextField(
                controller: _addressController,
                hintText: AppTexts.address,
                prefixIcon: Icons.home_outlined,
                prefixIconColor: AppColors.blueLightGray,
                focusedPrefixIconColor: AppColors.buttonColor,
                keyboardType: TextInputType.multiline,
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return AppTexts.pleaseEnterYourAddress;
                  }
                  return null;
                },
              ),
            ],
            Spacing.height(32),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: CommonButton(
            text: AppTexts.cancel,
            backgroundColor: AppColors.lightGray,
            textColor: AppColors.buttonColor,
            onPressed: () {
              if (widget.onCancel != null) {
                widget.onCancel!();
              }
            },
          ),
        ),
        Spacing.width(16),
        Expanded(
          child: CommonButton(
            text: AppTexts.update,
            backgroundColor: AppColors.buttonColor,
            isLoading: widget.isLoading,
            textColor: AppColors.backGroundColor,
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                final updatedData = {
                  'name': _nameController.text,
                  'email': _emailController.text,
                  'phone': _phoneController.text,
                  'address': _addressController.text,
                };
                widget.onSave(updatedData);
              }
            },
          ),
        ),
      ],
    );
  }
}
