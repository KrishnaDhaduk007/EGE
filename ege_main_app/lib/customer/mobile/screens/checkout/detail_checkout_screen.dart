import 'package:ege_main_app/customer/controller/cart_checklist/cart_check_list_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/checkout/checkout_success_screen.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_payment_info_card.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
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

class DetailCheckoutScreen extends StatefulWidget {
  const DetailCheckoutScreen({super.key});

  @override
  State<DetailCheckoutScreen> createState() => _DetailCheckoutScreenState();
}

class _DetailCheckoutScreenState extends State<DetailCheckoutScreen> {
  CartCheckListController controller = Get.put(CartCheckListController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        showGradient: true,
        // leading: getSvgImage("app_bar_logo.svg"),
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        actions: [],
        title: AppTexts.detailCheckout,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: AppDimensions.paddingAllXMedium,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                Spacing.height(20),
                CommonText(
                  text: AppTexts.deliveryAddress,
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.bold,
                ),
                Spacing.height(20),
                Row(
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
                        child: getAssetImage("map.png"),
                      ),
                    ),
                    Spacing.width(16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Static content (no Obx needed)
                          CommonText(
                            text: AppTexts.home,
                            fontSize: AppDimensions.fontMedium,
                            fontWeight: AppFontWeights.bold,
                          ),
                          Spacing.height(6),
                          SizedBox(height: 4.h),
                          CommonText(
                            text: AppTexts.hintFullAddress,
                            fontSize: AppDimensions.fontSmall,
                            color: AppColors.blueLightGray,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Spacing.height(20),
                CommonText(
                  text: AppTexts.paymentMethod,
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.bold,
                ),
                Spacing.height(20),
                Container(
                  margin: EdgeInsets.only(bottom: 15.h),
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  decoration: BoxDecoration(
                    color: AppColors.backGroundColor,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: AppColors.lightGray,
                    ),
                  ),
                  child: Row(
                    children: [
                      // Icon Circle
                      Spacing.width(16),
                      Container(
                        padding: EdgeInsets.all(10.r),
                        decoration: BoxDecoration(
                          color: AppColors.lightXXGray,
                          shape: BoxShape.circle,
                        ),
                        child: getSvgImage("upi.svg"),
                      ),
                      Spacing.width(12),

                      // Title & Subtitle
                      CommonText(
                        text: AppTexts.upi,
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.bold,
                      ),
                      Spacer(),
                      CommonText(
                        text: AppTexts.random123upi,
                        fontSize: AppDimensions.fontSmall,
                        color: AppColors.blueLightGray,
                      ),
                      Spacing.width(16),
                    ],
                  ),
                ),
                Spacing.height(20),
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
                Spacing.height(10),
                OrderSummaryRow(
                  label: AppTexts.total,
                  value: '\$79.97',
                  valueColor: AppColors.buttonColor,
                  labelColor: AppColors.buttonColor,
                ),
                Spacing.height(30),
                TrendingNowSection(titleText: AppTexts.youMightAlsoLike),
              ],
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
              color: AppColors.transparent,
              width: double.infinity,
              child: CommonButton(
                width: double.infinity,
                text: AppTexts.confirmOrder,
                fontSize: 13,
                onPressed: () {
                  Get.to(CheckoutSuccessScreen());
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
