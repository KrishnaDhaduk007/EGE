import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../models/home/get_all_product_model.dart';

class BannerWithCategoriesSection extends StatelessWidget {
  final bool isShowLeftBanner;
  final void Function()? onTap;
  final List<Category> categories;
  final List<GetAllProductModel>? products;

  BannerWithCategoriesSection({
    super.key,
    this.isShowLeftBanner = false,
    this.onTap,
    List<Category>? categories,
    this.products,
  }) : categories = categories ?? (products != null ? _convertProductsToCategories(products) : _defaultCategories);

  static List<Category> _convertProductsToCategories(List<GetAllProductModel> products) {
    return products.take(10).map((product) {
      List<String> productImages = [];
      
      if (product.images != null && product.images!.isNotEmpty) {
        for (int i = 0; i < product.images!.length && i < 4; i++) {
          productImages.add(product.images![i]);
        }
      }
      while (productImages.length < 4) {
        productImages.add('');
      }
      return Category(
        title: product.name ?? 'Product',
        images: productImages,
        items: [{'product': product}],
      );
    }).toList();
  }

  static final List<Category> _defaultCategories = [];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (ctx, constraints) {
        final isMobile = constraints.maxWidth <= 600;
        final isTablet = constraints.maxWidth > 600 && constraints.maxWidth <= 1024;
        final isDesktop = constraints.maxWidth > 1024;
       double width= MediaQuery.of(context).size.width;
        double height = MediaQuery.of(context).size.height;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isShowLeftBanner && !isMobile)
              Expanded(
                flex: isDesktop ? 1 : 2,
                child: Container(
                  height:MediaQuery.of(context).size.height/2,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26.r),
                    color: AppColors.darkGreen,
                  ),
                  padding: EdgeInsets.all(isMobile ? 12.w : 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Spacing.height(isMobile ? 12 : 20),
                      CommonText(
                        text: "Best sales of the\n week",
                        fontSize: 26.sp ,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.backGroundColor,
                        textAlign: TextAlign.center,
                      ),
                      Spacing.height(8),
                      CommonText(
                        text:
                        "Fresh vegetables are an essential component of a healthy and\n wholesome diet.",
                        fontSize:  8.sp,
                        fontWeight: AppFontWeights.semiBold,
                        color: AppColors.backGroundColor,
                        textAlign: TextAlign.center,
                      ),
                      Spacing.height(isMobile ? 10 : 16),
                      Row(mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xffFED700),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30.r),
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: isMobile ? 12.w : 16.w,
                                vertical: isMobile ? 12.h : 15.h,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CommonText(
                                  text: "Shop Now",
                                  fontSize: isMobile ? 10.sp : 16.sp,
                                  color: AppColors.buttonColor,
                                  fontWeight: AppFontWeights.semiBold,
                                ),
                                SizedBox(width: 4.w),
                                Icon(
                                  Icons.arrow_forward,
                                  size: isMobile ? 12.sp : 16.sp,
                                  color: AppColors.buttonColor,
                                ),
                              ],
                            ),
                          ),
                          Spacing.width(40),
                          Padding(
                            padding: const EdgeInsets.only(top: 30),
                            child: Container(
                              width: width /12,
                              height:  height /12,
                              decoration: BoxDecoration(
                                color:  AppColors.red,
                                shape: BoxShape.circle,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CommonText(text:"Save Upto",
                                      fontSize: width /250,
                                      color: AppColors.backGroundColor,
                                      fontWeight: AppFontWeights.medium),
                                  CommonText(text:"50%\nOFF",
                                      fontSize:  width /220,
                                      color: AppColors.backGroundColor,
                                      fontWeight: AppFontWeights.bold),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            if (!isMobile) Spacing.width(16),
            Expanded(
              flex: isDesktop ? 2 : 3,
              child: Column(
                children: [
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: categories.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isDesktop
                          ? 5 : isTablet
                          ? 4 : 3,
                      crossAxisSpacing: isMobile ? 8.w : 12.w,
                      mainAxisSpacing: isMobile ? 8.h : 12.h,
                      childAspectRatio: isDesktop ? 0.8 : isTablet ? 0.9 : 0.85,
                    ),
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      return GestureDetector(
                        onTap: onTap,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(color: AppColors.lightGray),
                            color:AppColors.blueGrey.withOpacity(0.3),
                          ),
                          padding: EdgeInsets.all(isMobile ? 6.w : 8.w),
                          child: Column(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Row(
                                  children: [
                                    Expanded(child: _imageBox(category.images.length > 0 ? category.images[0] : '')),
                                    SizedBox(width: 4.w),
                                    Expanded(child: _imageBox(category.images.length > 1 ? category.images[1] : '')),
                                  ],
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Expanded(
                                flex: 2,
                                child: Row(
                                  children: [
                                    Expanded(child: _imageBox(category.images.length > 2 ? category.images[2] : '')),
                                    SizedBox(width: 4.w),
                                    Expanded(child: _imageBox(category.images.length > 3 ? category.images[3] : '')),
                                  ],
                                ),
                              ),
                              SizedBox(height: 6.h),
                              CommonText(
                                text: category.title,
                                fontSize: isMobile ? 10.sp : 12.sp,
                                fontWeight: AppFontWeights.extraBold,
                                color: AppColors.buttonColor,
                                textAlign: TextAlign.center,
                                overflow: isMobile ? TextOverflow.visible : TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 4.h),
                              if(!isMobile)
                              ElevatedButton.icon(
                                onPressed: () {
                                  // Navigate to product detail if product data is available
                                  if (category.items.isNotEmpty && category.items.first['product'] != null) {
                                    final product = category.items.first['product'] as GetAllProductModel;
                                    // Get.to(() => ProductDetailScreen(productId: product.id.toString()));
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.blue,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30.r),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: isMobile ? 8.w : 12.w,
                                    vertical: isMobile ? 4.h : 6.h,
                                  ),
                                ),
                                label: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CommonText(
                                      text: "Check Now",
                                      fontSize: isMobile ? 9.sp : 11.sp,
                                      color: AppColors.backGroundColor,
                                      fontWeight: AppFontWeights.medium,
                                    ),
                                    SizedBox(width: 4.w),
                                    Icon(Icons.arrow_forward,
                                        size: isMobile ? 12.sp : 14.sp,
                                        color: AppColors.backGroundColor),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),

                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _imageBox(String url) {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          color: AppColors.blueGrey,
        ),
        child: url.isNotEmpty
            ? ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: Image.network(
                  url,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[200],
                      child: Icon(Icons.image, color: AppColors.blueGrey),
                    );
                  },
                ),
              )
            : Container(
                color: Colors.grey[200],
                child: Icon(Icons.image, color:AppColors.blueGrey)
              ),
      ),
    );
  }
}

class Category {
  final String title;
  final List<String> images;
  final List<Map<String, dynamic>> items;
  final List<Map<String, String>>? products;

  Category({required this.title, required this.images, this.items = const [],this.products,
  });
}

