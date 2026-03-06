import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerMobileManageSubscriptionScreen extends StatefulWidget {
  final String subscriptionId;
  const CustomerMobileManageSubscriptionScreen({super.key, required this.subscriptionId});

  @override
  State<CustomerMobileManageSubscriptionScreen> createState() => _CustomerMobileManageSubscriptionScreenState();
}

class _CustomerMobileManageSubscriptionScreenState extends State<CustomerMobileManageSubscriptionScreen> {
  final SubscriptionController subscriptionController = Get.put(SubscriptionController());

  @override
  void initState() {
    subscriptionController.getSingleSubscriptionById(subscriptionId: widget.subscriptionId);
    super.initState();
  }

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
        title: AppTexts.manageSubscription,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Spacing.height(14),
            Obx(() {
              if (subscriptionController.isSingleSubscriptionLoading.value) {
                return Center(child: Padding(padding: EdgeInsets.all(50.h), child: CommonLoader()));
              }

              final subscription = subscriptionController.singleSubscriptionData.value?.subscription;

              if (subscription == null) {
                return Center(
                  child: Padding(padding: EdgeInsets.all(50.h), child: NoDataFound(message: AppTexts.noSubscriptionDataFound)),
                );
              }

              final plan = subscription.subscriptionPlan;

              return Padding(
                padding: AppDimensions.paddingBottomLarge,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 82.w,
                      height: 88.h,
                      decoration: BoxDecoration(color: AppColors.buttonColor, borderRadius: BorderRadius.circular(12.r)),
                      child: Center(
                        child: CommonText(
                          text: plan?.name?.substring(0, 1).toUpperCase() ?? "S",
                          fontSize: AppDimensions.fontXLarge36,
                          fontWeight: AppFontWeights.bold,
                          color: AppColors.backGroundColor,
                        ),
                      ),
                    ),
                    Spacing.width(16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: CommonText(
                                  text: plan?.name ?? "-",
                                  fontSize: AppDimensions.fontSmall,
                                  fontWeight: AppFontWeights.semiBold,
                                ),
                              ),
                              InkWell(
                                onTap: () {},
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingSmall, vertical: 4.h),
                                  decoration: BoxDecoration(
                                    color: subscription.isActiveAndNotPaused == true ? AppColors.buttonColor : AppColors.notificationRed,
                                    borderRadius: BorderRadius.circular(6.r),
                                  ),
                                  child: CommonText(
                                    text: subscription.isActiveAndNotPaused == true ? "Active" : "Inactive",
                                    fontSize: AppDimensions.fontSmall - 2,
                                    fontWeight: AppFontWeights.bold,
                                    color: AppColors.backGroundColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Spacing.height(10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CommonText(
                                text: "₹${plan?.totalPrice?.toInt() ?? 0}",
                                fontSize: AppDimensions.fontMedium,
                                color: AppColors.buttonColor,
                                fontWeight: AppFontWeights.bold,
                              ),
                            ],
                          ),
                          Spacing.height(8),
                          if (plan?.description != null && plan!.description!.isNotEmpty)
                            CommonText(
                              text: plan.description!,
                              fontSize: AppDimensions.fontSmall - 2,
                              color: AppColors.blueLightGray,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
