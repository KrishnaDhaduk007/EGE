import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c-web_produc_recommendations.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_subscription_pack_section.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_banner_ctegories.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_category_circles.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_offer_List_view.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_offer_banner_view.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_common_header_widget.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class WebUpdatedHomeScreen extends StatefulWidget {
  const WebUpdatedHomeScreen({super.key});

  @override
  State<WebUpdatedHomeScreen> createState() => _WebUpdatedHomeScreenState();
}

class _WebUpdatedHomeScreenState extends State<WebUpdatedHomeScreen> {

  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());
  final SubscriptionController cSubscriptionController = Get.put(SubscriptionController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonHeaderWidget(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Spacing.height(24),
                  CWebOfferBannerView(),
                  Spacing.height(15),
                  CategoryCircles(),
                  Spacing.height(20),
                  TrendingNowSection(),
                  Spacing.height(15),
                  Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
                  Spacing.height(15),
                  BannerWithCategoriesSection(),
                  Spacing.height(15),
                  Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
                  Spacing.height(15),
                  OfferCardsListView(),
                  Spacing.height(35),
                  // ProductRecommendationsView(cWebHomeController: cWebHomeController),
                  Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
                  Spacing.height(15),
                  // SubscriptionPackSection(subscriptionController: cSubscriptionController),
                  Spacing.height(20),
                  Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
                  Spacing.height(20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


}
