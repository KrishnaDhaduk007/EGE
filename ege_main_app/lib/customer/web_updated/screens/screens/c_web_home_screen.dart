import 'package:ege_main_app/customer/web_updated/c_web_widget/c-web_produc_recommendations.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_subscription_pack_section.dart';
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
import 'package:get/get.dart';

import '../../../../utils/constant.dart';
import '../../../controller/subscription/subscription_controller.dart';
import '../../../widgets/common_text.dart';

class WebCustomerHomeScreen extends StatefulWidget {
  const WebCustomerHomeScreen({super.key});

  @override
  State<WebCustomerHomeScreen> createState() => _WebCustomerHomeScreenState();
}

class _WebCustomerHomeScreenState extends State<WebCustomerHomeScreen> {
  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());
  final SubscriptionController subscriptionController =
  Get.put(SubscriptionController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonHeaderWidget(isTopBanner: true),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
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
                    lastRow: false,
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
                    showHeader: true,
                      cWebHomeController: cWebHomeController,showLastWidget: true,
                      onAddToBag: (product) {
                        print("=== Callback received in home screen! ===");
                        print("Product added to bag: ${product['name']}");
                      },
                    ),
                  Spacing.height(15),
                  SubscriptionPackSection(subscriptionController: subscriptionController,showLastWidget: true,buttonName: "Select Products",cardTitle: "Subscribe your \nown list",),
                  Spacing.height(40),
                  CommonText(
                    text:  "Recent View",
                    fontSize: AppDimensions.fontSmall,
                    fontWeight: AppFontWeights.extraBold,
                    color: AppColors.buttonColor,
                  ),
                  ProductRecommendationsView(
                    cWebHomeController: cWebHomeController,showLastWidget: true,),
                  Spacing.height(40),
                  CommonText(
                    text:  "Wishlist Products",
                    fontSize: AppDimensions.fontSmall,
                    fontWeight: AppFontWeights.extraBold,
                    color: AppColors.buttonColor,
                  ),

                  ProductRecommendationsView(
                    cWebHomeController: cWebHomeController,showLastWidget: true,),
                ],
              ),
            ),
            CommonWebFooter(),
          ],
        ),
      ),
    );
  }
}
