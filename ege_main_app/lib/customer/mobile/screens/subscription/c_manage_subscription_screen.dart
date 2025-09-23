/// Added 22/09
import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/subscription/subscription_list_screen.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CManageSubscriptionScreen extends StatefulWidget {
  const CManageSubscriptionScreen({super.key});

  @override
  State<CManageSubscriptionScreen> createState() => _CManageSubscriptionScreenState();
}

class _CManageSubscriptionScreenState extends State<CManageSubscriptionScreen> {
  final SubscriptionController controller = Get.put(SubscriptionController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        showGradient: true,
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            controller.subscriptionListCheck.value = false;
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        title: "Manage Subscription",
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Spacing.height(14),
            subscriptionView(),
          ],
        ),
      ),
    );
  }

  Widget subscriptionView() {
    List<int> weekCounts = List.filled(controller.subscriptionPlans.length, 1);

    return ListView.builder(
      shrinkWrap: true,
      padding: AppDimensions.paddingAllXMedium,
      itemCount: controller.subscriptionPlans.length,
      itemBuilder: (context, index) {
        final plan = controller.subscriptionPlans[index];

        int weekCount = weekCounts[index];

        return Padding(
          padding: AppDimensions.paddingBottomLarge,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 82.w,
                height: 88.h,
                decoration: BoxDecoration(
                  color: plan['color'],
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Center(
                  child: CommonText(
                    text: plan['letter'],
                    fontSize: 35.sp,
                    fontWeight: AppFontWeights.bold,
                    color: plan['textColor'],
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
                        CommonText(
                          text: plan['title'],
                          fontSize: AppDimensions.fontSmall,
                          fontWeight: AppFontWeights.semiBold,
                        ),
                        InkWell(
                          onTap: () {},
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingSmall, vertical: 4.h),
                            decoration: BoxDecoration(
                              color: plan['planStatus'] == "Cancel Plan" ? AppColors.notificationRed : AppColors.buttonColor,
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                            child: CommonText(
                              text: plan['planStatus'],
                              fontSize: AppDimensions.fontSmall-2,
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
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (weekCount > 1) {
                                  setState(() {
                                    weekCounts[index]--;
                                  });
                                }
                              },
                              child: Container(
                                width: 24.w,
                                height: 24.h,
                                decoration: BoxDecoration(
                                  border: Border.all(color: AppColors.lightGray),
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                                child: Icon(Icons.remove,
                                    size: 16.sp, color: AppColors.blueLightGray),
                              ),
                            ),
                            Spacing.width(5),
                            CommonText(
                              text: '${weekCounts[index]} Week${weekCounts[index] > 1 ? 's' : ''}',
                              fontSize: AppDimensions.fontSmall,
                              fontWeight: AppFontWeights.bold,
                            ),
                            Spacing.width(5),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  weekCounts[index]++;
                                });
                              },
                              child: Container(
                                width: 24.w,
                                height: 24.h,
                                decoration: BoxDecoration(
                                  border: Border.all(color: AppColors.lightGray),
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                                child: Icon(Icons.add,
                                    size: 16.sp, color: AppColors.blueLightGray),
                              ),
                            ),
                            Spacing.width(5),
                            GestureDetector(
                              onTap: () async {
                                DateTime now = DateTime.now();
                                DateTime firstDayOfMonth = DateTime(now.year, now.month, 1);
                                DateTime lastDayOfMonth = DateTime(now.year, now.month + 1, 0);

                                DateTimeRange? picked = await showDateRangePicker(
                                  context: context,
                                  firstDate: firstDayOfMonth,
                                  lastDate: lastDayOfMonth,
                                  initialDateRange: DateTimeRange(
                                    start: firstDayOfMonth,
                                    end: lastDayOfMonth,
                                  ),
                                  builder: (context, child) {
                                    return Dialog(
                                      backgroundColor: AppColors.backGroundColor,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20.r),
                                      ),
                                      child: SizedBox(
                                        width: 350,
                                        height: 450,
                                        child: Column(
                                          children: [
                                            Expanded(child: child!),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              children: [
                                                TextButton(
                                                  onPressed: () => Navigator.pop(context),
                                                  child: const Text("Cancel"),
                                                ),
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                  },
                                                  child: const Text("OK"),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );

                                if (picked != null) {
                                  showDialog(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      title: const Text("Selected range"),
                                      content: Text(
                                        "${picked.start.toLocal().toString().split(' ')[0]} - ${picked.end.toLocal().toString().split(' ')[0]}",
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () => Navigator.pop(context),
                                          child: const Text("OK"),
                                        ),
                                      ],
                                    ),
                                  );
                                }
                              },
                              child: getSvgImage(
                                'calendar-edit.svg',
                                color: AppColors.buttonColor,
                                height: 18.h,
                              ),
                            ),

                          ],
                        ),
                        CommonText(
                          text: plan['price'],
                          fontSize: AppDimensions.fontMedium,
                          color: AppColors.buttonColor,
                          fontWeight: AppFontWeights.bold,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

            ],
          ),
        );
      },
    );
  }
}
