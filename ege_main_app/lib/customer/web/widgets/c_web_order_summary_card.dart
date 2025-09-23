import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';

class OrderSummaryCard extends StatelessWidget {
  final String orderSummaryTitle;
  final String subtotal;
  final String discount;
  final String subscriptionBenefit;
  final String deliveryFee;
  final String carbonImpact;
  final String? orderTotal;
  final bool isShowTotal;

  const OrderSummaryCard(
      {super.key,
      required this.orderSummaryTitle,
      required this.subtotal,
      required this.discount,
      required this.subscriptionBenefit,
      required this.deliveryFee,
      required this.carbonImpact,  this.orderTotal,this.isShowTotal = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonText(
            text: orderSummaryTitle,
            // text: 'Order Summary',
            color: AppColors.buttonColor,
            fontSize: AppDimensions.fontXMedium + 2,
            fontWeight: AppFontWeights.bold,
          ),
          Spacing.height(22),
          _summaryRow("Subtotal", subtotal),
          Spacing.height(8),
          _summaryRow("Discount", discount),
          Spacing.height(8),
          _summaryRow("Subscription Benefit", subscriptionBenefit),
          Spacing.height(8),
          _summaryRow("Delivery Fee", deliveryFee, valueColor: AppColors.alertRed),
          Spacing.height(8),
          _summaryRow("Carbon Impact", carbonImpact, color: AppColors.pinkMagenta, icon: getSvgImage("low_carbon_green.svg", height: 34.h, width: 34.w, color: AppColors.greenColor,),),
          if(isShowTotal)
            Column(
              children: [
                Spacing.height(8),
                Divider(color: AppColors.lightGray),
                Spacing.height(8),
                _summaryRow("Order Total", orderTotal??"", valueFontSize: AppDimensions.fontMedium,),
              ],
            )

        ],
      ),
    );
  }

  Widget _summaryRow(String title, String value, {Color? color, Widget? icon, double? valueFontSize,  Color? valueColor,
  }) {
    return Row(
      children: [
        CommonText(
          text: title,
          color: color ?? AppColors.blueLightGray,
          fontSize:valueFontSize ?? AppDimensions.fontXMedium,
          fontWeight: AppFontWeights.medium,
        ),
        if (icon != null) ...[
          Spacing.width(4),
          icon,
        ],
        const Spacer(),
        CommonText(
          text: value,
          color: valueColor ?? AppColors.buttonColor,
          fontSize: valueFontSize ?? AppDimensions.fontXMedium + 2,
          fontWeight: AppFontWeights.bold,
        ),
      ],
    );
  }
}
