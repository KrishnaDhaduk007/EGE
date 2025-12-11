import 'package:ege_main_app/customer/controller/category/c_category_contoller.dart';
import 'package:ege_main_app/customer/mobile/screens/category/sub_category_screen.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_banner_ctegories.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CCategoryScreen extends StatefulWidget {
  const CCategoryScreen({super.key});

  @override
  CCategoryScreenState createState() => CCategoryScreenState();
}

class CCategoryScreenState extends State<CCategoryScreen> with SingleTickerProviderStateMixin {
  final CCategoryController controller = Get.put(CCategoryController());

  @override
  void initState() {
    super.initState();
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
        actions: [getSvgImage(ImagePath.more), Spacing.width(10)],
      ),
      body: Padding(
        padding: AppDimensions.paddingAllMedium,
        child: Column(
          children: [
            Padding(
              padding: AppDimensions.paddingAllMedium,
              child: CustomTextField(
                // controller: searchController,
                hintText: AppTexts.searchForArticle,
                fillColor: AppColors.backGroundColor,
                prefixIcon: Icons.search_sharp,
                focusedPrefixIconColor: AppColors.buttonColor,
                focusedBorderColor: AppColors.transparent,
                keyboardType: TextInputType.name,
                onChanged: (value) {},
              ),
            ),
            // Spacing.height(10),
            BannerWithCategoriesSection(
              isShowLeftBanner: true,
              categories: controller.categories,
              onTap: () {
                Get.to(() => CSubCategoryDetailsScreen());
              },
            ),
          ],
        ),
      ),
    );
  }
}
