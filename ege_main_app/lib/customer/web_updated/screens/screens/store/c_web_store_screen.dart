import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/cpmmon_filtersSidebar.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c-web_produc_recommendations.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_banner_ctegories.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_category_circles.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_offer_List_view.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_offer_banner_view.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_common_header_widget.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../web/screen/wishlist/c_web_wishlist_bag_screen.dart';


class CWebStoreScreen extends StatefulWidget {
  const CWebStoreScreen({super.key});

  @override
  State<CWebStoreScreen> createState() => _CWebStoreScreenState();
}

class _CWebStoreScreenState extends State<CWebStoreScreen> {
  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonHeaderWidget(
              isTopBanner: true,
              onPressed: (){
                Get.to(CWishlistBagScreen());
              },
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
              child: Column(
                children: [
                  Spacing.height(15),
                  Container(
                    // height: 266,
                    width: Get.width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: AppColors.backGroundColor,
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 35),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText(
                            text: "UPTO 25% OFF",
                            fontSize: AppDimensions.fontMedium,
                            fontWeight: AppFontWeights.medium,
                            color: AppColors.buttonColor,
                          ),
                          Spacing.height(10),
                          CommonText(
                            text: "The bounty of nature to \nyour doorstep",
                            fontSize: AppDimensions.fontLarge,
                            fontWeight: AppFontWeights.bold,
                            color: AppColors.buttonColor,
                          ),
                          Spacing.height(30),
                          Container(
                            height: 42,
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 10.h),
                            decoration: BoxDecoration(
                              color: Colors.amber,
                              borderRadius: BorderRadius.circular(25.r),
                            ),
                            child: Text(
                              "Shop Now →",
                              style: TextStyle(
                                  color: AppColors.buttonColor,
                                  fontSize: 14.sp),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Spacing.height(20),
                  CategoryCircles(),
                  Spacing.height(20),
                  Row(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3,
                        child: ProductFilterWidget(),
                      ),
                      Spacing.width(20),
                      Expanded(
                          flex: 7,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TrendingNowSection(
                                isGridView: true,
                                isCarbonView: true,
                                isHeader: true,
                                titleText: "Buy Fresh Vegetables",
                              ),
                              Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                                // crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(flex: 3,
                                    child: SizedBox(
                                      height: 55,
                                      child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        itemCount: cWebHomeController.pageList.length,
                                        itemBuilder: (context, index) {
                                          final isSelected = index ==
                                              cWebHomeController.selectedIndex.value;
                                          return Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Container(
                                                width: 40,
                                                decoration: BoxDecoration(
                                                    color: isSelected
                                                        ? AppColors.greenColor
                                                        : AppColors.backGroundColor,
                                                    borderRadius:
                                                        BorderRadius.circular(12.r)),
                                                child: Padding(
                                                  padding: const EdgeInsets.all(8.0),
                                                  child: Center(
                                                    child: CommonText(
                                                      fontWeight: AppFontWeights.bold,
                                                      text: cWebHomeController
                                                          .pageList[index]
                                                          .toString(),
                                                      color: isSelected
                                                          ? AppColors.backGroundColor
                                                          : AppColors.blackColor,
                                                    ),
                                                  ),
                                                )),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                  Expanded(flex: 4,child: Icon(Icons.more_horiz)),
                                  Expanded(flex: 4,child: Icon(Icons.arrow_right_alt_outlined))


                                ],
                              ),
                            ],
                          )),
                    ],
                  ),
                  Spacing.height(15),
                  Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
                  Spacing.height(15),
                  CommonWebFooter(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
