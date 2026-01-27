import 'package:ege_main_app/customer/models/home/get_all_product_model.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shimmer/shimmer.dart';

import '../mobile/screens/products_detail/products_detail_screen.dart';

class BestSellersWidget extends StatelessWidget {
  final bool isLoading;
  final bool showAll;
  final VoidCallback? onTapSeeAll;
  final List<GetAllProductModel> bestSellersList;
  final int? maxItems;
  final String? searchQuery;

  const BestSellersWidget({
    super.key,
    this.isLoading = false,
    this.showAll = false,
    this.onTapSeeAll,
    this.maxItems = 9,
    required this.bestSellersList,
    this.searchQuery,
  });

  @override
  Widget build(BuildContext context) {
    // Filter best sellers based on search query
    List<GetAllProductModel> filteredBestSellers = bestSellersList;
    if (searchQuery != null && searchQuery!.isNotEmpty) {
      filteredBestSellers = bestSellersList.where((product) {
        final productName = product.name ?? '';
        return productName.toLowerCase().contains(searchQuery!.toLowerCase());
      }).toList();
    }

    // If no results and search is active, return empty SizedBox
    if (filteredBestSellers.isEmpty && searchQuery != null && searchQuery!.isNotEmpty) {
      return SizedBox.shrink();
    }

    return Column(
      children: [
        if (isLoading)
          _buildShimmerLoading()
        else
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CommonText(
                    text: AppTexts.bestSellers,
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.semiBold,
                    color: AppColors.buttonColor,
                  ),
                  if (filteredBestSellers.length > (maxItems ?? 9))
                    GestureDetector(
                      onTap: onTapSeeAll,
                      child: CommonText(
                        text: showAll ? "Show Less" : AppTexts.seeAll,
                        // text: AppTexts.seeAll,
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: AppFontWeights.semiBold,
                        color: AppColors.blueLightGray,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                ],
              ),
              Spacing.height(16),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: showAll ? filteredBestSellers.length : (filteredBestSellers.length > (maxItems ?? 9) ? (maxItems ?? 9) : filteredBestSellers.length),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8.w,
                  mainAxisSpacing: 8.h,
                  childAspectRatio: 0.83,
                ),
                itemBuilder: (context, index) {
                  final bestSellers = filteredBestSellers[index];
                  return GestureDetector(
                    onTap: () {
                      Get.to(()=> ProductDetailScreen(productId: bestSellers.id.toString(),));
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(color: AppColors.lightGray),
                        color: AppColors.blueGrey.withOpacity(0.3),
                      ),
                      padding: EdgeInsets.all(6.w),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 40.h,
                            child: Row(
                              children: [
                                Expanded(
                                  child: _imageBox(
                                    bestSellers.images!.isNotEmpty ? bestSellers.images![0] : 'https://static.vecteezy.com/system/resources/thumbnails/007/746/401/small/add-photo-button-concept-illustration-flat-design-eps10-modern-graphic-element-for-landing-page-empty-state-ui-infographic-icon-vector.jpg',
                                  ),
                                ),
                                Spacing.width(6),
                                Expanded(
                                  child: _imageBox(
                                    bestSellers.images!.length > 1 ? bestSellers.images![1] : 'https://static.vecteezy.com/system/resources/thumbnails/007/746/401/small/add-photo-button-concept-illustration-flat-design-eps10-modern-graphic-element-for-landing-page-empty-state-ui-infographic-icon-vector.jpg',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Spacing.height(4),
                          SizedBox(
                            height: 40.h,
                            child: Row(
                              children: [
                                Expanded(
                                  child: _imageBox(
                                    bestSellers.images!.length > 2 ? bestSellers.images![2] : 'https://static.vecteezy.com/system/resources/thumbnails/007/746/401/small/add-photo-button-concept-illustration-flat-design-eps10-modern-graphic-element-for-landing-page-empty-state-ui-infographic-icon-vector.jpg',
                                  ),
                                ),
                                Spacing.width(6),
                                Expanded(
                                  child: _imageBox(
                                    bestSellers.images!.length > 3 ? bestSellers.images![3] : 'https://static.vecteezy.com/system/resources/thumbnails/007/746/401/small/add-photo-button-concept-illustration-flat-design-eps10-modern-graphic-element-for-landing-page-empty-state-ui-infographic-icon-vector.jpg',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Spacing.height(4),
                          CommonText(
                            text: "${bestSellers.name}",
                            fontSize: 9.sp,
                            fontWeight: AppFontWeights.extraBold,
                            color: AppColors.buttonColor,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Spacing.height(4),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildShimmerLoading() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 5,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 8.w,
          mainAxisSpacing: 8.h,
          childAspectRatio: 0.83,
        ),
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: AppColors.lightGray),
              color: AppColors.backGroundColor,
            ),
            padding: EdgeInsets.all(6.w),
            child: Column(
              children: [
                SizedBox(
                  height: 40.h,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r),
                            color: Colors.grey[300],
                          ),
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r),
                            color: Colors.grey[300],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Spacing.height(4),
                SizedBox(
                  height: 40.h,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r),
                            color: Colors.grey[300],
                          ),
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r),
                            color: Colors.grey[300],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 6.h),
                Container(
                  height: 24.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.r),
                    color: Colors.grey[300],
                  ),
                ),
                Spacing.height(4),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _imageBox(String url) {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: AppColors.blueGrey,
        ),
        child: url.isNotEmpty
            ? ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: getNetworkImage(
                  url,
                  width: double.infinity,
                  height: double.infinity,
                  boxFit: BoxFit.cover,
                ),
              )
            : Container(
                color: Colors.grey[200],
                child: Icon(Icons.image, color: AppColors.blueGrey),
              ),
      ),
    );
  }
}
