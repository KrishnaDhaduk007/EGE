import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CWebCommonFilterBar extends StatefulWidget {
  final String keyword;
  final int resultCount;
  final List<String> filterOptions;
  final Function(String)? onFilterSelected;

  const CWebCommonFilterBar({
    super.key,
    required this.keyword,
    required this.resultCount,
    required this.filterOptions,
    this.onFilterSelected,
  });

  @override
  State<CWebCommonFilterBar> createState() => _CWebCommonFilterBarState();
}

class _CWebCommonFilterBarState extends State<CWebCommonFilterBar> {
  late String selectedFilter;

  @override
  void initState() {
    super.initState();
    selectedFilter = widget.filterOptions.isNotEmpty ? widget.filterOptions.first : "";
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingMedium, horizontal: AppDimensions.paddingSmall),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(child: _buildResultText(isMobile)),
          Spacing.width(12),
          _buildFilterButton(),
        ],
      ),
    );
  }

  Widget _buildResultText(bool isMobile) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: isMobile ? AppDimensions.fontXMedium : AppDimensions.fontLarge - 2,
          fontWeight: AppFontWeights.bold,
          color: AppColors.buttonColor,
        ),
        children: [
          TextSpan(text: '${widget.resultCount} Result available for '),
          const TextSpan(text: '“'),
          TextSpan(
            text: widget.keyword,
            style: TextStyle(
              color: AppColors.pinkMagenta,
              fontWeight: AppFontWeights.bold,
              fontSize: AppDimensions.fontLarge - 2,
            ),
          ),
          const TextSpan(text: '”'),
        ],
      ),
    );
  }

  Widget _buildFilterButton() {
    return PopupMenuButton<String>(
      initialValue: selectedFilter,
      tooltip: "Filter",
      color: AppColors.backGroundColor,
      offset: const Offset(0, 45),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      onSelected: (value) {
        setState(() => selectedFilter = value);
        widget.onFilterSelected?.call(value);
      },
      itemBuilder: (_) {
        final List<PopupMenuEntry<String>> items = [];

        for (int i = 0; i < widget.filterOptions.length; i++) {
          final choice = widget.filterOptions[i];
          final isSelected = selectedFilter == choice;

          items.add(
            PopupMenuItem<String>(

              value: choice,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 00),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CommonText(
                    text: choice,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.medium,
                    color: AppColors.buttonColor,
                  ),
                  Icon(
                    isSelected
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color: isSelected ? AppColors.buttonColor : null,
                    size: 22.r,
                  ),
                ],
              ),
            ),
          );
          if (i < widget.filterOptions.length - 1) {
            items.add(
              PopupMenuItem<String>(
                enabled: false,
                height: 1,
                child: Divider(
                  thickness: 0.6,
                  height:6,
                  color: AppColors.lightGray,
                ),
              ),
            );
          }
        }

        return items;
      },
      child: Container(
        padding: AppDimensions.paddingAllMedium,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50.r),
          border: Border.all(color: AppColors.lightGray),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            getSvgImage(
              "filter_image.svg",
              color: AppColors.buttonColor,
              height: 30.h,
              width: 30.w,
            ),
            Spacing.width(10),
            CommonText(
              text: "Filter",
              fontSize: AppDimensions.fontMedium,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
            ),
          ],
        ),
      ),
    );
  }
}
