import 'package:ege_main_app/customer/controller/home/home_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/category/customer_mobile_category_screen.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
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

    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;
    final isMobile = w < 600;
    final isTablet = w >= 600 && w < 1024;

    return Obx(() {
      if (homeController.isLoading.value) {
        return isMobile ? _buildMobileCategoryShimmer(w, h) : const CommonLoader();
      }

      final categories = homeController.categoryList;

      if (categories.isEmpty) {
        return const NoDataFound(message: AppTexts.noCategoriesFound);
      }

      if (isMobile) {
        return SizedBox(
          height: h * 0.16,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (context, i) {
              final category = categories[i];
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: () => Get.to(() => CustomerMobileCategoryScreen()),
                  child: Column(
                    children: [
                      Container(
                        height: h * 0.10,
                        width: w * 0.16,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: category.image != null && category.image!.isNotEmpty
                                ? NetworkImage(category.image!.first)
                                : NetworkImage("https://static.vecteezy.com/system/resources/thumbnails/007/746/401/small/add-photo-button-concept-illustration-flat-design-eps10-modern-graphic-element-for-landing-page-empty-state-ui-infographic-icon-vector.jpg"),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      SizedBox(
                        width: w * 0.16,
                        child: CommonText(
                          text: category.name ?? "",
                          fontSize: AppDimensions.fontNenoSmall,
                          fontWeight: AppFontWeights.bold,
                          color: AppColors.buttonColor,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }

      // Tablet / Desktop
      final circleSize = isTablet ? w * 0.12 : w * 0.09;
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: categories.map((category) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: isTablet ? 6 : 8),
              child: Container(
                height: circleSize,
                width: circleSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: category.image != null && category.image!.isNotEmpty
                        ? NetworkImage(category.image!.first)
                        : NetworkImage("https://static.vecteezy.com/system/resources/thumbnails/007/746/401/small/add-photo-button-concept-illustration-flat-design-eps10-modern-graphic-element-for-landing-page-empty-state-ui-infographic-icon-vector.jpg"),
                    fit: BoxFit.cover,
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
                        padding: EdgeInsets.only(bottom: circleSize * 0.18, left: 6, right: 6),
                        child: CommonText(
                          text: category.name ?? "",
                          fontSize: isTablet ? 10 : AppDimensions.fontNenoSmall,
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
          }).toList(),
        ),
      );
    });
  }

  Widget _buildMobileCategoryShimmer(double w, double h) {
    return SizedBox(
      height: h * 0.16,
      child: Shimmer.fromColors(
        baseColor: Colors.grey[200]!,
        highlightColor: Colors.grey[300]!,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(6, (index) => Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Container(
                    height: h * 0.10,
                    width: w * 0.16,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: 50,
                    height: 12,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: Colors.white,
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