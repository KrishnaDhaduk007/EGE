import 'package:ege_main_app/customer/web/widgets/c_web_order_summary_card.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_payment_method_card.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_purchased_items_card.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';

class ProfileDetailsWidget extends StatelessWidget {
  final String invoiceNumber;
  final String totalPayment;
  final String purchaseTime;
  final List<Map<String, dynamic>> purchasedItems;
  final String paymentMethod;
  final Map<String, String> orderSummary;
  final String orderTotal;

  const ProfileDetailsWidget({
    super.key,
    required this.invoiceNumber,
    required this.totalPayment,
    required this.purchaseTime,
    required this.purchasedItems,
    required this.paymentMethod,
    required this.orderSummary,
    required this.orderTotal,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildInvoiceHeader(),
        Spacing.height(25),
        _buildPaymentSummaryCard(),
        Spacing.height(25),
        // _buildPurchasedItems(),
        PurchasedItemsCard(purchasedItems: purchasedItems),
        Spacing.height(24),
        // _buildPaymentMethod(),
        PaymentMethodCard(paymentMethod: paymentMethod),
        Spacing.height(24),
        // _buildOrderSummary(),
        OrderSummaryCard(
          orderSummaryTitle: 'Order Summary',
          subtotal: orderSummary['Subtotal'] ?? '',
          discount: orderSummary['Discount'] ?? '',
          subscriptionBenefit: orderSummary['Subscription Benefit'] ?? '',
          deliveryFee: orderSummary['Delivery Fee'] ?? '',
          carbonImpact: orderSummary['Carbon Impact'] ?? '',
          orderTotal: orderTotal,
          isShowTotal: true,
        ),
      ],
    );
  }

  Widget _buildInvoiceHeader() {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonText(
              text: 'Invoice number',
              color: AppColors.blueLightGray,
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.medium,
            ),
            Spacing.height(8),
            CommonText(
              text: invoiceNumber,
              color: AppColors.buttonColor,
              fontSize: AppDimensions.fontXLarge,
              fontWeight: AppFontWeights.bold,
            ),
          ],
        ),
        Spacer(),
        Container(
          padding: EdgeInsets.all(18.r),
          decoration: BoxDecoration(
            color: AppColors.lightXXGray,
            shape: BoxShape.circle,
          ),
          child: getSvgImage("receipt_text.svg"),
        ),
      ],
    );
  }

  Widget _buildPaymentSummaryCard() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMedium,
        vertical: AppDimensions.paddingMedium - 4,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.lightGray),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText(
                text: 'Total Payment:',
                color: AppColors.blueLightGray,
                fontSize: AppDimensions.fontMedium,
                fontWeight: AppFontWeights.medium,
              ),
              Spacing.height(4),
              CommonText(
                text: totalPayment,
                color: AppColors.buttonColor,
                fontSize: AppDimensions.fontXMedium,
                fontWeight: AppFontWeights.bold,
              ),
            ],
          ),
          Spacer(),
          Column(
            children: [
              CommonText(
                text: 'Purchase Time:',
                color: AppColors.blueLightGray,
                fontSize: AppDimensions.fontMedium,
                fontWeight: AppFontWeights.medium,
              ),
              Spacing.height(4),
              CommonText(
                text: purchaseTime,
                color: AppColors.buttonColor,
                fontSize: AppDimensions.fontXMedium,
                fontWeight: AppFontWeights.bold,
              ),
            ],
          )
        ],
      ),
    );
  }

  // Widget _buildPurchasedItems() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       CommonText(
  //         text: 'Purchased Item',
  //         color: AppColors.buttonColor,
  //         fontSize: AppDimensions.fontXMedium + 2,
  //         fontWeight: AppFontWeights.bold,
  //       ),
  //       Spacing.height(12),
  //       ...purchasedItems.map((item) => _buildPurchasedItemTile(item)),
  //     ],
  //   );
  // }

  // Widget _buildPurchasedItemTile(Map<String, dynamic> item) {
  //   return ListTile(
  //     visualDensity: VisualDensity(horizontal: 0.w, vertical: -4.h),
  //     contentPadding: EdgeInsets.zero,
  //     title: Row(
  //       children: [
  //         CommonText(
  //           text: item['name'] ?? '',
  //           color: AppColors.buttonColor,
  //           fontSize: AppDimensions.fontXMedium,
  //           fontWeight: AppFontWeights.medium,
  //         ),
  //         if (item['hasLowCarbonIcon'] == true) ...[
  //           Spacing.width(4),
  //           getSvgImage(
  //             "low_carbon_green.svg",
  //             height: 34.h,
  //             width: 34.w,
  //             color: AppColors.pinkMagenta,//AppColors.greenColor,
  //           ),
  //         ],
  //       ],
  //     ),
  //     subtitle: CommonText(
  //       text: item['quantity'] ?? '',
  //       color: AppColors.blueLightGray,
  //       fontSize: AppDimensions.fontMedium,
  //       fontWeight: AppFontWeights.medium,
  //     ),
  //     trailing: CommonText(
  //       text: item['price'] ?? '',
  //       color: AppColors.buttonColor,
  //       fontSize: AppDimensions.fontXMedium,
  //       fontWeight: AppFontWeights.medium,
  //     ),
  //   );
  // }

  // Widget _buildPaymentMethod() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       CommonText(
  //         text: 'Payment Method',
  //         color: AppColors.buttonColor,
  //         fontSize: AppDimensions.fontXMedium + 2,
  //         fontWeight: AppFontWeights.bold,
  //       ),
  //       Spacing.height(12),
  //       Row(
  //         children: [
  //           CommonText(
  //             text: 'Payment',
  //             color: AppColors.blueLightGray,
  //             fontSize: AppDimensions.fontMedium,
  //             fontWeight: AppFontWeights.medium,
  //           ),
  //           Spacer(),
  //           Row(
  //             children: [
  //               getSvgImage("upi.svg", height: 30.h, width: 30.w),
  //               Spacing.width(4),
  //               CommonText(
  //                 text: paymentMethod,
  //                 color: AppColors.buttonColor,
  //                 fontSize: AppDimensions.fontXMedium,
  //                 fontWeight: AppFontWeights.medium,
  //               ),
  //             ],
  //           ),
  //         ],
  //       ),
  //     ],
  //   );
  // }

  // Widget _buildOrderSummary() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       CommonText(
  //         text: 'Order Summary',
  //         color: AppColors.buttonColor,
  //         fontSize: AppDimensions.fontXMedium + 2,
  //         fontWeight: AppFontWeights.bold,
  //       ),
  //       Spacing.height(8),
  //       ...orderSummary.entries.map((entry) => _buildSummaryRow(
  //             entry.key,
  //             entry.value,
  //             isSpecial: _isSpecialRow(entry.key),
  //           )),
  //       Divider(color: AppColors.borderColor),
  //       _buildSummaryRow('Order Total', orderTotal, isTotal: true),
  //     ],
  //   );
  // }

  // Widget _buildSummaryRow(String label, String value,
  //     {bool isSpecial = false, bool isTotal = false}) {
  //   return Padding(
  //     padding: EdgeInsets.symmetric(vertical: 4.h),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         isSpecial && label == 'Carbon Impact'
  //             ? Row(
  //                 children: [
  //                   CommonText(
  //                     text: label,
  //                     color: AppColors.pinkMagenta,
  //                     fontSize: isTotal
  //                         ? AppDimensions.fontSmall
  //                         : AppDimensions.fontMedium,
  //                     fontWeight: AppFontWeights.medium,
  //                   ),
  //                   Spacing.width(4),
  //                   getSvgImage(
  //                     "low_carbon_green.svg",
  //                     height: 34.h,
  //                     width: 34.w,
  //                     color: AppColors.pinkMagenta,//AppColors.greenColor,
  //                   ),
  //                 ],
  //               )
  //             : CommonText(
  //                 text: label,
  //                 color: isSpecial
  //                     ? getLabelColor(label)
  //                     : AppColors.blueLightGray,
  //                 fontSize: isTotal
  //                     ? AppDimensions.fontSmall
  //                     : AppDimensions.fontMedium,
  //                 fontWeight: AppFontWeights.medium,
  //               ),
  //         CommonText(
  //           text: value,
  //           color: isSpecial ? _getValueColor(label) : AppColors.buttonColor,
  //           fontSize: isTotal ? AppDimensions.fontSmall : AppDimensions.fontXMedium,
  //           fontWeight: isTotal ? AppFontWeights.bold : AppFontWeights.medium,
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // bool _isSpecialRow(String label) {
  //   return ['Delivery Fee', 'Carbon Impact'].contains(label);
  // }

  Color getLabelColor(String label) {
    switch (label) {
      case 'Carbon Impact':
        return AppColors.pinkMagenta;
      default:
        return AppColors.blueLightGray;
    }
  }

  // Color _getValueColor(String label) {
  //   switch (label) {
  //     case 'Delivery Fee':
  //       return AppColors.alertRed;
  //     case 'Carbon Impact':
  //       return AppColors.pinkMagenta;
  //     default:
  //       return AppColors.buttonColor;
  //   }
  // }
}
