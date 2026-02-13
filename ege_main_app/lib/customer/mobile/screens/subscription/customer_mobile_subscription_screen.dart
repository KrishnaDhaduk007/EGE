// import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
// import 'package:ege_main_app/customer/mobile/screens/subscription/subscription_list_screen.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class CustomerMobileSubscriptionScreen extends StatefulWidget {
//   const CustomerMobileSubscriptionScreen({super.key});
//
//   @override
//   State<CustomerMobileSubscriptionScreen> createState() => _CustomerMobileSubscriptionScreenState();
// }
//
// class _CustomerMobileSubscriptionScreenState extends State<CustomerMobileSubscriptionScreen> {
//   final SubscriptionController controller = Get.put(SubscriptionController());
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backGroundColor,
//       appBar: CommonAppBar(
//         showGradient: true,
//         leading: InkWell(
//           splashColor: Colors.transparent,
//           onTap: () {
//             controller.subscriptionListCheck.value = false;
//           },
//           child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
//         ),
//         title: "Subscription",
//       ),
//       body:
//       // Obx(
//       // () {
//       //   if (controller.subscriptionListCheck.value == true) {
//       //     return
//       //       SubscriptionListScreen();
//       // } else {
//       //   return
//       SingleChildScrollView(
//         child: Column(
//           children: [
//             Spacing.height(14),
//             InkWell(
//                 onTap: () {
//                   Get.to(()=> SubscriptionListScreen());
//                 },
//                 child: Text("Subscription Vitamin")),
//             Spacing.height(14),
//             subscriptionView(),
//           ],
//         ),
//       ),
//       //   }
//       // },
//       // ),
//     );
//   }
//
//   Widget subscriptionView() {
//     return Obx(() {
//       if (controller.isSubscriptionPlansLoading.value) {
//         return Center(
//           child: Padding(
//             padding: EdgeInsets.all(50.h),
//             child: CircularProgressIndicator(color: AppColors.buttonColor),
//           ),
//         );
//       }
//
//       final subscriptionPlans = controller.subscriptionPlansData.value?.subscriptionPlans;
//
//       if (subscriptionPlans == null || subscriptionPlans.isEmpty) {
//         return Center(
//           child: Padding(
//             padding: EdgeInsets.all(50.h),
//             child: CommonText(
//               text: "No subscription plans available",
//               fontSize: AppDimensions.fontMedium,
//               color: AppColors.blueLightGray,
//             ),
//           ),
//         );
//       }
//
//       List<int> weekCounts = List.filled(subscriptionPlans.length, 1);
//
//       return ListView.builder(
//         shrinkWrap: true,
//         padding: AppDimensions.paddingAllXMedium,
//         itemCount: subscriptionPlans.length,
//         itemBuilder: (context, index) {
//           final plan = subscriptionPlans[index];
//           int weekCount = weekCounts[index];
//
//           return Padding(
//             padding: AppDimensions.paddingBottomLarge,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Container(
//                   width: 82.w,
//                   height: 88.h,
//                   decoration: BoxDecoration(
//                     color: _getPlanColor(index),
//                     borderRadius: BorderRadius.circular(12.r),
//                   ),
//                   child: Center(
//                     child: CommonText(
//                       text: _getPlanLetter(index),
//                       fontSize: 35.sp,
//                       fontWeight: AppFontWeights.bold,
//                       color: _getPlanTextColor(index),
//                     ),
//                   ),
//                 ),
//                 Spacing.width(16),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Expanded(
//                             child: CommonText(
//                               text: plan.name ?? "Subscription Plan",
//                               fontSize: AppDimensions.fontSmall,
//                               fontWeight: AppFontWeights.semiBold,
//                             ),
//                           ),
//                           GestureDetector(
//                             onTap: () {
//                               setState(() {
//                                 // controller.selectedPlan.value = controller.selectedPlan.value == plan['id'] ? null : plan['id'];
//                               });
//                             },
//                             child: plan.isActive  != true
//                                 ? Icon(Icons.favorite)
//                                 : Icon(
//                               Icons.favorite_border,
//                               color: AppColors.blueGrey,
//                             ),
//                           ),
//
//                         ],
//                       ),
//                       Spacing.height(10),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Row(
//                             children: [
//                               GestureDetector(
//                                 onTap: () {
//                                   if (weekCount > 1) {
//                                     setState(() {
//                                       weekCounts[index]--;
//                                     });
//                                   }
//                                 },
//                                 child: Container(
//                                   width: 24.w,
//                                   height: 24.h,
//                                   decoration: BoxDecoration(
//                                     border: Border.all(color: AppColors.lightGray),
//                                     borderRadius: BorderRadius.circular(6.r),
//                                   ),
//                                   child: Icon(Icons.remove,
//                                       size: 16.sp, color: AppColors.blueLightGray),
//                                 ),
//                               ),
//                               Spacing.width(5),
//                               CommonText(
//                                 text: '${weekCounts[index]} ${plan.durationType}${weekCounts[index] > 1 ? 's' : ''}',
//                                 fontSize: AppDimensions.fontSmall,
//                                 fontWeight: AppFontWeights.bold,
//                               ),
//                               Spacing.width(5),
//                               GestureDetector(
//                                 onTap: () {
//                                   setState(() {
//                                     weekCounts[index]++;
//                                   });
//                                 },
//                                 child: Container(
//                                   width: 24.w,
//                                   height: 24.h,
//                                   decoration: BoxDecoration(
//                                     border: Border.all(color: AppColors.lightGray),
//                                     borderRadius: BorderRadius.circular(6.r),
//                                   ),
//                                   child: Icon(Icons.add,
//                                       size: 16.sp, color: AppColors.blueLightGray),
//                                 ),
//                               ),
//                               Spacing.width(5),
//                               GestureDetector(
//                                 onTap: () async {
//                                   DateTime now = DateTime.now();
//                                   DateTime firstDayOfMonth = DateTime(now.year, now.month, 1);
//                                   DateTime lastDayOfMonth = DateTime(now.year, now.month + 1, 0);
//
//                                   DateTimeRange? picked = await showDateRangePicker(
//                                     context: context,
//                                     firstDate: firstDayOfMonth,
//                                     lastDate: lastDayOfMonth,
//                                     initialDateRange: DateTimeRange(
//                                       start: firstDayOfMonth,
//                                       end: lastDayOfMonth,
//                                     ),
//                                     builder: (context, child) {
//                                       return Dialog(
//                                         backgroundColor: AppColors.backGroundColor,
//                                         shape: RoundedRectangleBorder(
//                                           borderRadius: BorderRadius.circular(20.r),
//                                         ),
//                                         child: SizedBox(
//                                           width: 350,
//                                           height: 450,
//                                           child: Column(
//                                             children: [
//                                               Expanded(child: child!),
//                                               Row(
//                                                 mainAxisAlignment: MainAxisAlignment.end,
//                                                 children: [
//                                                   TextButton(
//                                                     onPressed: () => Navigator.pop(context),
//                                                     child: const Text("Cancel"),
//                                                   ),
//                                                   TextButton(
//                                                     onPressed: () {
//                                                       Navigator.pop(context);
//                                                     },
//                                                     child: const Text("OK"),
//                                                   ),
//                                                 ],
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       );
//                                     },
//                                   );
//
//                                   if (picked != null) {
//                                     showDialog(
//                                       context: context,
//                                       builder: (context) => AlertDialog(
//                                         shape: RoundedRectangleBorder(
//                                           borderRadius: BorderRadius.circular(16),
//                                         ),
//                                         title: const Text("Selected range"),
//                                         content: Text(
//                                           "${picked.start.toLocal().toString().split(' ')[0]} - ${picked.end.toLocal().toString().split(' ')[0]}",
//                                         ),
//                                         actions: [
//                                           TextButton(
//                                             onPressed: () => Navigator.pop(context),
//                                             child: const Text("OK"),
//                                           ),
//                                         ],
//                                       ),
//                                     );
//                                   }
//                                 },
//                                 child: getSvgImage(
//                                   'calendar-edit.svg',
//                                   color: AppColors.buttonColor,
//                                   height: 18.h,
//                                 ),
//                               ),
//
//                             ],
//                           ),
//                           CommonText(
//                             text: "₹${plan.totalPrice?.toStringAsFixed(2) ?? "0.00"}",
//                             fontSize: AppDimensions.fontMedium,
//                             color: AppColors.buttonColor,
//                             fontWeight: AppFontWeights.bold,
//                           ),
//                         ],
//                       ),
//                       Spacing.height(8),
//                       if (plan.description != null && plan.description!.isNotEmpty)
//                         CommonText(
//                           text: plan.description!,
//                           fontSize: AppDimensions.fontSmall - 2,
//                           color: AppColors.blueLightGray,
//                           maxLines: 2,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                     ],
//                   ),
//                 ),
//
//               ],
//             ),
//           );
//         },
//       );
//     });
//   }
//
//   // Helper methods for plan colors and letters
//   Color _getPlanColor(int index) {
//     final colors = [
//       Color(0xFFFFE1E6),
//       Color(0xFFE1F3FF),
//       Color(0xFFFFE8D1),
//       Color(0xFFFFE1FF),
//       Color(0xFFFFF3E8),
//       Color(0xFFDDFFE7),
//     ];
//     return colors[index % colors.length];
//   }
//
//   Color _getPlanTextColor(int index) {
//     final textColors = [
//       Color(0xFFFF6B9D),
//       Color(0xFF4AC8FF),
//       Color(0xFFFF8C42),
//       Color(0xFFFF6BFF),
//       Color(0xFFE6B17C),
//       Color(0xFF7EEB9F),
//     ];
//     return textColors[index % textColors.length];
//   }
//
//   String _getPlanLetter(int index) {
//     final letters = ['A', 'B', 'C', 'E', 'P', 'Cl'];
//     return letters[index % letters.length];
//   }
// }
import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/subscription/subscription_list_screen.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerMobileSubscriptionScreen extends StatefulWidget {
  const CustomerMobileSubscriptionScreen({super.key});

  @override
  State<CustomerMobileSubscriptionScreen> createState() => _CustomerMobileSubscriptionScreenState();
}

class _CustomerMobileSubscriptionScreenState extends State<CustomerMobileSubscriptionScreen> {
  final SubscriptionController subscriptionController = Get.put(SubscriptionController());
  final RxList<DateTimeRange?> selectedDateRanges = <DateTimeRange?>[].obs;

  @override
  void initState() {
    subscriptionController.getSubscriptionPlans();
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
            subscriptionController.subscriptionListCheck.value = false;
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        title: AppTexts.subscription,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Spacing.height(14),
            Obx(() {

              if (subscriptionController.isSubscriptionPlansLoading.value) {
                return Center(
                  child: Padding(padding: EdgeInsets.all(50.h), child: CommonLoader()),
                );
              }

              final subscriptionPlans = subscriptionController.subscriptionPlansData.value?.subscriptionPlans;

              if (subscriptionPlans == null || subscriptionPlans.isEmpty) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.all(50.h),
                    child: NoDataFound(message: AppTexts.noSubscriptionPlansAvailable),
                  ),
                );
              }

              if (selectedDateRanges.length != subscriptionPlans.length) {
                selectedDateRanges.assignAll(List.filled(subscriptionPlans.length, null));
              }

              return ListView.builder(
                shrinkWrap: true,
                padding: AppDimensions.paddingAllXMedium,
                itemCount: subscriptionPlans.length,
                itemBuilder: (context, index) {
                  final plan = subscriptionPlans[index];
                  return Padding(
                    padding: AppDimensions.paddingBottomLarge,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.to(() => SubscriptionListScreen(titleText: plan.name ?? ""));
                          },
                          child: Container(
                            width: 82.w,
                            height: 88.h,
                            decoration: BoxDecoration(
                              color: subscriptionController.getPlanColor(index),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Center(
                              child: CommonText(
                                text: subscriptionController.getPlanLetter(index),
                                fontSize: 35.sp,
                                fontWeight: AppFontWeights.bold,
                                color: subscriptionController.getPlanTextColor(index),
                              ),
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
                                      text: plan.name ?? AppTexts.subscriptionPlan,
                                      fontSize: AppDimensions.fontMedium,
                                      fontWeight: AppFontWeights.medium,
                                    ),
                                  ),
                                ],
                              ),
                              Spacing.height(6),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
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
                                                  width: 350.w,
                                                  height: 450.h,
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
                                            selectedDateRanges[index] = picked;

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
                                        child: getSvgImage(ImagePath.calendarEditSvg, color: AppColors.buttonColor, height: 22.h),
                                      ),
                                      Spacing.width(5),
                                      Obx(() => CommonText(
                                        text: _getDateRangeText(selectedDateRanges[index]),
                                        fontSize: AppDimensions.fontMedium,
                                        fontWeight: AppFontWeights.originalBold,
                                        color: AppColors.buttonColor,
                                      )),
                                    ],
                                  ),
                                  CommonText(
                                    text: "₹${plan.totalPrice?.toStringAsFixed(2) ?? "0.00"}",
                                    fontSize: AppDimensions.fontMedium,
                                    color: AppColors.buttonColor,
                                    fontWeight: AppFontWeights.originalBold,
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
            }),
          ],
        ),
      ),
    );
  }

  String _getDateRangeText(DateTimeRange? dateRange) {
    if (dateRange == null) return '-';

    int daysDifference = dateRange.duration.inDays;

    if (daysDifference >= 1 && daysDifference <= 2) {
      return 'Daily';
    } else if (daysDifference == 7) {
      return 'Week 1';
    } else if (daysDifference == 14) {
      return 'Week 2';
    } else {
      return "${dateRange.start.toLocal().toString().split(' ')[0]} - ${dateRange.end.toLocal().toString().split(' ')[0]}";
    }
  }
}
