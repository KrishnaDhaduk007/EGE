import 'package:ege_main_app/customer/models/home/get_all_product_model.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RecommendedProductCard extends StatelessWidget {
  final GetAllProductModel product;
  // final RecommendedProduct product;
  final VoidCallback onFavoriteToggle;

  const RecommendedProductCard({
    super.key,
    required this.product,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image and favorite button
        Container(
          height: 180.h,
          // height: 185.h,
          width: double.infinity,
          decoration: BoxDecoration(
            // color: Colors.grey[50],
            // border: Border.all(color: AppColors.blueLightGray),
            borderRadius: BorderRadius.circular(20.2),
          ),
          child: Stack(
            children: [
              // Center(
              //   child: Text(
              //     product.image,
              //     style: TextStyle(fontSize: 70),
              //   ),
              // ),
              ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  child: getAssetImage(
                    "img.png",
                    boxFit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
              ),
              Positioned(
                top: 10.h,
                right: 12.w,
                child: GestureDetector(
                  onTap: onFavoriteToggle,
                  child: Icon(
                    Icons.favorite_border,
                    // product.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color:  AppColors.blueGrey,
                    // color: product.isFavorite ? AppColors.buttonColor : AppColors.blueGrey,
                    size: 25.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
        Spacing.height(6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(
                  text: "${product.name}",
                  fontSize: AppDimensions.fontXMedium-1,
                  fontWeight: AppFontWeights.bold,
                ),
                Spacing.height(5),
                Row(
                  children: [
                    CommonText(
                      text: '\$${product.pricePerKg}',
                      // text: '\$${product.price.toStringAsFixed(2)} ${product.unit}',
                      fontSize: AppDimensions.fontSmall-1,
                      fontWeight: AppFontWeights.bold,
                    ),
                    Spacer(),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 16.sp,
                        ),
                        Spacing.width(4),
                        CommonText(
                          text: product.averageRating.toString(),
                          // text: product.rating.toString(),
                          fontSize: AppDimensions.fontSmall-1,
                          color: AppColors.blueLightGray,
                        )
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class RecommendedProduct {
  final String name;
  final double price;
  final String unit;
  final double rating;
  final String image;
  bool isFavorite;

  RecommendedProduct({
    required this.name,
    required this.price,
    required this.unit,
    required this.rating,
    required this.image,
    required this.isFavorite,
  });
}
