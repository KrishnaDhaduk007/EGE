import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/controller/transaction/customer_transaction_contoller.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_common_header_widget.dart';
import 'package:ege_main_app/customer/web_updated/screens/screens/carbon_impact/c_web_carbon_impact_screen.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CWebTransactionScreen extends StatelessWidget {
  CWebTransactionScreen({super.key});

  final List<Map<String, dynamic>> transactions = [
    {"order": "Order #220615V6EDR4FS", "date": "Today, Jul 20, 2025", "type": "Credit Card", "price": "+₹79.97", "status": "Completed"},
    {"order": "Order #220615V6EDR4FS", "date": "Today, Jul 20, 2025", "type": "Debit Card", "price": "-₹164.00", "status": "Canceled"},
    {"order": "Order #220615V6EDR4FS", "date": "Today, Jul 20, 2025", "type": "UPI", "price": "-₹164.00", "status": "Completed"},
    {"order": "Order #220615V6EDR4FS", "date": "Today, Jul 20, 2025", "type": "Debit Card", "price": "-₹164.00", "status": "Canceled"},
  ];

  Color _statusColor(String status) {
    switch (status) {
      case "Completed":
        return Colors.green.shade100;
      case "Canceled":
        return Colors.red.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  Color _statusTextColor(String status) {
    switch (status) {
      case "Completed":
        return Colors.green;
      case "Canceled":
        return Colors.red;
      default:
        return Colors.black;
    }
  }

  final ProductSearchController searchController = Get.put(ProductSearchController());
  final CustomerTransactionController transactionController = Get.find<CustomerTransactionController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 768;
          final isTablet = constraints.maxWidth >= 768 && constraints.maxWidth < 1200;
          final isDesktop = constraints.maxWidth >= 1200;

          return SingleChildScrollView(
            child: Column(
              children: [
                CommonHeaderWidget(
                  isTopBanner: true,
                  onPressed: () {
                    Get.to(CWebCarbonImpactScreen());
                  },
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 16.w : Get.width * 0.09,
                    vertical: isMobile ? 16.h : 0,
                  ),
                  child: Column(
                    children: [
                      _buildHeaderSection(isMobile, isTablet),
                      Spacing.height(isMobile ? 40 : 50),
                      _buildTransactionsTable(isMobile, isTablet, isDesktop),
                      const SizedBox(height: 20),
                      _buildPaginationSection(isMobile),
                      Spacing.height(isMobile ? 50 : 100),
                      CommonWebFooter(padding: EdgeInsets.zero),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeaderSection(bool isMobile, bool isTablet) {
    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonText(
            text: 'Transactions',
            fontSize: AppDimensions.fontMedium + 2,
            fontWeight: AppFontWeights.originalBold,
          ),
          Spacing.height(16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF0A0F2C),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonText(
                  text: 'Total Spend',
                  fontSize: AppDimensions.fontSmall,
                  color: AppColors.blueLightGray,
                  fontWeight: AppFontWeights.normal,
                ),
                CommonText(
                  text: '₹${transactionController.totalSuccessAmount.value.toStringAsFixed(2)}',
                  fontSize: AppDimensions.fontMedium,
                  color: AppColors.backGroundColor,
                  fontWeight: AppFontWeights.originalBold,
                ),
              ],
            ),
          ),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CommonText(
          text: 'Transactions',
          fontSize: isTablet ? AppDimensions.fontMedium : AppDimensions.fontXMedium,
          fontWeight: AppFontWeights.originalBold,
        ),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF0A0F2C),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CommonText(
                text: 'Total Spend ',
                fontSize: AppDimensions.fontNenoSmall - 4,
                color: AppColors.blueLightGray,
                fontWeight: AppFontWeights.normal,
              ),
              Spacing.width(4),
              CommonText(
                text: '₹${transactionController.totalSuccessAmount.value.toStringAsFixed(2)}',
                fontSize: isTablet ? AppDimensions.fontMedium : AppDimensions.fontXMedium,
                color: AppColors.backGroundColor,
                fontWeight: AppFontWeights.originalBold,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionsTable(bool isMobile, bool isTablet, bool isDesktop) {
    if (isMobile) {
      return Column(
        children: transactions.map((txn) => _buildMobileTransactionCard(txn)).toList(),
      );
    }

    return Column(
      children: [
        // Table headers
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              Expanded(
                flex: isTablet ? 2 : 2,
                child: _buildTableHeader('Product Info', isTablet),
              ),
              if (isTablet || isDesktop) ...[
                Expanded(
                  flex: isTablet ? 2 : 2,
                  child: _buildTableHeader('Transaction Date', isTablet),
                ),
                Expanded(
                  flex: isTablet ? 2 : 2,
                  child: _buildTableHeader('Transaction Type', isTablet),
                ),
                Expanded(
                  flex: isTablet ? 2 : 2,
                  child: _buildTableHeader('Transaction Price', isTablet),
                ),
                Expanded(
                  flex: isTablet ? 1 : 1,
                  child: _buildTableHeader('Status', isTablet),
                ),
              ],
            ],
          ),
        ),
        const Divider(),
        ...transactions.map((txn) {
          return Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              children: [
                Expanded(
                  flex: isTablet ? 2 : 2,
                  child: Row(
                    children: [
                      getSvgImage("arrow-bar-up.svg", height: 22.h, width: 22.w),
                      Spacing.width(10),
                      Expanded(
                        child: CommonText(
                          text: txn["order"],
                          fontSize: isTablet ? AppDimensions.fontSmall : AppDimensions.fontNenoSmall,
                          color: AppColors.blackColor,
                          fontWeight: AppFontWeights.originalBold,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isTablet || isDesktop) ...[
                  Expanded(
                    flex: isTablet ? 2 : 2,
                    child: CommonText(
                      text: txn["date"],
                      fontSize: isTablet ? AppDimensions.fontSmall : AppDimensions.fontNenoSmall,
                      color: AppColors.blackColor,
                      fontWeight: AppFontWeights.originalBold,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Expanded(
                    flex: isTablet ? 2 : 2,
                    child: CommonText(
                      text: txn["type"],
                      fontSize: isTablet ? AppDimensions.fontSmall : AppDimensions.fontNenoSmall,
                      color: AppColors.blackColor,
                      fontWeight: AppFontWeights.originalBold,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Expanded(
                    flex: isTablet ? 2 : 2,
                    child: CommonText(
                      text: txn["price"],
                      fontSize: isTablet ? AppDimensions.fontSmall : AppDimensions.fontNenoSmall,
                      color: AppColors.blackColor,
                      fontWeight: AppFontWeights.originalBold,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Expanded(
                    flex: isTablet ? 1 : 1,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: _statusColor(txn["status"]),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: CommonText(
                        text: txn["status"],
                        fontSize: isTablet ? AppDimensions.fontSmall - 2 : AppDimensions.fontNenoSmall,
                        color: _statusTextColor(txn["status"]),
                        fontWeight: AppFontWeights.originalBold,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildTableHeader(String text, bool isTablet) {
    return Row(
      children: [
        CommonText(
          text: text,
          fontSize: isTablet ? AppDimensions.fontSmall : AppDimensions.fontNenoSmall,
          color: AppColors.slateGray,
          fontWeight: AppFontWeights.originalBold,
        ),
        Spacing.width(4),
        getSvgImage("arrows_sort.svg", height: 20.h, width: 20.w),
      ],
    );
  }

  Widget _buildMobileTransactionCard(Map<String, dynamic> txn) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              getSvgImage("arrow-bar-up.svg", height: 20.h, width: 20.w),
              Spacing.width(8),
              Expanded(
                child: CommonText(
                  text: txn["order"],
                  fontSize: AppDimensions.fontSmall,
                  color: AppColors.blackColor,
                  fontWeight: AppFontWeights.originalBold,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          Spacing.height(12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: 'Date',
                    fontSize: AppDimensions.fontSmall - 2,
                    color: AppColors.slateGray,
                    fontWeight: AppFontWeights.normal,
                  ),
                  Spacing.height(4),
                  CommonText(
                    text: txn["date"],
                    fontSize: AppDimensions.fontSmall,
                    color: AppColors.blackColor,
                    fontWeight: AppFontWeights.originalBold,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: 'Type',
                    fontSize: AppDimensions.fontSmall - 2,
                    color: AppColors.slateGray,
                    fontWeight: AppFontWeights.normal,
                  ),
                  Spacing.height(4),
                  CommonText(
                    text: txn["type"],
                    fontSize: AppDimensions.fontSmall,
                    color: AppColors.blackColor,
                    fontWeight: AppFontWeights.originalBold,
                  ),
                ],
              ),
            ],
          ),
          Spacing.height(12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(
                text: txn["price"],
                fontSize: AppDimensions.fontMedium,
                color: AppColors.blackColor,
                fontWeight: AppFontWeights.originalBold,
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _statusColor(txn["status"]),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: CommonText(
                  text: txn["status"],
                  fontSize: AppDimensions.fontSmall - 2,
                  color: _statusTextColor(txn["status"]),
                  fontWeight: AppFontWeights.originalBold,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaginationSection(bool isMobile) {
    if (isMobile) {
      return Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<int>(
                value: 5,
                isExpanded: true,
                items: [5, 10, 20]
                    .map((e) => DropdownMenuItem<int>(
                        value: e,
                        child: CommonText(
                          text: "Show result: $e",
                          fontSize: AppDimensions.fontSmall,
                          color: AppColors.slateGray,
                          fontWeight: AppFontWeights.extraBold,
                        )))
                    .toList(),
                dropdownColor: AppColors.backGroundColor,
                onChanged: (_) {},
                icon: Icon(Icons.keyboard_arrow_down_rounded),
              ),
            ),
          ),
          Spacing.height(16),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(icon: Icon(Icons.chevron_left, color: AppColors.blackColor.withOpacity(0.2)), onPressed: () {}),
              for (var i = 1; i <= 3; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: i == 2 ? Colors.green.withOpacity(0.2) : Colors.grey.shade200,
                    child: CommonText(
                      text: "$i",
                      fontSize: AppDimensions.fontSmall,
                      color: i == 2 ? AppColors.greenColor : AppColors.blackColor.withOpacity(0.2),
                      fontWeight: AppFontWeights.originalBold,
                    ),
                  ),
                ),
              IconButton(icon: Icon(Icons.chevron_right, color: AppColors.blackColor.withOpacity(0.2)), onPressed: () {}),
            ],
          ),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: 5,
            items: [5, 10, 20]
                .map((e) => DropdownMenuItem<int>(
                    value: e,
                    child: CommonText(
                      text: "Show result:        $e",
                      fontSize: AppDimensions.fontNenoSmall,
                      color: AppColors.slateGray,
                      fontWeight: AppFontWeights.originalBold,
                    )))
                .toList(),
            dropdownColor: AppColors.backGroundColor,
            onChanged: (_) {},
            icon: Icon(Icons.keyboard_arrow_down_rounded),
          ),
        ),
        Row(
          children: [
            IconButton(icon: Icon(Icons.chevron_left, color: AppColors.blackColor.withOpacity(0.2)), onPressed: () {}),
            for (var i = 1; i <= 5; i++)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 5),
                child: Container(
                  decoration: BoxDecoration(color: i == 2 ? Colors.green.withOpacity(0.2) : Colors.transparent, borderRadius: BorderRadius.circular(8)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 10),
                    child: CommonText(
                      text: "$i",
                      fontSize: AppDimensions.fontNenoSmall,
                      color: i == 2 ? AppColors.greenColor : AppColors.blackColor.withOpacity(0.2),
                      fontWeight: AppFontWeights.originalBold,
                    ),
                  ),
                ),
              ),
            IconButton(icon: Icon(Icons.chevron_right, color: AppColors.blackColor.withOpacity(0.2)), onPressed: () {}),
          ],
        )
      ],
    );
  }
}
