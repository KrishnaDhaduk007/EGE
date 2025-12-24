import 'package:ege_main_app/customer/controller/category/customer_category_contoller.dart';
import 'package:ege_main_app/customer/widgets/custom_rating_bar.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerMobileSubCategoryDetailsScreen extends StatefulWidget {
  const CustomerMobileSubCategoryDetailsScreen({super.key});

  @override
  CustomerMobileSubCategoryDetailsScreenState createState() => CustomerMobileSubCategoryDetailsScreenState();
}

class CustomerMobileSubCategoryDetailsScreenState extends State<CustomerMobileSubCategoryDetailsScreen> with SingleTickerProviderStateMixin {
  final CustomerCategoryController cCategoryController = Get.put(CustomerCategoryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        showGradient: true,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.close, color: AppColors.buttonColor),
        ),
        title: AppTexts.category,
        actions: [
          getSvgImage(ImagePath.filterImageSvg, color: AppColors.buttonColor),
          Spacing.width(10)
        ],
      ),
      body: Padding(
        padding: AppDimensions.paddingAllMedium,
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Row(
                children: [
                  Container(
                    width: 80.w,
                    color: AppColors.backGroundColor,
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: cCategoryController.categories.length,
                      itemBuilder: (context, index) {
                        return Obx(() {
                          bool isSelected = cCategoryController.selectedIndex.value == index;

                          return InkWell(
                            onTap: () {
                              cCategoryController.selectCategory(index);
                            },
                            child: IntrinsicHeight(
                              child: Row(children: [
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(vertical:AppDimensions.paddingSmall.h),
                                    child: Center(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                            height: Get.width * 0.12,
                                            width: Get.width * 0.12,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              image: DecorationImage(image: NetworkImage(cCategoryController.categories[index].images[0],), fit: BoxFit.cover,),
                                            ),
                                          ),
                                          Spacing.height(6),
                                          CommonText(
                                            text: cCategoryController.categories[index].title,
                                            fontSize: AppDimensions.fontSmall - 4.sp,
                                            fontWeight: cCategoryController.selectedIndex.value == index ? AppFontWeights.black : AppFontWeights.bold,
                                            color: cCategoryController.selectedIndex.value == index ? AppColors.buttonColor : AppColors.blueLightGray,
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  height: double.infinity,
                                  width: isSelected ? 4.w : 1.5.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(topLeft: Radius.circular(10), bottomLeft: Radius.circular(10),),
                                    color: isSelected ? AppColors.darkGreen : AppColors.lightXGray.withOpacity(0.7),
                                  ),
                                ),
                              ]),
                            ),
                          );
                        });
                      },
                    ),
                  )
                ],
              ),
            ),
            Expanded(
              flex: 8,
              child: Obx(() {
                final selectedCategory = cCategoryController.categories[cCategoryController.selectedIndex.value];
                final products = selectedCategory.products ?? [];

                return GridView.builder(
                  itemCount: products.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, crossAxisSpacing: 10.w, mainAxisSpacing: 0.h, childAspectRatio: 0.68),
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return SubCategoryCard(product: product);
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class SubCategoryCard extends StatelessWidget {
  final Map<String, String> product;
  final bool isShowCarbonProduct;
  final bool isMobile;

  SubCategoryCard({
    super.key,
    required this.product,
    this.isShowCarbonProduct = false,
    bool? isMobile,
  }) : isMobile = isMobile ?? GetPlatform.isMobile;

  @override
  Widget build(BuildContext context) {
    final imageHeight = isMobile ? Get.width * 0.3 : Get.height * 0.18;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: AppColors.backGroundColor,
      ),
      child: SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.network(
                    product['image'] ?? "",
                    height: imageHeight,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(top: 0, left: 0, child: _offerTag()),
                Positioned(
                  top: 8.h,
                  right: 8.w,
                  child: InkWell(
                    onTap: () {},
                    child: Icon(Icons.favorite, color: AppColors.pinkMagenta, size: isMobile ? 20.sp : 20.sp,
                    ),
                  ),
                ),
                if (isShowCarbonProduct && !isMobile)
                  Positioned(
                    bottom: isMobile ? 50.h : 60.h,
                    left: 20.w, right: 20.w,
                    child: _lowCarbonBadge(),
                  ),
                Positioned(
                  bottom: 12.h,
                  left: 12.w,
                  right: 12.w,
                  child: _addToBagButton(),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(isMobile ? 4.w : 8.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: CommonText(
                          text: product['name'] ?? "",
                          fontSize: isMobile ? AppDimensions.fontSmall - 2 : AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.extraBold,
                          color: AppColors.buttonColor,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Spacing.width(4),
                      getSvgImage(ImagePath.carbon, color: AppColors.darkGreen),
                      Spacer(),
                      CommonText(
                        text: product['weight'] ?? "",
                        fontSize: isMobile ? AppDimensions.fontSmall - 2 : AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.extraBold,
                        color: AppColors.buttonColor,
                      ),
                    ],
                  ),
                  Spacing.height(isMobile ? 2 : 4),
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 3.h),
                        child: CustomRatingBar(
                          currentRating: 4,
                          onRatingChanged: (rating) {},
                          allowHalfRating: true,
                          size: 14.sp,
                          activeColor: AppColors.darkOrange,
                          isReadOnly: true,
                        ),
                      ),
                      Spacing.width(2),
                      CommonText(
                        text: "4.8",
                        fontSize: isMobile ? AppDimensions.fontSmall - 4 : AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.semiBold,
                        color: AppColors.buttonColor,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                  Spacing.height(isMobile ? 2 : 4),
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            CommonText(
                              text: product['price'] ?? "",
                              fontSize: isMobile ? AppDimensions.fontSmall - 2 : AppDimensions.fontSmall,
                              fontWeight: AppFontWeights.bold,
                              color: AppColors.buttonColor,
                            ),
                            Spacing.width(isMobile ? 0 : 4),
                            Flexible(
                              child: CommonText(
                                text: "${AppTexts.mRP} ${product['mrp'] ?? ""}",
                                fontSize: isMobile ? AppDimensions.fontSmall - 4 : AppDimensions.fontSmall,
                                fontWeight: AppFontWeights.medium,
                                color: AppColors.blueLightGray,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: isMobile ? 4.w : 6.w, vertical: isMobile ? 2.h : 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.blue,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        child: CommonText(
                            text: (product['offer'] ?? "").replaceAll('\n', ' '),
                            fontSize: isMobile ? AppDimensions.fontSmall - 6 : AppDimensions.fontSmall - 2,
                            fontWeight: AppFontWeights.extraBold,
                            color: AppColors.backGroundColor),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _addToBagButton() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.blue,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Center(
        child: CommonText(
          text: AppTexts.addToBag,
          fontSize: isMobile ? 10.sp : AppDimensions.fontNenoSmall,
          fontWeight: AppFontWeights.bold,
          color: AppColors.backGroundColor,
        ),
      ),
    );
  }

  Widget _lowCarbonBadge() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppColors.darkGreen,
        borderRadius: BorderRadius.circular(20.r),
        gradient: const LinearGradient(
          colors: [Color(0xFF009F51), Color(0xFF006031)],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          getSvgImage(ImagePath.carbon,
              color: AppColors.backGroundColor,
              height: isMobile ? 14.h : 18.h,
              width: isMobile ? 14.w : 18.w),
          Spacing.width(2),
          CommonText(
            text: AppTexts.lowCarbonProduct,
            fontSize: isMobile ? 5.sp : AppDimensions.fontSmall - 4,
            fontWeight: AppFontWeights.semiBold,
            color: AppColors.backGroundColor,
          ),
        ],
      ),
    );
  }

  Widget _offerTag() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(12.r),
          topLeft: Radius.circular(12.r),
        ),
        gradient: LinearGradient(
          colors: [Color(0xFF009F51), Color(0xFF006031)],
        ),
      ),
      child: CommonText(
        text: product['offer'] ?? "",
        fontSize: isMobile ? 8.sp : AppDimensions.fontSmall,
        fontWeight: AppFontWeights.extraBold,
        color: AppColors.backGroundColor,
      ),
    );
  }
}
