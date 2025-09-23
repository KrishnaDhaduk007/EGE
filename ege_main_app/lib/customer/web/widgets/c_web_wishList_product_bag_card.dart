import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// class WishListProductListCard extends StatelessWidget {
//   final List<Map<String, String>> products;
//   final List<int> quantities;
//   final List<bool> favorites;
//   final Function(int) onIncrement;
//   final Function(int) onDecrement;
//   final Function(int) onToggleFavorite;
//   final Function(int) onDelete;
//
//   const WishListProductListCard({
//     super.key,
//     required this.products,
//     required this.quantities,
//     required this.favorites,
//     required this.onIncrement,
//     required this.onDecrement,
//     required this.onToggleFavorite,
//     required this.onDelete,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       return Column(
//         children: List.generate(products.length, (index) {
//           final item = products[index];
//
//           return Padding(
//             padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingMedium - 4),
//             child: Column(
//               children: [
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Image.network(
//                       item['netWorkImage'] ?? '',
//                       width: 64.w,
//                       height: 64.h,
//                       fit: BoxFit.cover,
//                     ),
//                     Spacing.width(16),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               CommonText(
//                                 text: item['name']!,
//                                 fontSize: AppDimensions.fontLarge,
//                                 fontWeight: AppFontWeights.bold,
//                                 color: AppColors.buttonColor,
//                               ),
//                               Spacing.width(4),
//                               getSvgImage(
//                                 "low_carbon_green.svg",
//                                 height: 34.h,
//                                 width: 34.w,
//                                 color: AppColors.greenColor,
//                               ),
//                             ],
//                           ),
//                           Spacing.height(4),
//                           CommonText(
//                             text:  item['quantity'] ?? '',
//                             fontSize: AppDimensions.fontMedium,
//                             color: AppColors.buttonColor,
//                             fontWeight: AppFontWeights.bold,
//                           ),
//
//                           Spacing.height(16),
//                           CommonText(
//                             text: item['price'] ?? '',
//                             fontSize: AppDimensions.fontLarge - 2,
//                             fontWeight: AppFontWeights.bold,
//                             color: AppColors.buttonColor,
//                           ),
//                         ],
//                       ),
//                     ),
//                     Column(
//                       children: [
//                         Row(
//                           children: [
//                             GestureDetector(
//                               onTap: () => onToggleFavorite(index),
//                               child: Container(
//                                 padding: EdgeInsets.all(
//                                     AppDimensions.paddingSmall),
//                                 decoration: BoxDecoration(
//                                   color: AppColors.lightXXGray,
//                                   borderRadius: BorderRadius.circular(10.r),
//                                 ),
//                                 child: Icon(
//                                   favorites[index]
//                                       ? Icons.favorite
//                                       : Icons.favorite_border,
//                                   size: 25.r,
//                                   color: AppColors.buttonColor,
//                                 ),
//                               ),
//                             ),
//                             Spacing.width(8),
//                             InkWell(
//                               onTap: () => onDelete(index),
//                               child: Container(
//                                 padding: EdgeInsets.all(
//                                     AppDimensions.paddingSmall),
//                                 decoration: BoxDecoration(
//                                   color: AppColors.alertRed.withOpacity(0.1),
//                                   borderRadius: BorderRadius.circular(10.r),
//                                 ),
//                                 child: getSvgImage(
//                                   "delete_icon.svg",
//                                   color: AppColors.alertRed,
//                                   height: 34.h,
//                                   width: 34.w,
//                                 ),
//                               ),
//                             ),
//
//                           ],
//                         ),
//                         Spacing.height(12),
//                         Row(
//                           children: [
//                             GestureDetector(
//                               onTap: () => onDecrement(index),
//                               child: Container(
//                                 padding: EdgeInsets.all(
//                                     AppDimensions.paddingSmall - 2),
//                                 decoration: BoxDecoration(
//                                   border:
//                                   Border.all(color: AppColors.lightGray),
//                                   borderRadius: BorderRadius.circular(8.r),
//                                 ),
//                                 child: Icon(
//                                   Icons.remove,
//                                   size: 22.r,
//                                   color: AppColors.blueLightGray,
//                                 ),
//                               ),
//                             ),
//                             Spacing.width(12),
//                             CommonText(
//                               text:   '${quantities[index]}',
//                               fontSize: AppDimensions.fontSmall,
//                               fontWeight: FontWeight.bold,
//                             ),
//                             Spacing.width(12),
//                             GestureDetector(
//                               onTap: () => onIncrement(index),
//                               child: Container(
//                                 padding: EdgeInsets.all(
//                                     AppDimensions.paddingSmall - 2),
//                                 decoration: BoxDecoration(
//                                   border:
//                                   Border.all(color: AppColors.lightGray),
//                                   borderRadius: BorderRadius.circular(8.r),
//                                 ),
//                                 child: Icon(
//                                   Icons.add,
//                                   size: 22.r,
//                                   color: AppColors.buttonColor,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//                 if (index != products.length - 1) ...[
//                   Spacing.height(26),
//                   Divider(height: 1.h, color: AppColors.lightGray),
//                 ],
//               ],
//             ),
//           );
//         }),
//       );
//     },);
//   }
// }

class WishListProductListCard extends StatelessWidget {
  final List<Map<String, String>> products;
  final List<int> quantities;
  final List<bool> favorites;
  final Function(int) onIncrement;
  final Function(int) onDecrement;
  final Function(int) onToggleFavorite;
  final Function(int) onDelete;

  const WishListProductListCard({
    super.key,
    required this.products,
    required this.quantities,
    required this.favorites,
    required this.onIncrement,
    required this.onDecrement,
    required this.onToggleFavorite,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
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
                  Image.network(
                    item['netWorkImage'] ?? '',
                    width: 64.w,
                    height: 64.h,
                    fit: BoxFit.cover,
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
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: AppFontWeights.bold,
                              color: AppColors.buttonColor,
                            ),
                            Spacing.width(4),
                            getSvgImage(
                              "low_carbon_green.svg",
                              height: 34.h,
                              width: 34.w,
                              color: AppColors.greenColor,
                            ),
                          ],
                        ),
                        Spacing.height(4),
                        CommonText(
                          text: item['quantity'] ?? '',
                          fontSize: AppDimensions.fontSmall,
                          color: AppColors.buttonColor,
                          fontWeight: AppFontWeights.bold,
                        ),
                        Spacing.height(16),
                        CommonText(
                          text: item['price'] ?? '',
                          fontSize: AppDimensions.fontMedium - 2,
                          fontWeight: AppFontWeights.bold,
                          color: AppColors.buttonColor,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => onToggleFavorite(index),
                            child: Container(
                              padding:
                              EdgeInsets.all(AppDimensions.paddingSmall),
                              decoration: BoxDecoration(
                                color: AppColors.lightXXGray,
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Obx(() => Icon(
                                favorites[index]
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                size: 25.r,
                                color: AppColors.buttonColor,
                              ) ),
                            ),
                          ),
                          Spacing.width(8),
                          GestureDetector(
                            onTap: () => onDelete(index),
                            child: Container(
                              padding:
                              EdgeInsets.all(AppDimensions.paddingSmall),
                              decoration: BoxDecoration(
                                color: AppColors.alertRed.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: getSvgImage(
                                "delete_icon.svg",
                                color: AppColors.alertRed,
                                height: 34.h,
                                width: 34.w,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Spacing.height(12),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => onDecrement(index),
                            child: Container(
                              padding: EdgeInsets.all(
                                  AppDimensions.paddingSmall - 2),
                              decoration: BoxDecoration(
                                border:
                                Border.all(color: AppColors.lightGray),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Icon(
                                Icons.remove,
                                size: 22.r,
                                color: AppColors.blueLightGray,
                              ),
                            ),
                          ),
                          Spacing.width(12),
                          Obx(() => CommonText(
                            text: '${quantities[index]}',
                            fontSize: AppDimensions.fontSmall,
                            fontWeight: FontWeight.bold,
                          )),
                          Spacing.width(12),
                          GestureDetector(
                            onTap: () => onIncrement(index),
                            child: Container(
                              padding: EdgeInsets.all(
                                  AppDimensions.paddingSmall - 2),
                              decoration: BoxDecoration(
                                border:
                                Border.all(color: AppColors.lightGray),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Icon(
                                Icons.add,
                                size: 22.r,
                                color: AppColors.buttonColor,
                              ),
                            ),
                          ),
                        ],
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
    );
  }
}
