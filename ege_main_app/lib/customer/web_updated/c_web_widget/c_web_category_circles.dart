import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
/// Added 12/09
class CategoryCircles extends StatelessWidget {
  const CategoryCircles({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'name': 'Fresh', 'image': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTMRWEyl7J2b7Voyp5j4Tr2qBKowzMf2NpNShkBgoap7hMUkYQfzmBq7Og283agpoE&s&ec=73068120"},
      {'name': 'Seasonal', 'image': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCaWT_HloWd4YFu_fMH8-SQtgkkGQSbboQkw&s"},
      {'name': 'Leafies', 'image': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ09vq5On3w9N-7uD3hnpb4GblNdj2hKzYKEwcBsWXWdZOpxUvJQ8VbRIL6oHRrQFrf3eg&usqp=CAU"},
      {'name': 'Herbs', 'image': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRNrxITbuy9E-u5Ac4FudtxvwxOq8OEk-iz6w&s"},
      {'name': 'Sprouts', 'image': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDzVPOQlKnDiFi7CA8ZM02X8D-7bsnrKVi8A&s"},
      {'name': 'Fruits', 'image': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigcgugn7K_ow6ZMpaYdhmxki-d7ZsZR1b-w&s"},
      {'name': 'Frozen Veg','image': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQF01yiyO_BbxCpE_w_X1NVIubo37pLcQ7piQ&s"},
      {'name': 'Exotics', 'image': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSECMuUlJtH-GVLcJa-EH045nVDcapDoOUytRD1nyDTWRzltAPDNrXUcMLfkBjRDo0&s&ec=73068120"},
    ];

    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    final row = Row(
      mainAxisAlignment: isMobile ? MainAxisAlignment.start : MainAxisAlignment.spaceEvenly,
      children: categories.map((category) {
        if (isMobile) {
          return Padding(
            padding:EdgeInsets.all(8.0.r),
            child: Column(
              children: [
                Container(
                  height: Get.height * 0.10,
                  width: Get.width * 0.16,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: NetworkImage(category['image'] ?? ""),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                CommonText(
                  text: category['name'] ?? "",
                  fontSize: isMobile ? AppDimensions.fontNenoSmall :AppDimensions.fontNenoSmall + 6.sp,
                  fontWeight: AppFontWeights.bold,
                  color: AppColors.buttonColor,
                ),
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
                  image: NetworkImage(category['image'] ?? ""),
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
                      padding: EdgeInsets.only(bottom: 38.0.h),
                      child: CommonText(
                        text: category['name'] ?? "",
                        fontSize: AppDimensions.fontNenoSmall + 6.sp,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.backGroundColor,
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

    return isMobile ? SingleChildScrollView(scrollDirection: Axis.horizontal, child: row) : Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: categories.map((category) {
        return Container(
          height: Get.height * 0.2175,
          width: Get.width * 0.09,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
              image: NetworkImage(category['image'] ?? ""),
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
                  padding: EdgeInsets.only(bottom: 38.0.h),
                  child: CommonText(
                    text: category['name'] ?? "",
                    fontSize: AppDimensions.fontNenoSmall,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.backGroundColor,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class CategoryCircles1 extends StatelessWidget {
  const CategoryCircles1({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'name': 'Fresh', 'image': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTMRWEyl7J2b7Voyp5j4Tr2qBKowzMf2NpNShkBgoap7hMUkYQfzmBq7Og283agpoE&s&ec=73068120"},
      {'name': 'Seasonal', 'image': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCaWT_HloWd4YFu_fMH8-SQtgkkGQSbboQkw&s"},
      {'name': 'Leafies', 'image': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ09vq5On3w9N-7uD3hnpb4GblNdj2hKzYKEwcBsWXWdZOpxUvJQ8VbRIL6oHRrQFrf3eg&usqp=CAU"},
      {'name': 'Herbs', 'image': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRNrxITbuy9E-u5Ac4FudtxvwxOq8OEk-iz6w&s"},
      {'name': 'Sprouts', 'image': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDzVPOQlKnDiFi7CA8ZM02X8D-7bsnrKVi8A&s"},
      {'name': 'Fruits', 'image': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigcgugn7K_ow6ZMpaYdhmxki-d7ZsZR1b-w&s"},
      {'name': 'Frozen Veg','image': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQF01yiyO_BbxCpE_w_X1NVIubo37pLcQ7piQ&s"},
      {'name': 'Exotics', 'image': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSECMuUlJtH-GVLcJa-EH045nVDcapDoOUytRD1nyDTWRzltAPDNrXUcMLfkBjRDo0&s&ec=73068120"},
    ];

    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    final row = Row(
      mainAxisAlignment: isMobile ? MainAxisAlignment.start : MainAxisAlignment.spaceEvenly,
      children: categories.map((category) {
        if (isMobile) {
          return Padding(
            padding:EdgeInsets.all(8.0.r),
            child: Column(
              children: [
                Container(
                  height: Get.height * 0.10,
                  width: Get.width * 0.16,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: NetworkImage(category['image'] ?? ""),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                CommonText(
                  text: category['name'] ?? "",
                  fontSize: isMobile ? AppDimensions.fontNenoSmall :AppDimensions.fontNenoSmall + 6.sp,
                  fontWeight: AppFontWeights.bold,
                  color: AppColors.buttonColor,
                ),
              ],
            ),
          );
        } else {
          // Desktop/tablet layout: Stack with gradient overlay and text
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Container(
              height: Get.height * 0.2175,
              width: Get.width * 0.09,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: NetworkImage(category['image'] ?? ""),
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
                      padding: EdgeInsets.only(bottom: 38.0.h),
                      child: CommonText(
                        text: category['name'] ?? "",
                        fontSize: AppDimensions.fontNenoSmall + 6.sp,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.backGroundColor,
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

    return isMobile
        ? SingleChildScrollView(scrollDirection: Axis.horizontal, child: row)
        : row;
  }
}
