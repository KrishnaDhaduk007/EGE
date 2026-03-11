import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CWebShippingInfoCard extends StatelessWidget {
  final String shipmentTitle;
  final String receiptTitle;
  final String deliveryAddressTitle;

  final String shipmentValue;
  final String receiptValue;
  final String deliveryAddressValue;

  const CWebShippingInfoCard({
    super.key,
    required this.shipmentTitle,
    required this.receiptTitle,
    required this.deliveryAddressTitle,
    required this.shipmentValue,
    required this.receiptValue,
    required this.deliveryAddressValue,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // final isTabletOrMobile = constraints.maxWidth < 900;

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
                text: 'Shipping Information',
                fontSize: AppDimensions.fontXMedium + 2,
                fontWeight: AppFontWeights.bold,
                color: AppColors.buttonColor,
              ),
              Spacing.height(16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CommonText(
                    text: shipmentTitle,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.medium,
                    color: AppColors.blueLightGray,
                  ),
                  CommonText(
                    text: shipmentValue,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.buttonColor,
                  ),
                ],
              ),
              Spacing.height(16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CommonText(
                    text: receiptTitle,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.medium,
                    color: AppColors.blueLightGray,
                  ),
                  CommonText(
                    text: receiptValue,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.buttonColor,
                  ),
                ],
              ),
              Spacing.height(16),
              Row(
                children: [
                  CommonText(
                    text: deliveryAddressTitle,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.medium,
                    color: AppColors.blueLightGray,
                  ),
                  const Spacer(),
                  Expanded(
                    child: CommonText(
                      text: deliveryAddressValue,
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.bold,
                      color: AppColors.buttonColor,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );


  }
}
