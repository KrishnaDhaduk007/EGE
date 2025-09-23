import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/widgets/common_tabs/common_tabs_filter_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';

class ProductRecommendationsView extends StatelessWidget {
  final CWebHomeController cWebHomeController;

  const ProductRecommendationsView(
      {super.key, required this.cWebHomeController});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _recommendationsHeaderBar(),
        Spacing.height(32),
        _recommendationsListView(),
      ],
    );
  }

  Widget _recommendationsHeaderBar() {
    return Row(
      children: [
        Expanded(
          child: Obx(() => CommonTabsFilterBar(
              tabs: cWebHomeController.deliveryHeaderList,
              selectedIndex:
                  cWebHomeController.selectRecommendationsIndex.value,
              onTap: (index) => cWebHomeController.selectItem(index))),
        ),
        // SizedBox(width: Get.width * 0.2),
        Expanded(
          child: Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
        ),
        SizedBox(width: 20.w),
        ArrowButton(icon: Icons.arrow_back_ios_new, color: AppColors.darkGray),
        Spacing.width(10),
        ArrowButton(
            icon: Icons.arrow_forward_ios, color: AppColors.buttonColor),
      ],
    );
  }

  Widget _recommendationsListView() {
    return Obx(() {
      final products = cWebHomeController.products;
      return SizedBox(
        height: Get.height * 0.35,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: products.length + 1,
          itemBuilder: (context, index) {
            if (index == products.length) return ShopNowCard();
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: SizedBox(
                width: Get.width * 0.12,
                child: ProductCard(
                  product: products[index],
                  isShowCarbonProduct: false,
                  isMobile: false,
                ),
              ),
            );
          },
        ),
      );
    });
  }
}
