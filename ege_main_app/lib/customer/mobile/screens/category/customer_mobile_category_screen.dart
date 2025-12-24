import 'package:ege_main_app/customer/controller/category/customer_category_contoller.dart';
import 'package:ege_main_app/customer/controller/home/home_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/category/customer_mobile_sub_category_screen.dart';
import 'package:ege_main_app/customer/states/no_results_widget.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_banner_ctegories.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerMobileCategoryScreen extends StatefulWidget {
  const CustomerMobileCategoryScreen({super.key});

  @override
  CustomerMobileCategoryScreenState createState() => CustomerMobileCategoryScreenState();
}

class CustomerMobileCategoryScreenState extends State<CustomerMobileCategoryScreen> with SingleTickerProviderStateMixin {
  final CustomerCategoryController customerCategoryController = Get.put(CustomerCategoryController());
  final HomeController homeController = Get.put(HomeController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      homeController.getAllCategory();
    });
  }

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
        actions: [getSvgImage(ImagePath.filterImageSvg), Spacing.width(10)],
      ),
      body: Padding(
        padding: AppDimensions.paddingAllMedium,
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomTextField(
                controller: customerCategoryController.searchController,
                hintText: AppTexts.searchForArticle,
                fillColor: AppColors.backGroundColor,
                prefixIcon: Icons.search_sharp,
                focusedPrefixIconColor: AppColors.buttonColor,
                focusedBorderColor: AppColors.pinkMagenta,
                keyboardType: TextInputType.name,
                onChanged: (value) {
                  customerCategoryController.updateSearch(value);
                },
                suffixIconWidget: Obx(() {
                  if (customerCategoryController.searchText.value.isNotEmpty) {
                    return IconButton(
                      icon: Icon(Icons.clear, color: AppColors.buttonColor),
                      onPressed: () {
                        customerCategoryController.clearSearch();
                      },
                    );
                  } else {
                    return SizedBox.shrink();
                  }
                }),
              ),
              Spacing.height(15),
              Obx(() {
                if (homeController.isLoading.value) {
                  return Center(
                    child: SizedBox(height: 60.h, child: CommonLoader()),
                  );
                }

                List<Category> apiCategories = homeController.categoryList.map((categoryModel) {
                  return Category(
                    title: categoryModel.name ?? '-',
                    images: categoryModel.image?.isNotEmpty == true
                        ? categoryModel.image!
                        : [
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                          ],
                  );
                }).toList();

                customerCategoryController.categories.value = apiCategories;

                List<Category> displayCategories = customerCategoryController.searchText.value.isEmpty ? apiCategories : customerCategoryController.filteredCategories;

                if (displayCategories.isEmpty) {
                  return Padding(
                    padding: EdgeInsets.only(top: 40.0.h),
                    child: NoResultsWidget(
                      searchText: customerCategoryController.searchText.value,
                      backgroundColor: AppColors.buttonColor,
                      onTryAnotherKeyword: () {
                        customerCategoryController.clearSearch();
                        FocusScope.of(context).unfocus();
                      },
                    ),
                  );
                }

                return BannerWithCategoriesSection(
                  isShowLeftBanner: true,
                  categories: displayCategories,
                  onTap: () {
                    Get.to(() => CustomerMobileSubCategoryDetailsScreen());
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
