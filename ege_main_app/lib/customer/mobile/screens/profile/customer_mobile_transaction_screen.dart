import 'package:ege_main_app/customer/controller/transaction/customer_transaction_contoller.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/customer_mobile_settings_screen.dart';
import 'package:ege_main_app/customer/widgets/common_pagination_widget.dart';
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
              Get.to(GetHelpScreen());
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
                    text: "₹${customerTransactionController.totalSuccessAmount.value.toStringAsFixed(2)}",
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
                padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium - 2.sp),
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
                          return CommonLoader(color: AppColors.pinkMagenta);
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
                                      ...transactionsForDate.map(
                                        (order) => Padding(
                                          padding: EdgeInsets.only(bottom: 16.h),
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                padding: EdgeInsets.all(13.r),
                                                decoration: BoxDecoration(color: AppColors.blueLightGray.withOpacity(0.14), shape: BoxShape.circle),
                                                child: getSvgImage(order.paymentStatus != AppTexts.succeeded ? ImagePath.arrowBarDown : ImagePath.arrowBarUp, width: 20.w, height: 20.h),
                                              ),
                                              Spacing.width(10),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    CommonText(
                                                      text: "${AppTexts.order} #${order.orderId?.sId ?? '-'}",
                                                      color: AppColors.buttonColor,
                                                      fontSize: AppDimensions.fontSmall,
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
                                                    text: order.paymentStatus == AppTexts.succeeded ? "+₹${order.amount}" : "-₹${order.amount}",
                                                    color: AppColors.buttonColor,
                                                    fontSize: AppDimensions.fontMedium,
                                                    fontWeight: AppFontWeights.bold,
                                                  ),
                                                  Spacing.height(6),
                                                  CommonText(
                                                    text: customerTransactionController.getDisplayStatus(order.paymentStatus),
                                                    color: customerTransactionController.getStatusColor(order.paymentStatus),
                                                    fontSize: AppDimensions.fontSmall,
                                                    fontWeight: AppFontWeights.bold,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                            if (customerTransactionController.totalPages.value > 1 && customerTransactionController.getFilteredTransactionCount() > 0)
                              CommonPaginationWidget(
                                currentPage: customerTransactionController.currentPage.value,
                                totalPages: customerTransactionController.totalPages.value,
                                totalCount: customerTransactionController.getFilteredTransactionCount(),
                                hasPrevPage: customerTransactionController.hasPrevPage.value,
                                hasNextPage: customerTransactionController.hasNextPage.value,
                                itemCountLabel: AppTexts.transactionsSmall,
                                onPreviousPage: customerTransactionController.hasPrevPage.value 
                                    ? () => customerTransactionController.getPaymentHistory(page: customerTransactionController.currentPage.value - 1)
                                    : null,
                                onNextPage: customerTransactionController.hasNextPage.value
                                    ? () => customerTransactionController.getPaymentHistory(page: customerTransactionController.currentPage.value + 1)
                                    : null,
                              ),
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
