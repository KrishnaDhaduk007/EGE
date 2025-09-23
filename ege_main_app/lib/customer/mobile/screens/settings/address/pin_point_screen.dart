import 'package:ege_main_app/customer/controller/settings/settings_controller.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_map_preview_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PinpointScreen extends StatelessWidget {
  PinpointScreen({super.key});
  final SettingsController controller = Get.put(SettingsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: MapPreviewCard(
                latitude: 28.6139,
                longitude: 77.2090,
                markerLabel: 'Delhi',
              )),
          Positioned(
            top: 50.h,
            left: 0.w,
            right: 0.w,
            child: Container(
              padding: AppDimensions.paddingHorizontalXMedium,
              child: Row(
                children: [
                  InkWell(
                    onTap: () => Get.back(),
                    child: Container(
                      width: 48.w,
                      height: 48.h,
                      decoration: BoxDecoration(color: AppColors.backGroundColor, shape: BoxShape.circle, boxShadow: [
                        BoxShadow(
                          color: AppColors.blackColor.withOpacity(0.1),
                          blurRadius: 8.r,
                          offset: Offset(0, 2),
                        ),
                      ]),
                      child: Icon(
                        Icons.arrow_back,
                        color: AppColors.buttonColor,
                      ),
                    ),
                  ),
                  Spacer(),
                  Container(
                    width: 48.w,
                    height: 48.h,
                    decoration: BoxDecoration(
                      color: AppColors.backGroundColor,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.blackColor.withOpacity(0.1),
                          blurRadius: 8.r,
                          offset: Offset(0, 2),
                        )
                      ],
                    ),
                    child: Icon(
                      Icons.more_vert,
                      color: AppColors.buttonColor,
                    ),
                  )
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 0.h,
            left: 0.w,
            right: 0.w,
            child: Container(
              padding: AppDimensions.paddingAllXMedium,
              decoration: BoxDecoration(
                color: AppColors.backGroundColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30.r),
                  topRight: Radius.circular(30.r),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Spacing.height(5),
                  Center(
                    child: Container(
                      width: 40.w,
                      height: 6.h,
                      decoration: BoxDecoration(
                        color: AppColors.lightXGray,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                  ),
                  Spacing.height(24),
                  CommonText(
                    text: "Set Pinpoint Location",
                    color: AppColors.buttonColor,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: FontWeight.w700,
                  ),
                  Spacing.height(18),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.lightGray),
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    child: TextField(
                      controller: controller.searchLocationController,
                      focusNode: controller.searchLocationFocusNode,
                      decoration: InputDecoration(
                        hintText: 'Search',
                        hintStyle: TextStyle(color: AppColors.blueLightGray, fontSize: AppDimensions.fontXMedium),
                        prefixIcon: Icon(
                          Icons.search,
                          color: AppColors.buttonColor,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: AppDimensions.paddingMedium,
                          vertical: AppDimensions.paddingMedium - 4,
                        ),
                      ),
                      textInputAction: TextInputAction.search,
                    ),
                  ),
                  Spacing.height(16),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      padding: AppDimensions.paddingAllMedium,
                      decoration: BoxDecoration(
                        color: AppColors.backGroundColor,
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(color: AppColors.lightXGray, width: 1.5.w),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: AppDimensions.paddingAllMedium,
                            decoration: BoxDecoration(
                              color: AppColors.buttonColor,
                              shape: BoxShape.circle,
                            ),
                            child: getSvgImage(
                              "map-pin.svg",
                              color: AppColors.backGroundColor,
                              height: 20.h,
                              width: 20.w,
                            ),
                          ),
                          Spacing.width(12),
                          CommonText(
                            text: "Use my current location",
                            color: AppColors.buttonColor,
                            fontSize: AppDimensions.fontMedium,
                            fontWeight: FontWeight.w700,
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 16.r,
                            color: AppColors.blueLightGray,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Spacing.height(30),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
