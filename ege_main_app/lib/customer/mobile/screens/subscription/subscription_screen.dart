import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/subscription/subscription_list_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  final SubscriptionController controller = Get.put(SubscriptionController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        // leading: getSvgImage("app_bar_logo.svg"),
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            controller.subscriptionListCheck.value = false;
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        title: "Subscription",
      ),
      body: Obx(
        () {
          if (controller.subscriptionListCheck.value == true) {
            return SubscriptionListScreen();
          } else {
            return subscriptionView();
          }
        },
      ),
    );
  }

  Widget subscriptionView() {
    return ListView.builder(
      shrinkWrap: true,
      padding: AppDimensions.paddingAllXMedium,
      itemCount: controller.subscriptionPlans.length,
      itemBuilder: (context, index) {
        final plan = controller.subscriptionPlans[index];
        final isSelected = controller.selectedPlan.value == plan['id'];
        return Padding(
          padding: AppDimensions.paddingBottomLarge,
          child: InkWell(
            onTap: () {
              controller.subscriptionListCheck.value = true;
              print("subscriptionListCheck====>${controller.subscriptionListCheck.value}");
            },
            child: Row(
              children: [
                // Vitamin Letter Circle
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

                // Plan Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonText(
                        text: plan['title'],
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.semiBold,
                      ),
                      Spacing.height(10),
                      CommonText(
                        text: plan['price'],
                        fontSize: AppDimensions.fontMedium,
                        color: AppColors.buttonColor,
                        fontWeight: AppFontWeights.bold,
                      ),
                    ],
                  ),
                ),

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
          ),
        );
      },
    );
  }
}
