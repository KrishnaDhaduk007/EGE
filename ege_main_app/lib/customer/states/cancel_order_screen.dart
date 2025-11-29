import 'package:ege_main_app/delivery/controller/home/delivery_home_controller.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

/// add new N. 01/06
class CancelOrderScreen extends StatefulWidget {
  final bool isCancelOrderDialog;
  final String? orderId;
  final String? sourceScreen;
  const CancelOrderScreen({super.key, this.isCancelOrderDialog = false, this.orderId, this.sourceScreen});

  @override
  State<CancelOrderScreen> createState() => _CancelOrderScreenState();
}

class _CancelOrderScreenState extends State<CancelOrderScreen> {
  final DHomeController dHomeController = Get.put(DHomeController());

  String? selectedReason;
  final TextEditingController _otherReasonController = TextEditingController();

  final List<String> cancellationReasons = [
    'Want to change order',
    'Want to enter/change the voucher code',
    'Don\'t want to continue payment',
    'Find cheaper prices in other stores',
    'Don\'t want to buy',
    'Others',
  ];

  @override
  void dispose() {
    _otherReasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: widget.isCancelOrderDialog
          ? PreferredSize(
              preferredSize: Size.fromHeight(kToolbarHeight),
              child: Padding(
                padding: EdgeInsets.only(
                  left: AppDimensions.paddingLarge,
                  right: AppDimensions.paddingLarge,
                  top: AppDimensions.paddingLarge,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonText(
                      text: "Reason for Cancellation",
                      color: AppColors.buttonColor,
                      fontSize: AppDimensions.fontLarge,
                      fontWeight: FontWeight.bold,
                    ),
                    InkWell(
                      onTap: () => Get.back(),
                      child: const Icon(
                        Icons.close,
                        color: AppColors.blueLightGray,
                      ),
                    ),
                  ],
                ),
              ),
            )
          : CommonAppBar(
              title: "Reason for Cancellation",
              showGradient: true,
              leading: InkWell(
                onTap: () => Get.back(),
                child: const Icon(Icons.close, color: AppColors.blueLightGray),
              ),
              actions: [],
            ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacing.height(15),
              CommonText(
                text: "Why do you want to cancel the order?",
                color: AppColors.blueLightGray,
                fontSize: AppDimensions.fontMedium,
                fontWeight: FontWeight.w500,
              ),
              Spacing.height(22),
              ...cancellationReasons.map(
                (reason) => GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedReason = reason;
                    });
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 6.h),
                    child: Row(
                      children: [
                        Transform.scale(
                          scale: 1.2,
                          child: Radio<String>(
                            value: reason,
                            groupValue: selectedReason,
                            onChanged: (value) {
                              setState(() {
                                selectedReason = value;
                              });
                            },
                            fillColor: MaterialStateColor.resolveWith((states) {
                              if (states.contains(MaterialState.selected)) {
                                return AppColors.buttonColor;
                              } else {
                                return AppColors.lightGray;
                              }
                            }),
                            activeColor: AppColors.buttonColor,
                            visualDensity: VisualDensity.compact,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: CommonText(
                            text: reason,
                            color: AppColors.buttonColor,
                            fontSize: AppDimensions.fontMedium,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Spacing.height(18),
              CustomTextField(
                controller: _otherReasonController,
                hintText: 'Write a message...',
                keyboardType: TextInputType.multiline,
                borderRadius: 12.r,
                maxLines: 4,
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
              Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: AppColors.darkOrange.withOpacity(0.13),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    getSvgImage("alert-circle.svg",
                        color: AppColors.darkOrange, height: 24.h, width: 24.w),
                    Spacing.width(8),
                    Expanded(
                      child: CommonText(
                        text:
                            "Please select the reason for cancelling the order. This action will cancel all products in this order. This action cannot be undone.",
                        color: AppColors.darkOrange,
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Spacing.height(34),
              Obx(() {
                return CommonButton(
                  text: 'Confirm Cancellation',
                  fontSize: AppDimensions.fontMedium,
                  backgroundColor: AppColors.pinkMagenta,//buttonColor,
                  isLoading: dHomeController.declineOrderLoading.value,
                  textColor: AppColors.backGroundColor,
                  width: double.infinity,
                  onPressed: () {
                    if (selectedReason == null && _otherReasonController.text.trim().isEmpty) {
                      Constant().showCommonSnackBar(message: "Please select or write a reason", isError: true,);
                      return;
                    }

                    final reason = selectedReason == "Others" ? _otherReasonController.text.trim() : selectedReason ?? _otherReasonController.text.trim();
                    if (widget.orderId != null) {
                      dHomeController.declineOrder(orderId: widget.orderId!, reason: reason, sourceScreen: widget.sourceScreen);
                    } else {
                      Constant().showCommonSnackBar(message: "Order ID not available", isError: true);
                    }
                  },     );
              },),
              Spacing.height(32),
            ],
          ),
        ),
      ),
    );
  }
}
