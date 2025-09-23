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

class CSubscriptionScreen extends StatefulWidget {
  const CSubscriptionScreen({super.key});

  @override
  State<CSubscriptionScreen> createState() => _CSubscriptionScreenState();
}

class _CSubscriptionScreenState extends State<CSubscriptionScreen> {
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
        title: "Subscription",
      ),
      body:
      // Obx(
        // () {
        //   if (controller.subscriptionListCheck.value == true) {
        //     return
        //       SubscriptionListScreen();
          // } else {
          //   return
      SingleChildScrollView(
        child: Column(
          children: [
            Spacing.height(14),
            InkWell(
                onTap: () {
                  Get.to(()=> SubscriptionListScreen());
                },
                child: Text("Subscription Vitamin")),
            Spacing.height(14),
            subscriptionView(),
          ],
        ),
      ),
        //   }
        // },
      // ),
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
        final isSelected = controller.selectedPlan.value == plan['id'];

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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: plan['title'],
                    fontSize: AppDimensions.fontSmall,
                    fontWeight: AppFontWeights.semiBold,
                  ),
                  Spacing.height(10),
                  Row(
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
                          getSvgImage('calendar-edit.svg', color: AppColors.buttonColor,height: 18.h),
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
              Spacer(),
              GestureDetector(
                onTap: () {
                  setState(() {
                    controller.selectedPlan.value = controller.selectedPlan.value == plan['id'] ? null : plan['id'];
                  });
                },
                child: isSelected
                    ? Icon(Icons.favorite)
                    : Icon(
                  Icons.favorite_border,
                  color: AppColors.blueGrey,
                ),
              ),
            ],
          ),
          // InkWell(
          //   onTap: () {
          //     // controller.subscriptionListCheck.value = true;
          //     // print("subscriptionListCheck====>${controller.subscriptionListCheck.value}");
          //   },
          //   child
          //       : Row(
          //     mainAxisAlignment: MainAxisAlignment.start,
          //     crossAxisAlignment: CrossAxisAlignment.start,
          //     children: [
          //       Container(
          //         width: 82.w,
          //         height: 88.h,
          //         decoration: BoxDecoration(
          //           color: plan['color'],
          //           borderRadius: BorderRadius.circular(12.r),
          //         ),
          //         child: Center(
          //           child: CommonText(
          //             text: plan['letter'],
          //             fontSize: 35.sp,
          //             fontWeight: AppFontWeights.bold,
          //             color: plan['textColor'],
          //           ),
          //         ),
          //       ),
          //       Spacing.width(16),
          //       Column(
          //         crossAxisAlignment: CrossAxisAlignment.start,
          //         children: [
          //           CommonText(
          //             text: plan['title'],
          //             fontSize: AppDimensions.fontSmall,
          //             fontWeight: AppFontWeights.semiBold,
          //           ),
          //           Spacing.height(10),
          //           Row(
          //             children: [
          //               Row(
          //                 children: [
          //                   GestureDetector(
          //                     onTap: () {
          //                       if (weekCount > 1) {
          //                         setState(() {
          //                           weekCounts[index]--;
          //                         });
          //                       }
          //                     },
          //                     child: Container(
          //                       width: 24.w,
          //                       height: 24.h,
          //                       decoration: BoxDecoration(
          //                         border: Border.all(color: AppColors.lightGray),
          //                         borderRadius: BorderRadius.circular(6.r),
          //                       ),
          //                       child: Icon(Icons.remove,
          //                           size: 16.sp, color: AppColors.blueLightGray),
          //                     ),
          //                   ),
          //                   Spacing.width(5),
          //                   CommonText(
          //                     text: '${weekCounts[index]} Week${weekCounts[index] > 1 ? 's' : ''}',
          //                     fontSize: AppDimensions.fontSmall,
          //                     fontWeight: AppFontWeights.bold,
          //                   ),
          //                   Spacing.width(5),
          //                   GestureDetector(
          //                     onTap: () {
          //                       setState(() {
          //                         weekCounts[index]++;
          //                       });
          //                     },
          //                     child: Container(
          //                       width: 24.w,
          //                       height: 24.h,
          //                       decoration: BoxDecoration(
          //                         border: Border.all(color: AppColors.lightGray),
          //                         borderRadius: BorderRadius.circular(6.r),
          //                       ),
          //                       child: Icon(Icons.add,
          //                           size: 16.sp, color: AppColors.blueLightGray),
          //                     ),
          //                   ),
          //                 ],
          //               ),
          //               CommonText(
          //                 text: plan['price'],
          //                 fontSize: AppDimensions.fontMedium,
          //                 color: AppColors.buttonColor,
          //                 fontWeight: AppFontWeights.bold,
          //               ),
          //             ],
          //           ),
          //         ],
          //       ),
          //       Spacer(),
          //       GestureDetector(
          //         onTap: () {
          //           setState(() {
          //             controller.selectedPlan.value = controller.selectedPlan.value == plan['id'] ? null : plan['id'];
          //           });
          //         },
          //         child: isSelected
          //             ? Icon(Icons.favorite)
          //             : Icon(
          //                 Icons.favorite_border,
          //                 color: AppColors.blueGrey,
          //               ),
          //       ),
          //     ],
          //   ),
          // ),
        );
      },
    );
  }
}
