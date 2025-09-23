import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';

class PaymentMethodCard extends StatelessWidget {
  final String paymentMethod;

  const PaymentMethodCard({
    super.key,
    required this.paymentMethod,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonText(
          text: 'Payment Method',
          color: AppColors.buttonColor,
          fontSize: AppDimensions.fontXMedium + 2,
          fontWeight: AppFontWeights.bold,
        ),
        Spacing.height(12),
        Row(
          children: [
            CommonText(
              text: 'Payment',
              color: AppColors.blueLightGray,
              fontSize: AppDimensions.fontMedium,
              fontWeight: AppFontWeights.medium,
            ),
            const Spacer(),
            Row(
              children: [
                getSvgImage("upi.svg", height: 30.h, width: 30.w),
                Spacing.width(4),
                CommonText(
                  text: paymentMethod,
                  color: AppColors.buttonColor,
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.medium,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
