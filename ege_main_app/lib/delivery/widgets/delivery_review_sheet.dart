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

import '../../customer/widgets/constant_widget.dart';
import '../../customer/widgets/custom_rating_bar.dart';
import '../../utils/app_texts.dart';
import '../model/history/delivery_history_model.dart';
/// Added 01/09
class DeliveryReviewSheet extends StatefulWidget {
  final void Function(File? photo, String reviewText)? reviewOnPressed;
  final TextEditingController writeReviewController;
  final bool isReviewLoading;
  final DeliveryHistoryProductModel? products;
  const DeliveryReviewSheet({super.key,this.reviewOnPressed,required this.writeReviewController,required this.isReviewLoading,  this.products});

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
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacing.height(22),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CommonText(
                    text: "Add Review",
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.buttonColor,
                  ),
                  InkWell(
                    child: Icon(Icons.close, color: AppColors.blueLightGray, size: 25.sp),
                    onTap: () => Get.back(),
                  ),
                ],
              ),
              Spacing.height(24),
              CommonText(
                text: AppTexts.whyDoYouWantToCancelTheOrder,
                color: AppColors.blueLightGray,
                fontSize: AppDimensions.fontMedium,
                fontWeight: FontWeight.w500,
              ),

              Spacing.height(24),
              Container(
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(16) ,border: Border.all(color: AppColors.lightGray)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 69.w,
                            height: 72.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.grey[200],
                            ),
                            child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: widget.products != null &&  widget.products!.image.isNotEmpty
                                    ? Image.network(
                                  widget.products!.image,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.error),
                                )
                                    : getAssetImage(
                                  "mushrooms.png",
                                  boxFit: BoxFit.cover,
                                )),
                          ),
                          Spacing.width(16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CommonText(
                                  text:  widget.products?.name ?? '-',
                                  fontSize: AppDimensions.fontNenoSmall,
                                  fontWeight: AppFontWeights.bold,
                                ),
                                Spacing.height(4),
                                CommonText(
                                  text: '${AppTexts.quantity}: ${ widget.products?.qty ?? 0}',
                                  fontSize: AppDimensions.fontNenoSmall,
                                  fontWeight: AppFontWeights.medium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Spacing.height(10),
                      CustomRatingBar(
                        currentRating: 3,
                        onRatingChanged: (rating) {
                        },
                        allowHalfRating: true,
                        size: 23.r,
                        activeColor: AppColors.darkOrange,
                        isReadOnly: true,
                        inactiveColor: Colors.amber,
                      ),
                    ],
                  ),
                ),
              ),
              Spacing.height(24),
              GestureDetector(
                onTap: _pickImage,
                child: DottedBorder(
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

              CommonButton(
                width: double.infinity,
                text: 'Add Review',
                backgroundColor: AppColors.buttonColor,
                textColor: AppColors.backGroundColor,
                isLoading: widget.isReviewLoading,
                onPressed: () {
                  final reviewText = widget.writeReviewController.text.trim();
                  widget.reviewOnPressed?.call(_selectedImage, reviewText);
                },
              ),
              Spacing.height(12),
            ],
          ),
        ),
      ),
    );
  }
}
