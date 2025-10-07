import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/widgets/common_tabs/common_tabs_filter_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';

// class SubscriptionPackSection extends StatelessWidget {
//   final SubscriptionController subscriptionController;
//
//   const SubscriptionPackSection({
//     super.key,
//     required this.subscriptionController,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         CommonText(
//           text: "Subscription pack",
//           fontSize: AppDimensions.fontXLarge,
//           fontWeight: AppFontWeights.semiBold,
//           color: AppColors.buttonColor,
//         ),
//         Spacing.height(32),
//
//         // Plans Row
//         Obx(() {
//           final plans = subscriptionController.subscriptionPlans;
//           return Row(
//             children: List.generate(plans.length, (index) {
//               final plan = plans[index];
//               final isSelected =
//               subscriptionController.selectedPlans.contains(plan['id']);
//               return Expanded(
//                 child: Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 6.w),
//                   child: _buildSubscriptionCard(
//                     context,
//                     price: plan['price'],
//                     letter: plan['letter'],
//                     bgColor: plan['color'],
//                     title: plan['title'],
//                     textColor: plan['textColor'],
//                     purchased: plan['purchased'],
//                     isFavorite: isSelected,
//                   ),
//                 ),
//               );
//             }),
//           );
//         }),
//       ],
//     );
//   }
//
//   Widget _buildSubscriptionCard(
//       BuildContext context, {
//         String? letter,
//         Color? bgColor,
//         String? title,
//         String? price,
//         String? purchased,
//         Color? textColor,
//         required bool isFavorite,
//       }) {
//     final screenHeight = MediaQuery.of(context).size.height;
//     final screenWidth = MediaQuery.of(context).size.width;
//     final isMobile = screenWidth < 600;
//
//     double containerHeight =
//     isMobile ? screenHeight * 0.28 : screenHeight * 0.26;
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           height: containerHeight,
//           padding: AppDimensions.paddingAllXMedium,
//           decoration: BoxDecoration(
//             color: bgColor,
//             borderRadius: BorderRadius.circular(20.r),
//           ),
//           child: Center(
//             child: CommonText(
//               text: "$letter",
//               fontSize: 80.sp,
//               fontWeight: AppFontWeights.bold,
//               color: textColor ?? AppColors.blueLightGray,
//             ),
//           ),
//         ),
//         Spacing.height(12),
//         CommonText(
//           text: "$title",
//           fontSize: AppDimensions.fontMedium,
//           fontWeight: AppFontWeights.bold,
//           color: AppColors.buttonColor,
//         ),
//         Spacing.height(4),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             CommonText(
//               text: "$price",
//               fontSize: AppDimensions.fontMedium,
//               fontWeight: AppFontWeights.bold,
//               color: AppColors.buttonColor,
//             ),
//             CommonText(
//               text: "$purchased",
//               fontSize: AppDimensions.fontMedium,
//               fontWeight: AppFontWeights.medium,
//               color: AppColors.blueLightGray,
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }
class SubscriptionPackSection extends StatelessWidget {
  final String? title;
  final SubscriptionController subscriptionController;
  final bool? showLastWidget;
  final String? cardTitle;
  final String? buttonName;

  const SubscriptionPackSection(
      {super.key, required this.subscriptionController, this.title,   this.showLastWidget, this.cardTitle, this.buttonName});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    final plans = subscriptionController.subscriptionPlans;

    final listHeight = 300.h; // section height
    final cardWidth = showLastWidget??false ?  MediaQuery.of(context).size.width * 0.135 :MediaQuery.of(context).size.width * 0.128;

    final rightWidth = MediaQuery.of(context).size.width * 0.10;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommonText(
              text: title ?? "Subscription pack",
              fontSize: isMobile
                  ? AppDimensions.fontMedium
                  : AppDimensions.fontSmall,
              fontWeight: AppFontWeights.extraBold,
              color: AppColors.buttonColor,
            ),
            isMobile
                ? CommonText(
                    text: "See All",
                    fontSize: 12.sp,
                    fontWeight: AppFontWeights.semiBold,
                    color: AppColors.blueLightGray,
                    decoration: TextDecoration.underline,
                  )
                : SizedBox.shrink(),
          ],
        ),
        Spacing.height(isMobile ? 16.h : 32.h),
        // Obx(() {

        isMobile
            ? SizedBox(
                height: MediaQuery.of(context).size.height * 0.28,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: plans.length,
                  itemBuilder: (context, index) {
                    final plan = plans[index];
                    final isSelected = subscriptionController.selectedPlans
                        .contains(plan['id']);

                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6.w),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.45,
                        child: _buildSubscriptionCard(
                          plan: plan,
                          isSelected: isSelected,
                          isMobile: true,
                        ),
                      ),
                    );
                  },
                ),
              )
            : // inside build()

            SizedBox(
                height: listHeight,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // LEFT: make it scrollable to avoid overflow
                    Expanded(
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.symmetric(horizontal: 6.w),
                        itemCount: plans.length,
                        itemBuilder: (context, index) {
                          final plan = plans[index];
                          final isSelected = subscriptionController
                              .selectedPlans
                              .contains(plan['id']);
                          return Padding(
                            padding: EdgeInsets.symmetric(horizontal: 6.w),
                            child: SizedBox(
                              width: cardWidth,
                              child: _buildSubscriptionCard(
                                plan: plan,
                                isSelected: isSelected,
                                isMobile: false,
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    if(showLastWidget??false)
                      SizedBox(width: 4.w),

                    if(showLastWidget??false)
                    Padding(
                      padding: EdgeInsets.only(left:  8.w,right: 8.w,bottom: 20),
                      child: SizedBox(
                        width: rightWidth,
                        height: listHeight,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16.r),
                          child: LastShopCardView(title: cardTitle,buttonName: buttonName,),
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
    required Map<String, dynamic> plan,
    required bool isSelected,
    required bool isMobile,
  }) {
    double containerHeight = isMobile ? 160.h : 220.h;
    double letterFontSize = isMobile ? 50.sp : 80.sp;
    double titleFontSize =
        isMobile ? AppDimensions.fontSmall : AppDimensions.fontSmall;
    double priceFontSize =
        isMobile ? AppDimensions.fontSmall : AppDimensions.fontSmall;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: containerHeight,
          padding: EdgeInsets.all(
              isMobile ? 12.w : AppDimensions.paddingAllXMedium.left),
          decoration: BoxDecoration(
            color: plan['color'],
            borderRadius: BorderRadius.circular(isMobile ? 16.r : 20.r),
          ),
          child: Center(
            child: CommonText(
              text: "${plan['letter']}",
              fontSize: letterFontSize,
              fontWeight: AppFontWeights.bold,
              color: plan['textColor'] ?? AppColors.blueLightGray,
            ),
          ),
        ),
        Spacing.height(isMobile ? 8.h : 12.h),
        CommonText(
          text: "${plan['title']}",
          fontSize: titleFontSize,
          fontWeight: AppFontWeights.bold,
          color: AppColors.buttonColor,
        ),
        Spacing.height(3.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommonText(
              text: "${plan['price']}",
              fontSize: priceFontSize,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
            ),
            CommonText(
              text: "${plan['purchased']}",
              fontSize: priceFontSize,
              overflow: TextOverflow.ellipsis,
              fontWeight: AppFontWeights.medium,
              color: AppColors.blueLightGray,
            ),
          ],
        ),
      ],
    );
  }
}
