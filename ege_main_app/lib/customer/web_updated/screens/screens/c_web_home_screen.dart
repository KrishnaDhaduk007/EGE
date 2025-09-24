import 'package:ege_main_app/customer/web_updated/c_web_widget/c-web_produc_recommendations.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_banner_ctegories.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_category_circles.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_offer_List_view.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_offer_banner_view.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_common_header_widget.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            end: Alignment.bottomCenter,
            colors: [
              AppColors.pinkMagenta,
              AppColors.pinkMagenta.withOpacity(0.2),
              AppColors.pinkMagenta,
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonHeaderWidget(isTopBanner: true),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
                child: Column(
                  children: [
                    Spacing.height(24),
                    CWebOfferBannerView(),
                    Spacing.height(15),
                    CategoryCircles(),
                    Spacing.height(20),
                    TrendingNowSection(
                      isGridView: true,
                      isCarbonView: true,
                      isHeader: true,
                      titleText: "Trending right now",
                    ),
                    Spacing.height(15),
                    Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
                    Spacing.height(15),
                    BannerWithCategoriesSection(),
                    Spacing.height(15),
                    Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
                    Spacing.height(15),
                    OfferCardsListView(),
                    Spacing.height(35),
                    ProductRecommendationsView(
                        cWebHomeController: cWebHomeController),
                    Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
                    Spacing.height(15),
                  ],
                ),
              ),
              CommonWebFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
