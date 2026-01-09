import 'package:ege_main_app/customer/controller/transaction/customer_transaction_contoller.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/customer_mobile_settings_screen.dart';
import 'package:ege_main_app/farmer/screen/get_help/farmer_get_help_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerMobileTransactionScreen extends StatefulWidget {
  const CustomerMobileTransactionScreen({super.key});

  @override
  State<CustomerMobileTransactionScreen> createState() => _CustomerMobileTransactionScreenState();
}

class _CustomerMobileTransactionScreenState extends State<CustomerMobileTransactionScreen> {
  final CustomerTransactionController customerTransactionController = Get.put(CustomerTransactionController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.buttonColor,
      appBar: CommonAppBar(
        forceMaterialTransparency: true,
        iconColor: AppColors.backGroundColor,
        textColor: AppColors.backGroundColor,
        title: AppTexts.transaction,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.backGroundColor),
        ),
        actions: [
          IconButton(
            icon: getSvgImage(ImagePath.questionCircleOutlined, color: AppColors.backGroundColor),
            onPressed: () {
              Get.to(FarmerGetHelpScreen());
            },
          ),
          IconButton(
            icon: getSvgImage(ImagePath.settingSvg, color: AppColors.backGroundColor),
            onPressed: () {
              Get.to(CustomerMobileSettingsScreen());
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Column(
            children: [
              Spacing.height(30),
              CommonText(
                text: AppTexts.totalSpend,
                color: AppColors.blueLightGray,
                fontSize: AppDimensions.fontSmall,
                fontWeight: FontWeight.w500,
              ),
              Spacing.height(8),
              Obx(() => CommonText(
                    text: "₹${customerTransactionController.getTotalSpend().toStringAsFixed(2)}",
                    color: AppColors.backGroundColor,
                    fontSize: AppDimensions.fontLarge + 20.sp,
                    fontWeight: FontWeight.w700,
                  )),
              Spacing.height(25),
            ],
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.backGroundColor,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Spacing.height(24),
                    customerTransactionController.getFilteredTransactionCount() == 0
                        ? SizedBox.shrink()
                        : CommonText(
                            text: AppTexts.transactions,
                            color: AppColors.buttonColor,
                            fontSize: AppDimensions.fontXMedium + 2.sp,
                            fontWeight: AppFontWeights.extraBold,
                          ),
                    Spacing.height(16),
                    Expanded(
                      child: Obx(() {
                        if (customerTransactionController.isHistoryLoading.value) {
                          return Center(child: CommonLoader(color: AppColors.buttonColor));
                        }

                        if (customerTransactionController.getFilteredTransactionCount() == 0) {
                          return NoDataFound(message: AppTexts.noTransactionsFound);
                        }

                        return Column(
                          children: [
                            Expanded(
                              child: ListView.builder(
                                itemCount: customerTransactionController.getTransactionsByDate().keys.length,
                                physics: AlwaysScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  final createAtDate = customerTransactionController.getTransactionsByDate().keys.toList()..sort((a, b) => b.compareTo(a));
                                  final createDate = createAtDate[index];
                                  final transactionsForDate = customerTransactionController.getTransactionsByDate()[createDate]!;

                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.only(bottom: 16.h),
                                        child: CommonText(
                                          text: getCreateAtDate(createDate),
                                          color: AppColors.blueLightGray,
                                          fontSize: AppDimensions.fontMedium,
                                          fontWeight: AppFontWeights.extraBold,
                                        ),
                                      ),
                                      ...transactionsForDate.map((order) => Padding(
                                            padding: EdgeInsets.only(bottom: 16.h),
                                            child: Row(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Container(
                                                  padding: EdgeInsets.all(13.r),
                                                  decoration: BoxDecoration(color: AppColors.blueLightGray.withOpacity(0.14), shape: BoxShape.circle),
                                                  child: getSvgImage(order.paymentStatus != AppTexts.succeeded ? "arrow-bar-down.svg" : "arrow-bar-up.svg", width: 20.w, height: 20.h),
                                                ),
                                                Spacing.width(16),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      CommonText(
                                                        text: "${AppTexts.order} #${order.orderId?.sId ?? '-'}",
                                                        color: AppColors.buttonColor,
                                                        fontSize: AppDimensions.fontMedium,
                                                        fontWeight: AppFontWeights.extraBold,
                                                        overflow: TextOverflow.ellipsis,
                                                      ),
                                                      Spacing.height(6),
                                                      CommonText(
                                                        text: "${order.paymentMethod}",
                                                        color: AppColors.blueLightGray,
                                                        fontSize: AppDimensions.fontMedium,
                                                        fontWeight: AppFontWeights.medium,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    CommonText(
                                                      text: order.paymentStatus == AppTexts.succeeded ? "₹${order.amount}" : "-₹${order.amount}",
                                                      color: AppColors.buttonColor,
                                                      fontSize: AppDimensions.fontMedium,
                                                      fontWeight: AppFontWeights.bold,
                                                    ),
                                                    Spacing.height(6),
                                                    CommonText(
                                                      text: "${order.paymentStatus}",
                                                      color: order.paymentStatus == AppTexts.succeeded ? AppColors.successGreen : AppColors.errorOrangeRed,
                                                      fontSize: AppDimensions.fontSmall,
                                                      fontWeight: AppFontWeights.bold,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          )),
                                    ],
                                  );
                                },
                              ),
                            ),
                            if (customerTransactionController.totalPages.value > 1 && customerTransactionController.getFilteredTransactionCount() > 0) ...[
                              Spacing.height(20),
                              Container(
                                padding: EdgeInsets.all(16.r),
                                decoration: BoxDecoration(
                                  color: AppColors.backGroundColor,
                                  borderRadius: BorderRadius.circular(12.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.05),
                                      blurRadius: 10,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    // Page info
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        CommonText(
                                          text: "Page ${customerTransactionController.currentPage.value} of ${customerTransactionController.totalPages.value}",
                                          color: AppColors.blueLightGray,
                                          fontSize: AppDimensions.fontSmall,
                                          fontWeight: AppFontWeights.medium,
                                        ),
                                        CommonText(
                                          text: "${customerTransactionController.getFilteredTransactionCount()} transactions",
                                          color: AppColors.blueLightGray,
                                          fontSize: AppDimensions.fontSmall,
                                          fontWeight: AppFontWeights.medium,
                                        ),
                                      ],
                                    ),
                                    Spacing.height(12),

                                    // Pagination buttons
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        // Previous button
                                        InkWell(
                                          onTap: customerTransactionController.hasPrevPage.value ? () => customerTransactionController.getPaymentHistory(page: customerTransactionController.currentPage.value - 1) : null,
                                          child: Container(
                                            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                                            decoration: BoxDecoration(
                                              color: customerTransactionController.hasPrevPage.value ? AppColors.buttonColor : AppColors.lightXXGray,
                                              borderRadius: BorderRadius.circular(8.r),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  Icons.arrow_back_ios,
                                                  size: 16.sp,
                                                  color: customerTransactionController.hasPrevPage.value ? AppColors.backGroundColor : AppColors.blueLightGray,
                                                ),
                                                Spacing.width(4),
                                                CommonText(
                                                  text: "Previous",
                                                  color: customerTransactionController.hasPrevPage.value ? AppColors.backGroundColor : AppColors.blueLightGray,
                                                  fontSize: AppDimensions.fontSmall,
                                                  fontWeight: AppFontWeights.medium,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),

                                        Spacing.width(16),

                                        // Next button
                                        InkWell(
                                          onTap: customerTransactionController.hasNextPage.value ? () => customerTransactionController.getPaymentHistory(page: customerTransactionController.currentPage.value + 1) : null,
                                          child: Container(
                                            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                                            decoration: BoxDecoration(
                                              color: customerTransactionController.hasNextPage.value ? AppColors.buttonColor : AppColors.lightXXGray,
                                              borderRadius: BorderRadius.circular(8.r),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                CommonText(
                                                  text: "Next",
                                                  color: customerTransactionController.hasNextPage.value ? AppColors.backGroundColor : AppColors.blueLightGray,
                                                  fontSize: AppDimensions.fontSmall,
                                                  fontWeight: AppFontWeights.medium,
                                                ),
                                                Spacing.width(4),
                                                Icon(
                                                  Icons.arrow_forward_ios,
                                                  size: 16.sp,
                                                  color: customerTransactionController.hasNextPage.value ? AppColors.backGroundColor : AppColors.blueLightGray,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
