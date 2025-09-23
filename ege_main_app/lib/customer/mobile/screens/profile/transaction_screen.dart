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

/// add new N.
class TransactionScreen extends StatelessWidget {
  TransactionScreen({super.key});

  final ProfileController controller = Get.put(ProfileController());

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
                    Expanded(
                      child: ListView.builder(
                        itemCount: controller.transactions.length,
                        itemBuilder: (context, index) {
                          final section = controller.transactions[index];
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
                                itemCount: section['orders'].length,
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                separatorBuilder: (_, __) => SizedBox.shrink(),
                                itemBuilder: (context, idx) {
                                  final order = section['orders'][idx];
                                  return Padding(
                                    padding: AppDimensions.paddingBottomLarge,
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(16.r),
                                          decoration: BoxDecoration(color: AppColors.lightXXGray, shape: BoxShape.circle),
                                          child: getSvgImage(order['status'] == "Completed" ? "arrow-bar-up.svg" : "arrow-bar-down.svg"),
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
                                              text: order['status'],
                                              color: order['status'] == "Completed" ? AppColors.successGreen : AppColors.errorOrangeRed,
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
