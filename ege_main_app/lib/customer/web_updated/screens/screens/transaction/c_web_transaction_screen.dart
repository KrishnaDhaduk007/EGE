import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/subscription/subscription_screen.dart';
import 'package:ege_main_app/customer/web/screen/subscription/c_web_subscription_screen.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_common_header_widget.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/common_web_appbar.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_rating_bar.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';



class CWebTransactionScreen extends StatelessWidget {
  CWebTransactionScreen({super.key});

  final List<Map<String, dynamic>> transactions = [
    {
      "order": "Order #220615V6EDR4FS",
      "date": "Today, Jul 20, 2025",
      "type": "Credit Card",
      "price": "+\$79.97",
      "status": "Completed"
    },
    {
      "order": "Order #220615V6EDR4FS",
      "date": "Today, Jul 20, 2025",
      "type": "Debit Card",
      "price": "-\$164.00",
      "status": "Canceled"
    },
    {
      "order": "Order #220615V6EDR4FS",
      "date": "Today, Jul 20, 2025",
      "type": "UPI",
      "price": "-\$164.00",
      "status": "Completed"
    },
    {
      "order": "Order #220615V6EDR4FS",
      "date": "Today, Jul 20, 2025",
      "type": "Debit Card",
      "price": "-\$164.00",
      "status": "Canceled"
    },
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

  final ProductSearchController searchController =
      Get.put(ProductSearchController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              Padding(
                padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
                child: Column(
                  children: [
                    CommonWebAppbar(
                      controller: searchController.searchValueController,
                      focusNode: searchController.searchFocusNode,
                      onChanged: searchController.onTextChanged,
                      searchItems: searchController
                          .performSearch(searchController.searchText.value),
                      onSearchItemSelected: (item) {
                        searchController.onSearchSubmitted(item.title);
                      },
                      padding: EdgeInsets.zero,
                      bagTap: () {},
                      notificationTap: () {},
                    ),
                    // Header row
                    Spacing.height(50),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CommonText(
                          text: 'Transactions',
                          fontSize: AppDimensions.fontXMedium,
                          fontWeight: AppFontWeights.originalBold,
                        ),
        
                        // Right pill with Total Spend
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0A0F2C),
                            // dark navy background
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
                                text: '\$1,245.00',
                                fontSize: AppDimensions.fontXMedium,
                                color: AppColors.backGroundColor,
                                fontWeight: AppFontWeights.originalBold,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Spacing.height(100),
        
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Row(
                              children: [
                                CommonText(
                                  text: 'Product Info',
                                  fontSize: AppDimensions.fontNenoSmall,
                                  color: AppColors.slateGray,
                                  fontWeight: AppFontWeights.originalBold,
                                ),
                                Spacing.width(4),
                                getSvgImage("arrows_sort.svg", height: 20.h, width: 20.w),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Row(
                              children: [
                                CommonText(
                                  text: 'Transaction Date',
                                  fontSize: AppDimensions.fontNenoSmall,
                                  color: AppColors.slateGray,
                                  fontWeight: AppFontWeights.originalBold,
                                ),
                                Spacing.width(4),
                                getSvgImage("arrows_sort.svg", height: 20.h, width: 20.w),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Row(
                              children: [
                                CommonText(
                                  text: 'Transaction Type',
                                  fontSize: AppDimensions.fontNenoSmall,
                                  color: AppColors.slateGray,
                                  fontWeight: AppFontWeights.originalBold,
                                ),
                                Spacing.width(4),
                                getSvgImage("arrows_sort.svg", height: 20.h, width: 20.w),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Row(
                              children: [
                                CommonText(
                                  text: 'Transaction Price',
                                  fontSize: AppDimensions.fontNenoSmall,
                                  color: AppColors.slateGray,
                                  fontWeight: AppFontWeights.originalBold,
                                ),
                                Spacing.width(4),
                                getSvgImage("arrows_sort.svg", height: 20.h, width: 20.w),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Row(
                              children: [
                                CommonText(
                                  text: 'Status',
                                  fontSize: AppDimensions.fontNenoSmall,
                                  color: AppColors.slateGray,
                                  fontWeight: AppFontWeights.originalBold,
                                ),
                                Spacing.width(4),
                                getSvgImage("arrows_sort.svg", height: 20.h, width: 20.w),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(),
                    // Table rows
                    ...transactions.map((txn) {
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Row(
                          children: [
                            Expanded(flex: 2, child: Row(
                              children: [
                                getSvgImage("arrow-bar-up.svg", height: 22.h, width: 22.w),
                                Spacing.width(10),
                                CommonText(
                                  text: txn["order"],
                                  fontSize: AppDimensions.fontNenoSmall,
                                  color: AppColors.blackColor,
                                  fontWeight: AppFontWeights.originalBold,
                                ),
                              ],
                            )),
                            Expanded(flex: 2, child:  CommonText(
                              text: txn["date"],
                              fontSize: AppDimensions.fontNenoSmall,
                              color: AppColors.blackColor,
                              fontWeight: AppFontWeights.originalBold,
                            ),),
                            Expanded(flex: 2, child:  CommonText(
                              text: txn["type"],
                              fontSize: AppDimensions.fontNenoSmall,
                              color: AppColors.blackColor,
                              fontWeight: AppFontWeights.originalBold,
                            ),),
                            Expanded(
                                flex: 2,
                                child:  CommonText(
                                  text: txn["price"],
                                  fontSize: AppDimensions.fontNenoSmall,
                                  color: AppColors.blackColor,
                                  fontWeight: AppFontWeights.originalBold,
                                ),),
                            Expanded(
                              flex: 1,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: _statusColor(txn["status"]),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child:  CommonText(
                                  text: txn["status"],
                                  fontSize: AppDimensions.fontNenoSmall,
                                  color: _statusTextColor(txn["status"]),
                                  fontWeight: AppFontWeights.originalBold,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    const SizedBox(height: 20),
                    // Pagination row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        DropdownButtonHideUnderline(
                          child: DropdownButton<int>(
                            value: 5,
                            items: [5, 10, 20]
                                .map((e) => DropdownMenuItem<int>(
                                    value: e, child:  CommonText(
                              text: "Show result:        $e",
                              fontSize: AppDimensions.fontNenoSmall,
                              color: AppColors.slateGray,
                              fontWeight: AppFontWeights.originalBold,
                            )))
                                .toList(),dropdownColor: AppColors.backGroundColor,
                            onChanged: (_) {},icon: Icon(Icons.keyboard_arrow_down_rounded),
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                                icon:  Icon(Icons.chevron_left,color: AppColors.blackColor.withOpacity(0.2)),
                                onPressed: () {}),
                            for (var i = 1; i <= 5; i++)
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                child: CircleAvatar(
                                  backgroundColor: i == 2
                                      ? Colors.green.withOpacity(0.2)
                                      : Colors.grey.shade200,
                                  child:  CommonText(
                                    text: "$i",
                                    fontSize: AppDimensions.fontNenoSmall,
                                    color: i==2 ? AppColors.greenColor :AppColors.blackColor.withOpacity(0.2),
                                    fontWeight: AppFontWeights.originalBold,
                                  ),
                                ),
                              ),
                            IconButton(
                                icon:  Icon(Icons.chevron_right,color: AppColors.blackColor.withOpacity(0.2),),
                                onPressed: () {}),
                          ],
                        )
                      ],
                    ),
                    Spacing.height(100),
                    CommonWebFooter(padding: EdgeInsets.zero),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
