import 'package:ege_main_app/customer/models/home/get_all_product_model.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Product Model

class ProductCard extends StatefulWidget {
  final GetAllProductModel product;
  final double width;
  final double? height;
  final Function(GetAllProductModel)? onFavoriteToggle;
  final Function(GetAllProductModel)? addToCartToggle;

  const ProductCard({
    super.key,
    required this.product,
    this.width = 160,
    this.height,
    this.onFavoriteToggle,
    this.addToCartToggle,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  void _toggleFavorite() {
    // setState(() {
    //   widget.product.isFavorite = !widget.product.isFavorite;
    // });
    //
    // // Call the callback if provided
    if (widget.onFavoriteToggle != null) {
      widget.onFavoriteToggle!(widget.product);
    }
  }

  void _toggleAddToCart() {
    // setState(() {
    //   widget.product.isFavorite = !widget.product.isFavorite;
    // });
    //
    // // Call the callback if provided
    if (widget.addToCartToggle != null) {
      widget.addToCartToggle!(widget.product);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 185.w,
      height: widget.height,
      margin: EdgeInsets.only(right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 223.h,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              color: Colors.grey[200],
            ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: SizedBox(
                    width: double.infinity,
                    height: double.infinity,
                    child:  widget.product.images!=null && widget.product.images!.isNotEmpty ?
                    getNetworkImage(widget.product.images!.first) :
                    getAssetImage("tomato.png",
                        boxFit: BoxFit.cover),
                  ),
                ),
                // Low Carbon Badge
                if (widget.product.carbonFootprint?.rating != null && widget.product.carbonFootprint!.rating! <= 3)
                  Positioned(
                    top: 15.h,
                    left: 15.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppDimensions.paddingSmall,
                        vertical: AppDimensions.paddingSmall - 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.pinkMagenta,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          getSvgImage("carbon.svg"),
                          Spacing.width(4),
                          CommonText(
                            text: "Low Carbon",
                            fontSize: AppDimensions.fontSmall-2,
                            fontWeight: AppFontWeights.bold,
                            color: AppColors.backGroundColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                Positioned(
                  top: 15.h,
                  right: 10.w,
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: _toggleAddToCart,
                        child: Container(
                          padding:AppDimensions.paddingAllSmall,
                          decoration: BoxDecoration(
                            color: AppColors.buttonColor,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            // widget.product.isFavorite
                            //     ? Icons.favorite
                            //     :
                            Icons.shopping_cart,
                            size: 20.r,
                            color:
                            // widget.product.isFavorite
                            //     ? AppColors.backGroundColor
                            //     :
                            AppColors.backGroundColor,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: _toggleFavorite,
                        child: Container(
                          padding:AppDimensions.paddingAllSmall,
                          decoration: BoxDecoration(
                            color: AppColors.buttonColor,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            // widget.product.isFavorite
                            //     ? Icons.favorite
                            //     :
                            Icons.favorite_border,
                            size: 20.r,
                            color:
                            // widget.product.isFavorite
                            //     ? AppColors.backGroundColor
                            //     :
                            AppColors.backGroundColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Product Details
          Spacing.height(10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(
                text: widget.product.name??"",
                fontSize: AppDimensions.fontMedium,
                fontWeight: AppFontWeights.bold,
              ),
              Spacing.height(4),
              Row(
                children: [
                  CommonText(
                    text: "\$${(widget.product.pricePerKg??0).toStringAsFixed(2)}",
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.bold,
                  ),
                  CommonText(
                    text:
                        "",
                    fontSize: 10.sp,
                    fontWeight: AppFontWeights.medium,
                    color: AppColors.blueLightGray,
                    decoration: TextDecoration.lineThrough,
                  ),
                  Spacer(),
                  CommonText(
                    text: "${(widget.product.pricePerKg??0).toStringAsFixed(2)}kg sold",
                    fontSize: AppDimensions.fontSmall,
                    fontWeight: AppFontWeights.medium,
                    color: AppColors.blueLightGray,
                  ),
                ],
              ),
              Spacing.height(4),
            ],
          ),
        ],
      ),
    );
  }
}
