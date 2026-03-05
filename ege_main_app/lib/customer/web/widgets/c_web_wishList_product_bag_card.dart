import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/common_button_widget.dart';

class WishListProductListCard extends StatelessWidget {
  final List<Map<String, String>> products;
  final List<int> quantities;
  final List<bool> favorites;
  final Function(int) onQuantityIncrement;
  final Function(int) onQuantityDecrement;
  final Function(int) onFavoriteToWishlist;
  final Function(int) onDeleteToWishlist;
  final double? height;
  final bool? isShow;

  const WishListProductListCard({
    super.key,
    required this.products,
    required this.quantities,
    required this.favorites,
    required this.onQuantityIncrement,
    required this.onQuantityDecrement,
    required this.onFavoriteToWishlist,
    required this.onDeleteToWishlist,
    this.height,
    this.isShow,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 1100,
      child: SingleChildScrollView(
        child: Column(
          children: List.generate(products.length, (index) {
            final item = products[index];
            return Padding(
              padding: EdgeInsets.symmetric(
                  vertical: AppDimensions.paddingMedium - 4),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20.r),
                        child: SizedBox(
                          width: 74.w,
                          height: 130.h,
                          child: Image.network(
                            item['netWorkImage'] ??
                                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                            fit: BoxFit.fill,
                            errorBuilder: (context, error, stackTrace) {
                              return Image.network(
                                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                                  fit: BoxFit.fill);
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
                                    text: item['name']!,
                                    fontSize: AppDimensions.fontLarge,
                                    fontWeight: AppFontWeights.bold,
                                    color: AppColors.buttonColor),
                                Spacing.width(4),
                                getSvgImage(ImagePath.lowCarbonGreenSvg,
                                    height: 34.h,
                                    width: 34.w,
                                    color: AppColors.greenColor),
                              ],
                            ),
                            Spacing.height(4),
                            CommonText(
                                text: item['quantity'] ?? '',
                                fontSize: AppDimensions.fontMedium,
                                color: AppColors.buttonColor,
                                fontWeight: AppFontWeights.bold),
                            Spacing.height(16),
                            CommonText(
                                text: item['price'] ?? '',
                                fontSize: AppDimensions.fontLarge - 2,
                                fontWeight: AppFontWeights.bold,
                                color: AppColors.buttonColor),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () => onFavoriteToWishlist(index),
                                child: Container(
                                  padding: EdgeInsets.all(
                                      AppDimensions.paddingSmall),
                                  decoration: BoxDecoration(
                                      color: AppColors.lightXXGray,
                                      borderRadius:
                                          BorderRadius.circular(10.r)),
                                  child: Icon(
                                      favorites[index]
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      size: 25.r,
                                      color: AppColors.buttonColor),
                                ),
                              ),
                              if (!(isShow ?? false))
                              Spacing.width(8),
                              if (!(isShow ?? false))
                              GestureDetector(
                                onTap: () => onDeleteToWishlist(index),
                                child: Container(
                                  padding: EdgeInsets.all(
                                      AppDimensions.paddingSmall),
                                  decoration: BoxDecoration(
                                      color:
                                          AppColors.alertRed.withOpacity(0.1),
                                      borderRadius:
                                          BorderRadius.circular(10.r)),
                                  child: getSvgImage(ImagePath.deleteIconSvg,
                                      color: AppColors.alertRed,
                                      height: 34.h,
                                      width: 34.w),
                                ),
                              ),
                            ],
                          ),
                          Spacing.height(12),
                          if (!(isShow ?? false))
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () => onQuantityDecrement(index),
                                  child: Container(
                                    padding: EdgeInsets.all(
                                        AppDimensions.paddingSmall - 2),
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: AppColors.lightGray),
                                        borderRadius:
                                            BorderRadius.circular(8.r)),
                                    child: Icon(Icons.remove,
                                        size: 22.r,
                                        color: AppColors.blueLightGray),
                                  ),
                                ),
                                Spacing.width(12),
                                CommonText(
                                    text: '${quantities[index]}',
                                    fontSize: AppDimensions.fontSmall,
                                    fontWeight: FontWeight.bold),
                                Spacing.width(12),
                                GestureDetector(
                                  onTap: () => onQuantityIncrement(index),
                                  child: Container(
                                    padding: EdgeInsets.all(
                                        AppDimensions.paddingSmall - 2),
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: AppColors.lightGray),
                                        borderRadius:
                                            BorderRadius.circular(8.r)),
                                    child: Icon(Icons.add,
                                        size: 22.r,
                                        color: AppColors.buttonColor),
                                  ),
                                ),
                              ],
                            ),
                          if ((isShow ?? false))
                            Spacing.height(50),
                          if ((isShow ?? false))
                            CommonButton(
                              width: 140,
                              height: 40,
                              backgroundColor: AppColors.darkGreen,
                              text: "Check Product",
                              fontSize: 10,
                              rightIcon: Padding(
                                padding: const EdgeInsets.only(left: 25),
                                child: Icon(Icons.arrow_right_alt_outlined,color: AppColors.backGroundColor,),
                              ),
                              onPressed: () {},
                            ),
                        ],
                      ),
                    ],
                  ),
                  if (index != products.length - 1) ...[
                    Spacing.height(26),
                    Divider(height: 1.h, color: AppColors.lightGray),
                  ],
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
