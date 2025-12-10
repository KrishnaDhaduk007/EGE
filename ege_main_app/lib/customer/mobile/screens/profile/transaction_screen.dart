import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

/// add new N
class TransactionScreen extends StatefulWidget {
  const TransactionScreen({super.key});

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  final ProfileController controller = Get.put(ProfileController());

  // Tabs for filter
  final List<String> values = ['All Transactions', 'Paid', 'Unpaid'];
  int selectedIndex = 0; // 0: All, 1: Paid, 2: Unpaid

  bool _isPaid(Map<String, dynamic> order) {
    // Prefer explicit paymentStatus if present
    final ps = (order['paymentStatus'] ?? '').toString().toLowerCase();
    if (ps.isNotEmpty) {
      return ps == 'succeeded' || ps == 'success' || ps == 'paid';
    }
    // Fallback to generic status mapping
    final status = (order['status'] ?? '').toString().toLowerCase();
    return status == 'completed' || status == 'success' || status == 'paid';
  }

  bool _showInCurrentFilter(Map<String, dynamic> order) {
    if (selectedIndex == 0) return true; // All Transactions
    final isPaid = _isPaid(order);
    if (selectedIndex == 1) return isPaid; // Paid
    // Unpaid: consider pending/failed/canceled/refunded/not completed
    if (selectedIndex == 2) {
      if (order.containsKey('paymentStatus')) {
        final ps = (order['paymentStatus'] ?? '').toString().toLowerCase();
        return ps == 'pending' || ps == 'failed' || ps == 'canceled' || ps == 'cancelled';
      }
      final st = (order['status'] ?? '').toString().toLowerCase();
      return st == 'pending' || st == 'failed' || st == 'canceled' || st == 'cancelled' || st == 'refunded' || st.isEmpty || !_isPaid(order);
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.buttonColor,
      appBar: CommonAppBar(
        forceMaterialTransparency: true,
        iconColor: AppColors.backGroundColor,
        textColor: AppColors.backGroundColor,
        title: "Transaction",
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: const Icon(
            Icons.arrow_back,
            color: AppColors.backGroundColor,
          ),
        ),
        actions: [
          IconButton(
            icon: getSvgImage(
              "question-circle-outlined.svg",
              color: AppColors.backGroundColor,
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: getSvgImage(
              "setting.svg",
              color: AppColors.backGroundColor,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Column(
            children: [
              Spacing.height(40),
              CommonText(
                text: 'Total Spend',
                color: AppColors.blueLightGray,
                fontSize: AppDimensions.fontSmall,
                fontWeight: FontWeight.w500,
              ),
              Spacing.height(8),
              CommonText(
                text: '\$1,245.00',
                color: AppColors.backGroundColor,
                fontSize: AppDimensions.fontLarge + 20,
                fontWeight: FontWeight.w700,
              ),
              Spacing.height(32),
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
                    CommonText(
                      text: 'Transactions',
                      color: AppColors.buttonColor,
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: FontWeight.w700,
                    ),
                    Spacing.height(16),
                    // Filter tabs: All Transactions | Paid | Unpaid
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(values.length, (index) {
                        final isSelected = index == selectedIndex;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                              });
                            },
                            child: Container(
                              margin: EdgeInsets.symmetric(horizontal: 6.w),
                              padding: EdgeInsets.symmetric(vertical: 10.h),
                              decoration: BoxDecoration(
                                color: isSelected ? AppColors.buttonColor : AppColors.lightXXGray,
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Center(
                                child: CommonText(
                                  text: values[index],
                                  color: isSelected ? AppColors.backGroundColor : AppColors.buttonColor,
                                  fontSize: AppDimensions.fontSmall,
                                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                    Spacing.height(16),
                    Expanded(
                      child: ListView.builder(
                        itemCount: controller.transactions.length,
                        itemBuilder: (context, index) {
                          final section = controller.transactions[index];
                          // Filter orders in this section per selected tab
                          final List<dynamic> filteredOrders = (section['orders'] as List<dynamic>)
                              .whereType<Map<String, dynamic>>()
                              .where(_showInCurrentFilter)
                              .toList();

                          if (filteredOrders.isEmpty) {
                            return const SizedBox.shrink();
                          }

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommonText(
                                text: section['date'],
                                color: AppColors.blueLightGray,
                                fontSize: AppDimensions.fontSmall,
                                fontWeight: FontWeight.w700,
                              ),
                              Spacing.height(25),
                              ListView.separated(
                                itemCount: filteredOrders.length,
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                separatorBuilder: (_, __) => SizedBox.shrink(),
                                itemBuilder: (context, idx) {
                                  final order = filteredOrders[idx];
                                  return Padding(
                                    padding: AppDimensions.paddingBottomLarge,
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(16.r),
                                          decoration: BoxDecoration(color: AppColors.lightXXGray, shape: BoxShape.circle),
                                          child: getSvgImage(_isPaid(order) ? "arrow-bar-up.svg" : "arrow-bar-down.svg"),
                                        ),
                                        Spacing.width(16),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              CommonText(
                                                text: "Order ${order['id']}",
                                                color: AppColors.buttonColor,
                                                fontSize: AppDimensions.fontMedium,
                                                fontWeight: FontWeight.w700,
                                              ),
                                              Spacing.height(6),
                                              CommonText(
                                                text: order['method'],
                                                color: AppColors.blueLightGray,
                                                fontSize: AppDimensions.fontSmall,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ],
                                          ),
                                        ),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            CommonText(
                                              text: order['amount'],
                                              color: AppColors.buttonColor,
                                              fontSize: AppDimensions.fontMedium,
                                              fontWeight: FontWeight.w700,
                                            ),
                                            Spacing.height(6),
                                            CommonText(
                                              text: (order['paymentStatus'] ?? order['status'] ?? '').toString(),
                                              color: _isPaid(order) ? AppColors.successGreen : AppColors.errorOrangeRed,
                                              fontSize: AppDimensions.fontSmall,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ],
                          );
                        },
                      ),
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
