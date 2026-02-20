import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_common_explore_more_card.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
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
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;
    final isMobile = w < 600;
    final isTablet = w >= 600 && w < 1024;

    List<SubscriptionPlanModel>? filteredPlans =
        subscriptionController.subscriptionPlansData.value?.subscriptionPlans;

    if (searchQuery != null && searchQuery!.isNotEmpty && filteredPlans != null) {
      filteredPlans = filteredPlans.where((plan) {
        return plan.name?.toLowerCase().contains(searchQuery!.toLowerCase()) ?? false;
      }).toList();
    }

    if ((filteredPlans == null || filteredPlans.isEmpty) &&
        searchQuery != null &&
        searchQuery!.isNotEmpty) {
      return const SizedBox.shrink();
    }

    final double listHeight = isMobile ? h * 0.28 : (isTablet ? 260 : 300);
    final double cardWidth = isMobile
        ? w * 0.45
        : isTablet
        ? w * 0.20
        : (showLastWidget ?? false)
        ? w * 0.135
        : w * 0.128;
    final double rightWidth = isTablet ? w * 0.14 : w * 0.10;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (filteredPlans?.isNotEmpty ?? false)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(
                text: title ?? "-",
                fontSize: isMobile ? AppDimensions.fontMedium : AppDimensions.fontSmall,
                fontWeight: AppFontWeights.extraBold,
                color: AppColors.buttonColor,
              ),
              if (isMobile)
                GestureDetector(
                  onTap: seeAllOnTap,
                  child: CommonText(
                    text: AppTexts.seeAll,
                    fontSize: AppDimensions.fontSmall,
                    fontWeight: AppFontWeights.semiBold,
                    color: AppColors.blueLightGray,
                    decoration: TextDecoration.underline,
                  ),
                ),
            ],
          ),
        Spacing.height(isMobile ? 16 : 32),
        isMobile
            ? SizedBox(
          height: listHeight,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: filteredPlans?.length ?? 0,
            itemBuilder: (context, index) {
              final plan = filteredPlans?[index];
              final isSelected = subscriptionController.selectedPlans.contains(plan?.id);
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: SizedBox(
                  width: cardWidth,
                  child: _buildSubscriptionCard(
                    plan: plan,
                    index: index,
                    isSelected: isSelected,
                    isMobile: true,
                    w: w,
                    h: h,
                    onTap: () => onTap?.call(plan?.name ?? ""),
                  ),
                ),
              );
            },
          ),
        )
            : SizedBox(
          height: listHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  itemCount: filteredPlans?.length ?? 0,
                  itemBuilder: (context, index) {
                    final plan = filteredPlans?[index];
                    final isSelected =
                    subscriptionController.selectedPlans.contains(plan?.id);
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: SizedBox(
                        width: cardWidth,
                        child: _buildSubscriptionCard(
                          plan: plan,
                          index: index,
                          isSelected: isSelected,
                          isMobile: false,
                          w: w,
                          h: h,
                        ),
                      ),
                    );
                  },
                ),
              ),
              if (showLastWidget ?? false) ...[
                Spacing.width(4),
                Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8, bottom: 20),
                  child: SizedBox(
                    width: rightWidth,
                    height: listHeight,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: ExploreMoreCardView(
                        title: cardTitle,
                        buttonName: buttonName,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSubscriptionCard({
    required dynamic plan,
    required bool isSelected,
    required bool isMobile,
    required int index,
    required double w,
    required double h,
    SubscriptionPlanModel? subscriptionPlanModel,
    void Function()? onTap,
  }) {
    final containerHeight = isMobile ? h * 0.18 : (w >= 1024 ? 200.0 : 180.0);
    final letterFontSize = isMobile ? w * 0.12 : (w >= 1024 ? 72.0 : 56.0);
    final titleFontSize = isMobile ? AppDimensions.fontSmall : AppDimensions.fontSmall;
    final priceFontSize = isMobile ? AppDimensions.fontSmall : AppDimensions.fontSmall;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: containerHeight,
            padding: EdgeInsets.all(isMobile ? 12 : AppDimensions.paddingAllXMedium.left),
            decoration: BoxDecoration(
              color: subscriptionController.getPlanColor(index),
              borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
            ),
            child: Center(
              child: CommonText(
                text: subscriptionController.getPlanLetter(index),
                fontSize: letterFontSize,
                fontWeight: AppFontWeights.bold,
                color: subscriptionController.getPlanTextColor(index),
              ),
            ),
          ),
        ),
        Spacing.height(isMobile ? 4 : 12),
        CommonText(
          text: plan?.name ?? "",
          fontSize: 11,
          fontWeight: AppFontWeights.bold,
          color: AppColors.buttonColor,
        ),
        Spacing.height(4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommonText(
              text: "₹${plan?.totalPrice}",
              fontSize: priceFontSize,
              fontWeight: AppFontWeights.black,
              color: AppColors.buttonColor,
            ),
          ],
        ),
      ],
    );
  }
}