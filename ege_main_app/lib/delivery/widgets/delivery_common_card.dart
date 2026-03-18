import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeliverOrderCard extends StatelessWidget {
  final String orderName;
  final String status;
  final String productName;
  final String imageUrl;
  final int quantity;
  final dynamic totalPrice;
  final VoidCallback onPayNow;
  final bool isMoreItems;
  final int moreItemsCount;
  final bool isCarbonShowImage;
  final String buttonText;
  final double? distance;

  const DeliverOrderCard({
    super.key,
    required this.orderName,
    required this.status,
    required this.productName,
    required this.imageUrl,
    required this.quantity,
    required this.totalPrice,
    required this.onPayNow,
     this.isMoreItems = false,
     this.moreItemsCount = 0,
     this.isCarbonShowImage = false,
    this.buttonText = AppTexts.checkOrder,
    this.distance,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: double.infinity),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal:10.w,vertical: 8.h),
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.lightGray),
          color: AppColors.backGroundColor,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 65.w,
                  height: 75.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: AppColors.lightGray,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: imageUrl.isEmpty
                        ? Container(
                            color: AppColors.lightGray,
                            child: Icon(
                              Icons.image_outlined,
                              size: 32.sp,
                              color: AppColors.blueLightGray,
                            ),
                          )
                        : Image.network(
                            imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: AppColors.lightGray,
                                child: Icon(
                                  Icons.broken_image_outlined,
                                  size: 32.sp,
                                  color: AppColors.blueLightGray,
                                ),
                              );
                            },
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Container(
                                color: AppColors.lightGray,
                                child: Center(
                                  child: CircularProgressIndicator(
                                    value: loadingProgress.expectedTotalBytes != null
                                        ? loadingProgress.cumulativeBytesLoaded /
                                            loadingProgress.expectedTotalBytes!
                                        : null,
                                    strokeWidth: 2,
                                    color: AppColors.pinkMagenta,
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ),
                Spacing.width(16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CommonText(
                            text: productName,
                            fontSize: AppDimensions.fontMedium,
                            fontWeight: AppFontWeights.bold,
                            color: AppColors.buttonColor,
                          ),
                          Spacing.width(5),
                          isCarbonShowImage ? getSvgImage("carbon.svg", color: AppColors.pinkMagenta,height: 18.h,width: 18.w) : SizedBox.shrink(),
                        ],
                      ),
                      Spacing.height(4),
                      CommonText(
                        text: '${AppTexts.quantity}: $quantity${AppTexts.kgCap}',
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.buttonColor,
                      ),
                      Spacing.height(5),
                      Row(
                        children: [
                          CommonText(
                            text: AppTexts.totalDistance,
                            fontSize: AppDimensions.fontSmall,
                            fontWeight: AppFontWeights.medium,
                            color: AppColors.buttonColor,
                          ),
                          distance == null ? CommonLoader(strokeWidth: 1.3.w,size: 10) : CommonText(
                          // distance == 0.0 ? CommonLoader(strokeWidth: 1.3.w,size: 10) : CommonText(
                            text: '${(distance ?? 0.0).toStringAsFixed(1)}km',
                            fontSize: AppDimensions.fontSmall,
                            fontWeight: AppFontWeights.extraBold,
                            color: AppColors.buttonColor,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Spacing.height(16),
            isMoreItems ? Column(
              children: [
                Spacing.height(5),
                Divider(color: AppColors.lightGray),
                Spacing.height(8),
                Row(
                  children: [
                    CommonText(
                      text: '$moreItemsCount ${AppTexts.moreItem}',
                      fontSize: AppDimensions.fontSmall,
                      fontWeight: AppFontWeights.medium,
                      color: AppColors.buttonColor,
                    ),
                    Spacer(),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 12.sp,
                      color: AppColors.buttonColor,
                    ),
                  ],
                ),
                Spacing.height(8),
                Divider(color: AppColors.lightGray),
              ],
            )
            : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: AppTexts.earningOnOrder,
                      fontSize: 12.sp,
                      color: AppColors.blueLightGray,
                    ),
                    Spacing.height(5),
                    CommonText(
                      text: '₹${totalPrice.toStringAsFixed(2)}',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ],
                ),
                CommonButton(
                  text: buttonText,
                  backgroundColor: AppColors.pinkMagenta,
                  height: 48.h,
                  fontSize: AppDimensions.fontSmall,
                  onPressed: onPayNow,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
