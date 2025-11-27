import 'package:ege_main_app/customer/controller/home/home_controller.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';

class CategoryCircles extends StatelessWidget {
  const CategoryCircles({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.put(HomeController());

    Future.microtask(() => homeController.getAllCategory());

    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Obx(() {
      if (homeController.isLoading.value) {
        return CommonLoader();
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
              child: Column(
                children: [
                  Container(
                    height: Get.height * 0.10,
                    width: Get.width * 0.16,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: category.image != null && category.image!.isNotEmpty ? NetworkImage(category.image ?? "") : NetworkImage("https://tse4.mm.bing.net/th/id/OIP.Atg1_LSKTnBVUMkI83XUGAHaGI?pid=Api&P=0&h=180"),
                        fit: BoxFit.cover,
                        onError: (exception, stackTrace) {
                          // Fallback to static image on error
                        },
                      ),
                    ),
                  ),
                  CommonText(text: category.name ?? "", fontSize: isMobile ? AppDimensions.fontNenoSmall : AppDimensions.fontNenoSmall + 6.sp, fontWeight: AppFontWeights.bold, color: AppColors.buttonColor),
                ],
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
                    image: category.image != null && category.image!.isNotEmpty ? NetworkImage(category.image ?? "") : NetworkImage("https://tse4.mm.bing.net/th/id/OIP.Atg1_LSKTnBVUMkI83XUGAHaGI?pid=Api&P=0&h=180"), // <-- from API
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
}
