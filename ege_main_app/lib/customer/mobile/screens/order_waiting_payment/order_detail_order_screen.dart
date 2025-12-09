import 'package:ege_main_app/customer/controller/cart_checklist/cart_check_list_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/order_detail_tracking_screen.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_payment_info_card.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OrderDetailOrderScreen extends StatefulWidget {
  const OrderDetailOrderScreen({super.key});

  @override
  State<OrderDetailOrderScreen> createState() => _OrderDetailOrderScreenState();
}

class _OrderDetailOrderScreenState extends State<OrderDetailOrderScreen> {
  CartCheckListController controller = Get.put(CartCheckListController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        showGradient: true,
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.more_vert,
              color: AppColors.buttonColor,
            ),
            onPressed: () {
              print('Filter/Settings pressed');
            },
          ),
        ],
        title: AppTexts.detailOrder,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: AppDimensions.paddingAllXMedium,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                      color: AppColors.lightXPick,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10.r),
                          decoration: BoxDecoration(
                            color: AppColors.darkOrange,
                            shape: BoxShape.circle,
                          ),
                          child: getSvgImage("delivered.svg"),
                        ),
                        Spacing.width(12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommonText(
                                text: AppTexts.inProgress,
                                fontSize: AppDimensions.fontSmall,
                                fontWeight: AppFontWeights.bold,
                                color: AppColors.darkOrange,
                              ),
                              CommonText(
                                text: AppTexts.ordersWillBeReceived,
                                fontSize: 10,
                                fontWeight: AppFontWeights.medium,
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right, color: AppColors.buttonColor),
                      ],
                    ),
                  ),
                  Spacing.height(30),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CommonText(
                        text: AppTexts.purchaseNumber,
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: AppFontWeights.medium,
                      ),
                      Spacer(),
                      CommonText(
                        text: AppTexts.hintText2509226632,
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.blueLightGray,
                      ),
                    ],
                  ),
                  Spacing.height(5),
                  Divider(color: AppColors.lightXGray),
                  Spacing.height(5),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CommonText(
                        text: AppTexts.orderDate,
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: AppFontWeights.medium,
                      ),
                      Spacer(),
                      CommonText(
                        text: '24 July 2025, 05:00 PM',
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.blueLightGray,
                      ),
                    ],
                  ),
                  Spacing.height(30),
                  CommonText(
                    text: AppTexts.purchasedItem,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                  ),
                  Spacing.height(20),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: controller.items.length,
                    separatorBuilder: (context, index) => SizedBox(),
                    itemBuilder: (context, index) {
                      final item = controller.items[index];
                      // final itemId = item['id'];

                      return InkWell(
                        onTap: () {},
                        child: Container(
                          color: AppColors.backGroundColor,
                          child: Padding(
                            padding: EdgeInsets.only(bottom: 15.h),
                            child: Row(
                              children: [
                                // Image container (static - no Obx needed)
                                Container(
                                  height: 88.h,
                                  width: 88.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.r),
                                    color: Colors.grey[200],
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8.r),
                                    child: Image.network(
                                      "https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=300&h=200&fit=crop",
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return Container(
                                          color: Colors.grey[300],
                                          child: const Icon(Icons.error),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                Spacing.width(16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Static content (no Obx needed)
                                      CommonText(
                                        text: item['name'],
                                        fontSize: AppDimensions.fontMedium,
                                        fontWeight: AppFontWeights.bold,
                                      ),
                                      Spacing.height(6),
                                      CommonText(
                                        text: "${AppTexts.quantity}: ${item['quantity_text']}",
                                        fontSize: AppDimensions.fontSmall,
                                        fontWeight: AppFontWeights.medium,
                                      ),
                                      Spacing.height(6),
                                      CommonText(
                                        text: "\$${item['price'].toStringAsFixed(2)}",
                                        fontSize: AppDimensions.fontMedium,
                                        fontWeight: AppFontWeights.bold,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  Spacing.height(15),
                  CommonText(
                    text: AppTexts.shippingInformation,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                  ),
                  Spacing.height(15),
                  OrderSummaryRow(
                    label: AppTexts.shipment,
                    value: 'Sameday',
                  ),
                  Spacing.height(15),
                  OrderSummaryRow(
                    label: AppTexts.receipt,
                    image: "copy.svg",
                    imageColor: AppColors.blueLightGray,
                    value: '000458679674',
                  ),
                  Spacing.height(15),
                  OrderSummaryRow(
                    label: AppTexts.deliveryAddress,
                    value: 'Home',
                  ),
                  Spacing.height(20),
                  CommonText(
                    text: AppTexts.paymentInformation,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                  ),
                  Spacing.height(15),
                  OrderSummaryRow(
                    label: AppTexts.payment,
                    value: 'random@upi',
                    endImage: "upi.svg",
                  ),
                  Spacing.height(20),
                  CommonText(
                    text: AppTexts.paymentInformation,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                  ),
                  Spacing.height(15),
                  OrderSummaryRow(
                    label:AppTexts.payment,
                    value: 'random@upi',
                  ),
                  Spacing.height(10),
                  OrderSummaryRow(
                    label: AppTexts.subTotal,
                    value: '\$96.97',
                  ),
                  Spacing.height(10),
                  OrderSummaryRow(
                    label: AppTexts.discount,
                    value: '-\$10.00',
                  ),
                  Spacing.height(10),
                  OrderSummaryRow(
                    label: AppTexts.subscriptionBenefit,
                    value: '\$0.00',
                  ),
                  Spacing.height(10),
                  OrderSummaryRow(
                    label: AppTexts.deliveryFee,
                    value: 'Free',
                    valueColor: AppColors.alertRed,
                  ),
                  Spacing.height(10),
                  OrderSummaryRow(
                    label: AppTexts.carbonImpact,
                    value: '-\$5.00',
                    image: "carbon.svg",
                    valueColor: AppColors.pinkMagenta,
                    labelColor: AppColors.pinkMagenta,
                  ),
                  // Spacing.height(10),
                  Spacing.height(5),
                  Divider(color: AppColors.lightXGray),
                  Spacing.height(5),
                  OrderSummaryRow(
                    label: AppTexts.total,
                    value: '\$79.97',
                    valueColor: AppColors.buttonColor,
                    labelColor: AppColors.buttonColor,
                  ),
                  Spacing.height(100),
                ],
              ),
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.height),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              // height: 50,
              padding: AppDimensions.paddingAllLarge,
              color: AppColors.backGroundColor,
              width: double.infinity,
              child: CommonButton(
                width: double.infinity,
                text: AppTexts.trackOrder,
                fontSize: 13,
                onPressed: () {
                  // Get.to(OrderDetailInvoiceScreen());
                  Get.to(OrderDetailTrackingScreen());
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
