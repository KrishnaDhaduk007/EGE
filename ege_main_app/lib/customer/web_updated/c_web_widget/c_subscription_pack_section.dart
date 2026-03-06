import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_common_explore_more_card.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/customer/models/subscription/subscription_plans_model.dart';

class SubscriptionPackSection extends StatelessWidget {
  final String? title;
  final SubscriptionController subscriptionController;
  final bool? showLastWidget;
  final String? cardTitle;
  final String? buttonName;
  final String? searchQuery;
  final void Function(String title)? onTap;
  final VoidCallback? seeAllOnTap;

  const SubscriptionPackSection(
      {super.key, required this.subscriptionController, this.title,   this.showLastWidget, this.cardTitle, this.buttonName, this.searchQuery, this.onTap, this.seeAllOnTap});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    List<SubscriptionPlanModel>? filteredPlans = subscriptionController.subscriptionPlansData.value?.subscriptionPlans;
    if (searchQuery != null && searchQuery!.isNotEmpty && filteredPlans != null) {
      filteredPlans = filteredPlans.where((plan) {
        return plan.name?.toLowerCase().contains(searchQuery!.toLowerCase()) ?? false;
      }).toList();
    }

    final listHeight = 300.h;
    final cardWidth = showLastWidget??false ?  MediaQuery.of(context).size.width * 0.135 :MediaQuery.of(context).size.width * 0.128;

    final rightWidth = MediaQuery.of(context).size.width * 0.10;

    if ((filteredPlans == null || filteredPlans.isEmpty) && searchQuery != null && searchQuery!.isNotEmpty) {
      return SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       if(filteredPlans?.isNotEmpty ??false)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommonText(
              text: title ?? AppTexts.subscriptionPack,
              fontSize: isMobile
                  ? AppDimensions.fontMedium
                  : AppDimensions.fontSmall,
              fontWeight: AppFontWeights.extraBold,
              color: AppColors.buttonColor,
            ),
            isMobile
                ? GestureDetector(
                    onTap: seeAllOnTap,
                    child: CommonText(
                      text: AppTexts.seeAll,
                      fontSize: AppDimensions.fontSmall,
                      fontWeight: AppFontWeights.semiBold,
                      color: AppColors.blueLightGray,
                      decoration: TextDecoration.underline,
                    ),
                  )
                : SizedBox.shrink(),
          ],
        ),
        Spacing.height(isMobile ? 16.h : 32.h),
        isMobile
            ? SizedBox(
                height: MediaQuery.of(context).size.height * 0.28,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: filteredPlans?.length ?? 0,
                  itemBuilder: (context, index) {
                    final plan = filteredPlans?[index];

                    final isSelected = subscriptionController.selectedPlans
                        .contains(plan?.id);

                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6.w),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.45,
                        child: _buildSubscriptionCard(
                          subscriptionPlanModel: plan,
                          index: index,
                          plan: plan,
                          isSelected: isSelected,
                          isMobile: true,
                          onTap: () {
                            onTap!(plan?.name??"");
;                          },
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
                    Expanded(
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.symmetric(horizontal: 6.w),
                        itemCount: filteredPlans?.length ?? 0,
                        itemBuilder: (context, index) {
                          final plan = filteredPlans?[index];
                          final isSelected = subscriptionController
                              .selectedPlans
                              .contains(plan?.id);
                          return Padding(
                            padding: EdgeInsets.symmetric(horizontal: 6.w),
                            child: SizedBox(
                              width: cardWidth,
                              child: _buildSubscriptionCard(
                                subscriptionPlanModel: plan,
                                index: index,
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
                      Spacing.width(4),
                    if(showLastWidget??false)
                    Padding(
                      padding: EdgeInsets.only(left:  8.w,right: 8.w,bottom: 20),
                      child: SizedBox(
                        width: rightWidth,
                        height: listHeight,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16.r),
                          child: ExploreMoreCardView(title: cardTitle,buttonName: buttonName,),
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
    required int index,
    SubscriptionPlanModel? subscriptionPlanModel,
    void Function()? onTap,
  }) {

    double containerHeight = isMobile ? 160.h : 220.h;
    double letterFontSize = isMobile ? 50.sp : 80.sp;
    double titleFontSize = isMobile ? AppDimensions.fontSmall : AppDimensions.fontSmall;
    double priceFontSize = isMobile ? AppDimensions.fontSmall : AppDimensions.fontSmall;


    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(onTap: onTap,
          child: Container(
            height: containerHeight,
            padding: EdgeInsets.all(
                isMobile ? 12.w : AppDimensions.paddingAllXMedium.left),
            decoration: BoxDecoration(
              color: subscriptionController.getPlanColor(index),
              borderRadius: BorderRadius.circular(isMobile ? 16.r : 20.r),
            ),
            child: Center(
              child: CommonText(
                text:subscriptionController.getPlanLetter(index),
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
          text: subscriptionPlanModel?.name??"",
          fontSize:11,
          fontWeight: AppFontWeights.bold,
          color: AppColors.buttonColor,
        ),
        Spacing.height(4.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommonText(
              text:"₹${subscriptionPlanModel?.totalPrice}",
              fontSize: priceFontSize,
              fontWeight: AppFontWeights.black,
              color: AppColors.buttonColor,
            ),
            // CommonText(
            //   text:"${subscriptionPlanModel?.discount}",
            //   fontSize: priceFontSize,
            //   overflow: TextOverflow.ellipsis,
            //   fontWeight: AppFontWeights.medium,
            //   color: AppColors.blueLightGray,
            // ),
          ],
        ),
      ],
    );
  }

}
