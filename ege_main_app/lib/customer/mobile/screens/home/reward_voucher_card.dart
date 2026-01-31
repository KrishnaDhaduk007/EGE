import 'package:ege_main_app/customer/controller/check_out/check_out_controller.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerRewardVoucherCard extends StatefulWidget {
  const CustomerRewardVoucherCard({super.key});

  @override
  State<CustomerRewardVoucherCard> createState() => _CustomerRewardVoucherCardState();
}

class _CustomerRewardVoucherCardState extends State<CustomerRewardVoucherCard> {
  final CheckOutController checkOutController = Get.put(CheckOutController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkOutController.getAvailableCouponCount();
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Container(
      padding: EdgeInsets.symmetric(vertical: isMobile ? 8.h : 12.h, horizontal: isMobile ? 10.w : 16.w),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(isMobile ? 70.r : 40.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: isMobile ? 6.r : 10.r,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: carbonRewardVouchersCard(
              icon: Icons.wallet,
              title: AppTexts.carbonReward,
              value: AppTexts.carbonReward,
              isMobile: isMobile,
            ),
          ),
          Container(height: isMobile ? 20.h : 30.h, width: 1.w, color: AppColors.buttonColor),
          Expanded(
            child: Obx(() => carbonRewardVouchersCard(
                  icon: Icons.confirmation_num,
                  title: AppTexts.vouchers,
                  value: checkOutController.isCouponCountLoading.value ? AppTexts.loading : checkOutController.couponCountData.value?.count?.toString() ?? "0",
                  isMobile: isMobile,
                )),
          ),
        ],
      ),
    );
  }

  Widget carbonRewardVouchersCard({
    required IconData icon,
    required String title,
    required String value,
    required bool isMobile,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 10.w),
      child: Row(
        children: [
          CircleAvatar(
            radius: isMobile ? 16.r : 20.r,
            backgroundColor: AppColors.grayDarkColor,
            child: Icon(icon, size: isMobile ? 18.sp : 22.sp, color: AppColors.backGroundColor),
          ),
          Spacing.width(isMobile ? 6 : 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText(
                text: title,
                color: AppColors.buttonColor,
                fontSize: isMobile ? AppDimensions.fontSmall - 4 : AppDimensions.fontSmall - 2,
                fontWeight: AppFontWeights.medium,
              ),
              Spacing.height(2),
              CommonText(
                text: value,
                color: AppColors.buttonColor,
                fontSize: isMobile ? AppDimensions.fontSmall - 2 : AppDimensions.fontSmall,
                fontWeight: AppFontWeights.bold,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
