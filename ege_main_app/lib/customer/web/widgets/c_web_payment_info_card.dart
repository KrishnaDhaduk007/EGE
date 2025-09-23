import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CWebPaymentSummaryCard extends StatelessWidget {
  final String paymentMethod;
  final String subtotal;
  final String discount;
  final String subscriptionBenefit;
  final String deliveryFee;
  final String carbonImpact;
  final String total;

  const CWebPaymentSummaryCard({
    super.key,
    required this.paymentMethod,
    required this.subtotal,
    required this.discount,
    required this.subscriptionBenefit,
    required this.deliveryFee,
    required this.carbonImpact,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.r, vertical: 14.r),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: AppColors.lightGray,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonText(
            text: 'Payment Information',
            fontSize: AppDimensions.fontXMedium + 2,
            fontWeight: AppFontWeights.bold,
            color: AppColors.buttonColor,
          ),
          Spacing.height(16),
          OrderSummaryRow(
            label: 'Payment',
            value: paymentMethod,
            endImage: "upi.svg",
            showRightImage: true,
          ),
          Spacing.height(16),
          OrderSummaryRow(
            label: 'Subtotal',
            value: subtotal,
          ),
          Spacing.height(16),
          OrderSummaryRow(
            label: 'Discount',
            value: discount,
          ),
          Spacing.height(16),
          OrderSummaryRow(
            label: 'Subscription Benefit',
            value: subscriptionBenefit,
          ),
          Spacing.height(16),
          OrderSummaryRow(
            label: 'Delivery Fee',
            value: deliveryFee,
          ),
          Spacing.height(16),
          OrderSummaryRow(
            label: 'Carbon Impact',
            value: carbonImpact,
            image: "carbon.svg",
            valueColor: AppColors.pinkMagenta,
            labelColor: AppColors.pinkMagenta,
            showLeftImage: true,
          ),
          Spacing.height(5),
          Divider(color: AppColors.lightXGray),
          Spacing.height(5),
          OrderSummaryRow(
            label: 'Total',
            value: total,
            valueColor: AppColors.buttonColor,
            labelColor: AppColors.buttonColor,
          ),
        ],
      ),
    );
  }
}
class OrderSummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color labelColor;
  final Color valueColor;
  final FontWeight labelWeight;
  final FontWeight valueWeight;
  final double? fontSize;
  final String? image;
  final String? endImage;
  final Color? imageColor;
  final bool showLeftImage;
  final bool showRightImage;

  const OrderSummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.labelColor = AppColors.blueLightGray,
    this.valueColor = AppColors.buttonColor,
    this.labelWeight = AppFontWeights.medium,
    this.valueWeight = AppFontWeights.bold,
    this.fontSize,
    this.image,
    this.imageColor,
    this.endImage,
    this.showLeftImage = false,
    this.showRightImage = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CommonText(
          text: label,
          fontSize: fontSize ?? AppDimensions.fontMedium,
          fontWeight: labelWeight,
          color: labelColor,
        ),
        Spacing.width(3),
        showLeftImage && image != null
            ? Padding(
          padding: EdgeInsets.only(top: 3.h),
          child: getSvgImage(
            image!,
            color: imageColor ?? AppColors.pinkMagenta,
          ),
        )
            : SizedBox.shrink(),
        Spacer(),
        showRightImage && endImage != null
            ? Padding(
          padding: EdgeInsets.only(top: 3.h),
          child: getSvgImage(endImage!),
        )
            : SizedBox.shrink(),
        Spacing.width(4),
        CommonText(
          text: value,
          fontSize: fontSize ?? AppDimensions.fontMedium,
          fontWeight: valueWeight,
          color: valueColor,
        ),
      ],
    );
  }
}
