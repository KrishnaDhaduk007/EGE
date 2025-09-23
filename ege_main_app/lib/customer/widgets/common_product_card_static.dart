import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Product Model
class ProductStatic {
  final String name;
  final double price;
  final double originalPrice;
  final String quantitySold;
  final String imageUrl;
  final bool isLowCarbon;
  final bool isNetworkImage;
  bool isFavorite;


  ProductStatic({
    required this.name,
    required this.price,
    required this.originalPrice,
    required this.quantitySold,
    required this.imageUrl,
    this.isLowCarbon = false,
    this.isNetworkImage = false,
    this.isFavorite = false,
  });
}

class ProductCardStatic extends StatefulWidget {
  final ProductStatic product;
  final double width;
  final double? height;
  final Function(ProductStatic)? onFavoriteToggle;

  const ProductCardStatic({
    super.key,
    required this.product,
    this.width = 160,
    this.height,
    this.onFavoriteToggle,
  });

  @override
  State<ProductCardStatic> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCardStatic> {
  void _toggleFavorite() {
    setState(() {
      widget.product.isFavorite = !widget.product.isFavorite;
    });

    // Call the callback if provided
    if (widget.onFavoriteToggle != null) {
      widget.onFavoriteToggle!(widget.product);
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
          // Image Container with Badge
          Container(
            height: 223.h,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              color: Colors.grey[200],
            ),
            child: Stack(
              children: [
                // Product Image (placeholder)
                ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    child: getAssetImage(widget.product.imageUrl, boxFit: BoxFit.cover),
                  ),
                ),
                // Low Carbon Badge
                if (widget.product.isLowCarbon)
                  Positioned(
                    top: 15.h,
                    left: 15.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: AppColors.pinkMagenta,//Colors.green,
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          getSvgImage("carbon.svg"),
                          SizedBox(width: 4),
                          Text(
                            "Low Carbon",
                            style: TextStyle(
                              color:AppColors.backGroundColor,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                // Heart Icon
                // Positioned(
                //   top: 15.h,
                //   right: 10.w,
                //   child: Icon(
                //     Icons.favorite_border,
                //     size: 20,
                //     color: Colors.grey[600],
                //   ),
                // ),
                Positioned(
                  top: 15.h,
                  right: 10.w,
                  child: GestureDetector(
                    onTap: _toggleFavorite,
                    child: Icon(
                      widget.product.isFavorite ? Icons.favorite : Icons.favorite_border,
                      size: 20,
                      color: widget.product.isFavorite ? AppColors.buttonColor : AppColors.blueLightGray,
                    ),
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
                text: widget.product.name,
                fontSize: AppDimensions.fontMedium,
                fontWeight: AppFontWeights.bold,
              ),
              Spacing.height(4),
              Row(
                children: [
                  CommonText(
                    text: "\$${widget.product.price.toStringAsFixed(2)}",
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.bold,
                  ),
                  CommonText(
                    text: "\$${widget.product.originalPrice.toStringAsFixed(2)}",
                    fontSize: 10.sp,
                    fontWeight: AppFontWeights.medium,
                    color: AppColors.blueLightGray,
                    decoration: TextDecoration.lineThrough,
                  ),
                  Spacer(),
                  CommonText(
                    text: widget.product.quantitySold,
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
