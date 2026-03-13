import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/customer/models/subscription/subscription_plans_model.dart';
import 'package:get/get.dart';

import '../../../utils/app_texts.dart';
import '../../../utils/images.dart';
import '../../mobile/screens/subscription/customer_manage_subscription_screen.dart';
import '../../models/subscription/my_subscriptions_model.dart';
import '../../widgets/constant_widget.dart';

class SubscriptionPackSection extends StatelessWidget {
  final String? title;
  final SubscriptionController subscriptionController;
  final bool? showLastWidget;
  final bool? managePlan;
  final String? cardTitle;
  final String? buttonName;
  final String? searchQuery;
  final void Function(String title, String? id)? onTap;
  final VoidCallback? seeAllOnTap;

  const SubscriptionPackSection({
    super.key,
    required this.subscriptionController,
    this.title,
    this.showLastWidget,
    this.cardTitle,
    this.buttonName,
    this.searchQuery,
    this.onTap,
    this.seeAllOnTap,
    this.managePlan,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    List<SubscriptionPlanModel>? filteredPlans =
        subscriptionController.subscriptionPlansData.value?.subscriptionPlans;
    if (searchQuery != null &&
        searchQuery!.isNotEmpty &&
        filteredPlans != null) {
      filteredPlans = filteredPlans.where((plan) {
        return plan.name?.toLowerCase().contains(searchQuery!.toLowerCase()) ??
            false;
      }).toList();
    }

    final listHeight = managePlan == true ? 400.h : 300.h;
    final cardWidth = showLastWidget ?? false
        ? MediaQuery.of(context).size.width * 0.135
        : MediaQuery.of(context).size.width * 0.128;

    final rightWidth = MediaQuery.of(context).size.width * 0.10;

    final Rx<DateTime?> editedStartDate = Rx<DateTime?>(null);
    final Rx<DateTime?> editedEndDate = Rx<DateTime?>(null);

    // If no results and search is active, return empty SizedBox
    if ((filteredPlans == null || filteredPlans.isEmpty) &&
        searchQuery != null &&
        searchQuery!.isNotEmpty) {
      return SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (filteredPlans?.isNotEmpty ?? false)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(
                text: title ?? "  Subscription pack",
                fontSize: isMobile
                    ? AppDimensions.fontMedium
                    : AppDimensions.fontSmall,
                fontWeight: AppFontWeights.extraBold,
                color: AppColors.buttonColor,
              ),
            ],
          ),
        Spacing.height(isMobile ? 16.h : 32.h),
        // Obx(() {
        SizedBox(
          height: listHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (managePlan ?? false)
                Expanded(
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 6.w),
                    itemCount: subscriptionController
                        .singleSubscriptionDataList.length,
                    itemBuilder: (context, index) {
                      final plan = subscriptionController
                          .singleSubscriptionDataList[index];
                      final isSelected = subscriptionController.selectedPlans
                          .contains(plan.subscription?.id);
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 6.w),
                        child: SizedBox(
                          width: cardWidth,
                          height:  300.h,
                          child: _buildSubscriptionCard(
                            onTap: () {
                              onTap!(
                                  plan.subscription?.subscriptionPlan?.name ??
                                      "",
                                  plan.subscription?.id.toString());
                            },
                            subscriptionId:
                                plan.subscription?.id.toString() ?? "",
                            singleSubscriptionModel: subscriptionController
                                .singleSubscriptionDataList[index],
                            subscriptionPlanModel: SubscriptionPlanModel(),
                            mySubscriptionPlanModel:
                                plan.subscription?.subscriptionPlan,
                            managePlan: managePlan ?? false,
                            index: index,
                            plan: plan,
                            context: context,
                            isSelected: isSelected,
                            isMobile: false,
                            editedStartDate: editedStartDate,
                            editedEndDate: editedEndDate,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              if (!managePlan!)
                Expanded(
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 6.w),
                    itemCount: filteredPlans?.length ?? 0,
                    itemBuilder: (context, index) {
                      final plan = filteredPlans?[index];
                      final isSelected = subscriptionController.selectedPlans
                          .contains(plan?.id);
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 6.w),
                        child: SizedBox(
                          width: cardWidth,
                          child: _buildSubscriptionCard(
                            onTap: () {
                              onTap!(plan?.name ?? "", plan?.id.toString());
                            },
                            subscriptionId: plan?.id.toString() ?? "",
                            mySubscriptionPlanModel: MySubscriptionPlanModel(),
                            subscriptionPlanModel: plan,
                            index: index,
                            plan: plan,
                            isSelected: isSelected,
                            isMobile: false,
                            context: context,
                            managePlan: false,
                            editedStartDate: editedStartDate,
                            editedEndDate: editedEndDate,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              if (showLastWidget ?? false) SizedBox(width: 4.w),
              if (showLastWidget ?? false)
                Padding(
                  padding: EdgeInsets.only(left: 8.w, right: 8.w, bottom: 20),
                  child: SizedBox(
                    width: rightWidth,
                    height: listHeight,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16.r),
                      // child: LastShopCardView(title: cardTitle,buttonName: buttonName,),
                    ),
                  ),
                ),
            ],
          ),
        )

        // }),
      ],
    );
  }

  Widget _buildSubscriptionCard({
    required dynamic plan,
    required bool isSelected,
    required bool isMobile,
    required final bool managePlan,
    required int index,
    SubscriptionPlanModel? subscriptionPlanModel,
    MySubscriptionPlanModel? mySubscriptionPlanModel,
    SingleSubscriptionModel? singleSubscriptionModel,
    void Function()? onTap,
    Rx<DateTime?>? editedStartDate,
    Rx<DateTime?>? editedEndDate,
    required String subscriptionId,
    required BuildContext context,
  }) {
    double letterFontSize = isMobile ? 50.sp : 80.sp;
    isMobile ? AppDimensions.fontSmall : AppDimensions.fontSmall;
    final displayStartDate = editedStartDate?.value ??
        singleSubscriptionModel?.subscription?.startDate;
    final displayEndDate =
        editedEndDate?.value ?? singleSubscriptionModel?.subscription?.endDate;

    final start = displayStartDate != null
        ? Constant()
            .formatDateTime(displayStartDate.toIso8601String())
            .split(',')[0]
        : "N/A";
    final end = displayEndDate != null
        ? Constant()
            .formatDateTime(displayEndDate.toIso8601String())
            .split(',')[0]
        : "N/A";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingSmall,
              vertical: 6.h,
            ),
            decoration: BoxDecoration(
              color: subscriptionController.getPlanColor(index),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Center(
              child: CommonText(
                text: managePlan
                    ? mySubscriptionPlanModel?.name!
                            .trim()
                            .substring(0, 1)
                            .toUpperCase() ??
                        ""
                    : subscriptionPlanModel?.name!
                            .trim()
                            .substring(0, 1)
                            .toUpperCase() ??
                        "",
                fontSize: letterFontSize,
                fontWeight: AppFontWeights.bold,
                color: subscriptionController.getPlanTextColor(index),
                // color: AppColors.blueLightGray,
              ),
            ),
          ),
        ),
        Spacing.height(isMobile ? 1.h : 12.h),
        CommonText(
          text: managePlan
              ? mySubscriptionPlanModel?.name ?? ""
              : subscriptionPlanModel?.name ?? "",
          fontSize: 11,
          fontWeight: AppFontWeights.bold,
          color: AppColors.buttonColor,
        ),
        Spacing.height(4.h),
        Row(
          children: [
            CommonText(
              text:
                  "₹${managePlan ? mySubscriptionPlanModel?.totalPrice ?? "" : subscriptionPlanModel?.totalPrice}",
              fontSize: 11,
              fontWeight: AppFontWeights.black,
              color: AppColors.buttonColor,
            ),
            if (managePlan) Spacing.width(6),
            if (managePlan)
              GestureDetector(
                onTap: () async {
                  await openDateRangePicker(
                    singleSubscriptionModel,
                    context,
                    editedStartDate,
                    editedEndDate,
                    singleSubscriptionModel?.subscription?.id);
                },
                //
                child: getSvgImage(ImagePath.calendarEditSvg,
                    color: AppColors.buttonColor, height: 22.h),
              )
          ],
        ),
        if (managePlan) Spacing.height(4.h),
        if (managePlan)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CommonText(
                  text:
                      "${AppTexts.startDate} : $start\n${AppTexts.endDate} : $end",
                  fontSize: AppDimensions.fontSmall - 5.sp,
                  fontWeight: AppFontWeights.semiBold,
                  color: AppColors.iconGrayColor,
                ),
              ),
            ],
          ),
        if (managePlan)
          Row(
            children: [
              Expanded(
                child: manageSubscriptionButton(
                  label: AppTexts.pausePlan,
                  color: AppColors.buttonColor,
                  isLoading: subscriptionController.isPausingSubscription,
                  onTap: () {
                    subscriptionController.pauseSubscription(
                        subscriptionId: subscriptionId.toString(), reason: "");
                  },
                ),
              ),
              Spacing.width(6),
              Expanded(
                child: manageSubscriptionButton(
                  label: AppTexts.cancelPlan,
                  color: AppColors.notificationRed,
                  isLoading: subscriptionController.isCancellingSubscription,
                  onTap: () => subscriptionController.cancelSubscription(
                      subscriptionId: subscriptionId.toString()),
                ),
              ),
            ],
          )
      ],
    );
  }

  openDateRangePicker(dynamic subscription, BuildContext context,
      editedStartDate, editedEndDate, subscriptionId) async {
    if (subscription?.subscription?.startDate == null ||
        subscription?.subscription?.endDate == null) return;

    final now = DateTime.now();
    final subscriptionStart = subscription?.subscription?.startDate as DateTime;
    final subscriptionEnd = subscription?.subscription?.endDate as DateTime;
    final currentStart = editedStartDate.value ?? subscriptionStart;
    final currentEnd = editedEndDate.value ?? subscriptionEnd;
    final firstDate = subscriptionStart.isBefore(now)
        ? subscriptionStart
        : DateTime(now.year, now.month, now.day);

    final picked = await showDateRangePicker(
      context: context,
      firstDate: firstDate,
      lastDate: DateTime(2100),
      initialDateRange: DateTimeRange(start: currentStart, end: currentEnd),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: Theme.of(context).colorScheme.copyWith(
              primary: AppColors.pinkMagenta,
              secondary: AppColors.pinkMagenta,
              onPrimary: AppColors.backGroundColor,
              onSecondary: AppColors.backGroundColor),
          textButtonTheme: TextButtonThemeData(
              style:
                  TextButton.styleFrom(foregroundColor: AppColors.buttonColor)),
          textTheme: Theme.of(context).textTheme.copyWith(
              bodyLarge: TextStyle(color: AppColors.buttonColor),
              bodyMedium: TextStyle(color: AppColors.buttonColor),
              labelLarge: TextStyle(color: AppColors.pinkMagenta),
              labelMedium: TextStyle(color: AppColors.pinkMagenta)),
          appBarTheme: AppBarTheme(color: AppColors.pinkMagenta),
        ),
        child: child!,
      ),
    );

    if (picked != null) {
      editedStartDate.value = picked.start;
      editedEndDate.value = picked.end;

      subscriptionController.updateSubscriptionDates(
        subscriptionId: subscriptionId,
        startDate: picked.start.toIso8601String(),
        endDate: picked.end.toIso8601String(),
      );
    }
  }

  Color _getPlanColor(int index) {
    final colors = [
      Color(0xFFFFE1E6),
      Color(0xFFE1F3FF),
      Color(0xFFFFE8D1),
      Color(0xFFFFE1FF),
      Color(0xFFFFF3E8),
      Color(0xFFDDFFE7),
    ];
    return colors[index % colors.length];
  }

  Color _getPlanTextColor(int index) {
    final textColors = [
      Color(0xFFFF6B9D),
      Color(0xFF4AC8FF),
      Color(0xFFFF8C42),
      Color(0xFFFF6BFF),
      Color(0xFFE6B17C),
      Color(0xFF7EEB9F),
    ];
    return textColors[index % textColors.length];
  }

  String _getPlanLetter(int index) {
    final letters = ['A', 'B', 'C', 'E', 'P', 'Cl'];
    return letters[index % letters.length];
  }
}
