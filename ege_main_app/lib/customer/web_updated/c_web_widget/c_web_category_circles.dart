import 'package:ege_main_app/customer/controller/home/home_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/category/customer_mobile_category_screen.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:shimmer/shimmer.dart';

class CategoryCircles extends StatelessWidget {
  const CategoryCircles({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.put(HomeController());
    final CWebHomeController cWebHomeController = Get.find<CWebHomeController>();

    Future.microtask(() => homeController.getAllCategory());

    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Obx(() {
      if (homeController.isLoading.value) {
        if (isMobile) {
          return _buildMobileCategoryShimmer();
        } else {
          return CommonLoader();
        }
      }

      final categories = homeController.categoryList;

      if (categories.isEmpty) {
        return const NoDataFound(message: AppTexts.noCategoriesFound);
      }

      final row = Row(
        mainAxisAlignment: isMobile ? MainAxisAlignment.start : MainAxisAlignment.spaceEvenly,
        children: categories.map((category) {
          if (isMobile) {
            return Padding(
              padding: EdgeInsets.all(8.0.r),
              child: InkWell(
                onTap: isMobile ? () {
                  Get.to(() => CustomerMobileCategoryScreen());
                } : null,
                child: Column(
                  children: [
                    Container(
                      height: Get.height * 0.10,
                      width: Get.width * 0.16,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: category.image != null && category.image!.isNotEmpty ? NetworkImage(category.image!.first)
                              : NetworkImage("https://static.vecteezy.com/system/resources/thumbnails/007/746/401/small/add-photo-button-concept-illustration-flat-design-eps10-modern-graphic-element-for-landing-page-empty-state-ui-infographic-icon-vector.jpg"),
                          fit: BoxFit.cover,
                          onError: (exception, stackTrace) {},
                        ),
                      ),
                    ),
                    CommonText(text: category.name ?? "", fontSize: isMobile ? AppDimensions.fontNenoSmall : AppDimensions.fontNenoSmall + 6.sp, fontWeight: AppFontWeights.bold, color: AppColors.buttonColor),
                  ],
                ),
              ),
            );
          } else {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Container(
                height: Get.height * 0.2175,
                width: Get.width * 0.09,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: category.image != null && category.image!.isNotEmpty
                        ? NetworkImage(category.image!.first)
                        : NetworkImage("https://static.vecteezy.com/system/resources/thumbnails/007/746/401/small/add-photo-button-concept-illustration-flat-design-eps10-modern-graphic-element-for-landing-page-empty-state-ui-infographic-icon-vector.jpg"),
                    fit: BoxFit.cover
                  ),
                ),
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColors.transparent,
                            AppColors.transparent,
                            Colors.black.withOpacity(0.6),
                            Colors.black,
                          ],
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 40.0.h, left: 8.0.w, right: 8.0.w),
                        child: CommonText(
                          text: category.name ?? "",
                          fontSize: AppDimensions.fontNenoSmall,
                          fontWeight: AppFontWeights.bold,
                          color: AppColors.backGroundColor,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
        }).toList(),
      );

      return SingleChildScrollView(scrollDirection: Axis.horizontal, child: row);
    });
  }

  Widget _buildMobileCategoryShimmer() {
    return SizedBox(
      height: Get.height * 0.15,
      child: Shimmer.fromColors(
        baseColor: Colors.grey[200]!,
        highlightColor: Colors.grey[300]!,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(6, (index) => Padding(
              padding: EdgeInsets.all(8.0.r),
              child: Column(
                children: [
                  Container(
                    height: Get.height * 0.10,
                    width: Get.width * 0.16,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color:AppColors.backGroundColor,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Container(
                    width: 50.w,
                    height: 12.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.r),
                      color: AppColors.backGroundColor,
                    ),
                  ),
                ],
              ),
            )),
          ),
        ),
      ),
    );
  }
}
