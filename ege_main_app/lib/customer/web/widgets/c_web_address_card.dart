import 'package:ege_main_app/customer/models/tep/web_address_model.dart';
import 'package:ege_main_app/customer/widgets/common_map_preview_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../models/settings/address/address_model.dart';

class CWebAddressCard extends StatelessWidget {
  final GetAddressModel addressData;
  final bool isSelected;

  const CWebAddressCard({
    super.key,
    required this.addressData,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppDimensions.paddingAllSmall,
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isSelected ? AppColors.darkOrange : AppColors.lightGray,
          width: 1.w,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              getSvgImage(
                addressData.type.toLowerCase() == 'home'
                    ? "home-address.svg"
                    : "office_address.svg",
                color: AppColors.buttonColor,
                boxFit: BoxFit.cover,
              ),
              Spacing.width(8),
              CommonText(
                text: addressData.label,
                color: AppColors.buttonColor,
                fontSize: AppDimensions.fontSmall,
                fontWeight: FontWeight.w700,
              ),
              const Spacer(),
              if (isSelected)
                Icon(Icons.check_rounded, color: AppColors.darkOrange, size: 20),
            ],
          ),
          Spacing.height(14),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: addressData.address,
                      color: AppColors.buttonColor,
                      fontSize: AppDimensions.fontSmall - 4,
                      fontWeight: FontWeight.w500,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    Spacing.height(4),
                    CommonText(
                      text: addressData.city,
                      color: AppColors.buttonColor,
                      fontSize: AppDimensions.fontSmall - 2,
                      fontWeight: FontWeight.w500,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Spacing.height(8),
                    CommonText(
                      text: addressData.phone,
                      color: AppColors.buttonColor,
                      fontSize: AppDimensions.fontSmall -2,
                      fontWeight: FontWeight.w500,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Container(
                height: 64.h,
                width: 64.w,
                decoration: BoxDecoration(
                  color: AppColors.blueGrey,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: MapPreviewCard(
                  latitude:  addressData.latitude??19.0760,
                  longitude: addressData.longitude??72.8777,
                  height: 170,
                  borderRadius: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

