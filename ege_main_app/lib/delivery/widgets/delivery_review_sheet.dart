import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
/// Added 01/09
class DeliveryReviewSheet extends StatefulWidget {
  final void Function(File? photo, String reviewText)? reviewOnPressed;
  final TextEditingController writeReviewController;
  final bool isReviewLoading;
  final bool? isAddReviewButton;
  const DeliveryReviewSheet({super.key,this.reviewOnPressed,required this.writeReviewController,required this.isReviewLoading,  this.isAddReviewButton = false});

  @override
  State<DeliveryReviewSheet> createState() => _DeliveryReviewSheetState();
}

class _DeliveryReviewSheetState extends State<DeliveryReviewSheet> {
  // final TextEditingController _writeReviewController = TextEditingController();
  File? _selectedImage;

  Future<void> _pickImage() async {
    final File? image = await pickImageFromGallery();
    if (image != null) {
      setState(() {
        _selectedImage = image;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: EdgeInsets.all(16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                InkWell(
                  child: Icon(Icons.close, color: AppColors.blueLightGray, size: 25.sp),
                  onTap: () => Get.back(),
                ),
                Spacing.width(10),
                CommonText(
                  text: "Add Photo & Review",
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.bold,
                  color: AppColors.buttonColor,
                ),
              ],
            ),
            Spacing.height(24),
            GestureDetector(
              onTap: _pickImage,
              child: DottedBorder(
                // options: RoundedRectDottedBorderOptions(
                //   radius: Radius.circular(12.r),
                //   strokeWidth: 2,
                //   dashPattern: const [6, 3],
                //   color: Colors.grey.shade400,
                // ),
                color: AppColors.lightGray,
                borderType: BorderType.RRect,
                radius: Radius.circular(12.r),
                dashPattern: [6, 3],
                strokeWidth: 2,
                child: Container(
                  height: 88.h,
                  width: 88.h,
                  decoration: BoxDecoration(
                    color: AppColors.backGroundColor,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: _selectedImage == null
                      ? Icon(Icons.camera_alt, color: AppColors.blueLightGray, size: 28.sp)
                      : ClipRRect(
                    borderRadius: BorderRadius.circular(16.r),
                    child: Image.file(
                      _selectedImage!,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
            Spacing.height(24),
            CommonText(
              text: "Add Review",
              fontSize: AppDimensions.fontMedium,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
            ),
            Spacing.height(12),
            CustomTextField(
              controller: widget.writeReviewController,
              hintText: 'Write a review for customer...',
              keyboardType: TextInputType.multiline,
              borderRadius: 12.r,
              maxLines: 3,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Message is required';
                }
                if (value.trim().length < 3) {
                  return 'Message must be at least 3 characters';
                }
                return null;
              },
            ),

            Spacing.height(24),

            // Button
            CommonButton(
              width: double.infinity,
              text: (widget.isAddReviewButton ?? false) ? "Add Review" : 'Complete Delivery',
              backgroundColor: AppColors.pinkMagenta,
              textColor: AppColors.backGroundColor,
              isLoading: widget.isReviewLoading,
              onPressed: () {
                final reviewText = widget.writeReviewController.text.trim();
                widget.reviewOnPressed?.call(_selectedImage, reviewText);
              },
              // onPressed: () {
              //   Get.back(); // Close bottom sheet
              //   Get.offAll(() => DeliveryScreen(isStartDelivery: true));
              // },
            ),
            Spacing.height(12),
          ],
        ),
      ),
    );
  }
}
