import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';

class PurchasedItemsCard extends StatelessWidget {
  final List<Map<String, dynamic>> purchasedItems;

  const PurchasedItemsCard({
    super.key,
    required this.purchasedItems,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonText(
          text: 'Purchased Item',
          color: AppColors.buttonColor,
          fontSize: AppDimensions.fontXMedium + 2,
          fontWeight: AppFontWeights.bold,
        ),
        Spacing.height(6),
        ...purchasedItems.map((item) => _buildPurchasedItemTile(item)),
      ],
    );
  }

  Widget _buildPurchasedItemTile(Map<String, dynamic> item) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CommonText(
                      text: item['name'] ?? '',
                      color: AppColors.buttonColor,
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: AppFontWeights.medium,
                    ),
                    if (item['hasLowCarbonIcon'] == true) ...[
                      Spacing.width(4),
                      getSvgImage(
                        "low_carbon_green.svg",
                        height: 20.h,
                        width: 20.w,
                        color: AppColors.greenColor,
                      ),
                    ],
                  ],
                ),
                Spacing.height(4),
                CommonText(
                  text: item['quantity'] ?? '',
                  color: AppColors.blueLightGray,
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.medium,
                ),
              ],
            ),
          ),

          // Price (Right Side)
          CommonText(
            text: item['price'] ?? '',
            color: AppColors.buttonColor,
            fontSize: AppDimensions.fontXMedium,
            fontWeight: AppFontWeights.medium,
          ),
        ],
      ),
    );
  }
}
