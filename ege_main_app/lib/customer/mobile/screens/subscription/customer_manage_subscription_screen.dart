import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:ege_main_app/utils/images.dart';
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
  final SubscriptionController subscriptionController = Get.find<SubscriptionController>();

  final Rx<DateTime?> editedStartDate = Rx<DateTime?>(null);
  final Rx<DateTime?> editedEndDate = Rx<DateTime?>(null);

  @override
  void initState() {
    print("subscriptionId====${widget.subscriptionId}");
    subscriptionController.getSingleSubscriptionById(
      subscriptionId: widget.subscriptionId,
    );
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        showGradient: true,
        title: AppTexts.manageSubscription,
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingMedium.h,
        ),
        child: Column(
          children: [
            Spacing.height(14),
            Obx(() => manageSubscriptionList()),
          ],
        ),
      ),
    );
  }

  Widget manageSubscriptionList() {
    final subscription = subscriptionController.singleSubscriptionData.value?.subscription;

    if (subscriptionController.isSingleSubscriptionLoading.value) {
      return Padding(padding: EdgeInsets.all(50.h), child: Center(child: CommonLoader()));
    }
    if (subscription == null) {
      return Padding(padding: EdgeInsets.all(50.h), child: Center(child: NoDataFound(message: AppTexts.noSubscriptionDataFound)));
    }

    return Padding(
      padding: AppDimensions.paddingBottomLarge,
      child: Obx(() {
        final displayStartDate = editedStartDate.value ?? subscription.startDate;
        final displayEndDate = editedEndDate.value ?? subscription.endDate;
        final start = Constant().formatDateTime(displayStartDate!.toIso8601String()).split(',')[0];
        final end = Constant().formatDateTime(displayEndDate!.toIso8601String()).split(',')[0];
        final plan = subscription.subscriptionPlan;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 88.w,
              height: 94.h,
              decoration: BoxDecoration(color: subscriptionController.getPlanColor(0), borderRadius: BorderRadius.circular(10.r)),
              alignment: Alignment.center,
              child: CommonText(
                text: plan?.name?.substring(0, 1).toUpperCase() ?? "S",
                fontSize: AppDimensions.fontXLarge36,
                fontWeight: AppFontWeights.bold,
                color: subscriptionController.getPlanTextColor(0),
              ),
            ),
            Spacing.width(12),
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
                          fontSize: AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.semiBold,
                          color: AppColors.buttonColor,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _openDateRangePicker(subscription),
                        child: getSvgImage(ImagePath.calendarEditSvg, color: AppColors.buttonColor, height: 22.h),
                      )
                    ],
                  ),
                  Spacing.height(2),
                  CommonText(
                    text: "${AppTexts.startDate} : $start\n${AppTexts.endDate} : $end",
                    fontSize: AppDimensions.fontSmall - 2.sp,
                    fontWeight: AppFontWeights.semiBold,
                    color: AppColors.iconGrayColor,
                  ),
                  Spacing.height(8),
                  Row(
                    children: [
                      CommonText(
                        text: "₹${plan?.totalPrice?.toInt() ?? 0}",
                        fontSize: AppDimensions.fontMedium,
                        color: AppColors.buttonColor,
                        fontWeight: AppFontWeights.black,
                      ),
                      const Spacer(),
                      manageSubscriptionButton(
                        label: AppTexts.pausePlan,
                        color: AppColors.buttonColor,
                        isLoading: subscriptionController.isPausingSubscription,
                        onTap: () {
                          subscriptionController.pauseSubscription(subscriptionId: widget.subscriptionId, reason: "");
                        },
                      ),
                      Spacing.width(6),
                      manageSubscriptionButton(
                        label: AppTexts.cancelPlan,
                        color: AppColors.notificationRed,
                        isLoading: subscriptionController.isCancellingSubscription,
                        onTap: () => subscriptionController.cancelSubscription(subscriptionId: widget.subscriptionId),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        );
      }),
    );
  }



  Future<void> _openDateRangePicker(dynamic subscription) async {
    if (subscription?.startDate == null || subscription?.endDate == null) return;

    final now = DateTime.now();
    final subscriptionStart = subscription.startDate as DateTime;
    final subscriptionEnd = subscription.endDate as DateTime;
    final currentStart = editedStartDate.value ?? subscriptionStart;
    final currentEnd = editedEndDate.value ?? subscriptionEnd;
    final firstDate = subscriptionStart.isBefore(now) ? subscriptionStart : DateTime(now.year, now.month, now.day);

    final picked = await showDateRangePicker(
      context: context,
      firstDate: firstDate,
      lastDate: DateTime(2100),
      initialDateRange: DateTimeRange(start: currentStart, end: currentEnd),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: Theme.of(context).colorScheme.copyWith(primary: AppColors.pinkMagenta, secondary: AppColors.pinkMagenta, onPrimary: AppColors.backGroundColor, onSecondary: AppColors.backGroundColor),
          textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: AppColors.buttonColor)),
          textTheme: Theme.of(context).textTheme.copyWith(bodyLarge: TextStyle(color: AppColors.buttonColor), bodyMedium: TextStyle(color: AppColors.buttonColor), labelLarge: TextStyle(color: AppColors.pinkMagenta), labelMedium: TextStyle(color: AppColors.pinkMagenta)),
          appBarTheme: AppBarTheme(color: AppColors.pinkMagenta),
        ),
        child: child!,
      ),
    );

    if (picked != null) {
      editedStartDate.value = picked.start;
      editedEndDate.value = picked.end;

      subscriptionController.updateSubscriptionDates(
        subscriptionId: widget.subscriptionId,
        startDate: picked.start.toIso8601String(),
        endDate: picked.end.toIso8601String(),
      );
    }
  }
}
Widget manageSubscriptionButton({required String label, required Color color, required RxBool isLoading, required VoidCallback onTap}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      width:  double.infinity,
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingSmall, vertical: 2.h),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8.r)),
      child: Center(
        child: Obx(
              () => isLoading.value ? CommonLoader(color: AppColors.backGroundColor,size: 12.sp,strokeWidth: 1.6.w) : CommonText(text: label, fontSize: AppDimensions.fontSmall - 2.sp, fontWeight: AppFontWeights.bold, color: AppColors.backGroundColor),
        ),
      ),
    ),
  );
}