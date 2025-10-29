import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/order_detail_invoice_screen.dart';
import 'package:ege_main_app/customer/web/screen/wishlist/c_web_wishlist_screen.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/controller/my_order/my_order_controller.dart';
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/common_web_appbar.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_wishList_product_bag_card.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';

import '../../../web_updated/c_web_widget/c_web_common_header_widget.dart';
import '../../../web_updated/c_web_widget/c_web_trending_now_section.dart';

class CWebMyOrderDetailsScreen extends StatefulWidget {
  const CWebMyOrderDetailsScreen({super.key});

  @override
  State<CWebMyOrderDetailsScreen> createState() => _CWebMyOrderDetailsScreenState();
}

class _CWebMyOrderDetailsScreenState extends State<CWebMyOrderDetailsScreen> {
  final MyOrderController myOrderController = Get.put(MyOrderController());
  final ProductSearchController searchController = Get.put(ProductSearchController());
  final WishListController wishListController = Get.put(WishListController());

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTabletOrMobile = constraints.maxWidth < 900;

        return Scaffold(
          backgroundColor: AppColors.backGroundColor,
          body: SingleChildScrollView(
            // padding: AppDimensions.paddingAllMedium,
            child: Center(
              child: Column(
                children: [
                  CommonHeaderWidget(isTopBanner: true,
                  onPressed: (){
                    Get.to(CWebWishlistScreen());
                  },
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonText(
                          text: "Order Detail",
                          fontSize: AppDimensions.fontXLarge26,
                          fontWeight: AppFontWeights.bold,
                          color: AppColors.buttonColor,
                        ),
                        Spacing.height(50),
                        isTabletOrMobile
                            ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLeftSection(),
                            Spacing.height(24),
                            _buildRightSection(),
                          ],
                        )
                            : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _buildLeftSection()),
                            Spacing.width(50),
                            Expanded(child: _buildRightSection()),
                          ],
                        ),
                        Spacing.height(90),
                        TrendingNowSection(
                          titleText: "Recommended Products",
                          isGridView: true,
                          isCarbonView: false,
                        ),
                        Spacing.height(90),
                        if (!isTabletOrMobile) Padding(
                          padding: EdgeInsets.only( left:  Get.width * 0.05,right: Get.width * 0.05,bottom: Get.width * 0.01),
                          child: CommonWebFooter(padding: EdgeInsets.zero),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLeftSection() {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(18.r),
          decoration: BoxDecoration(
            color: AppColors.lightXPick,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(14.r),
                decoration: BoxDecoration(
                  color: AppColors.darkOrange,
                  shape: BoxShape.circle,
                ),
                child: getSvgImage(ImagePath.delivered, height: 34.h, width: 34.w),
              ),
              Spacing.width(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: 'In Progress',
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: AppFontWeights.bold,
                      color: AppColors.darkOrange,
                    ),
                    Spacing.height(4),
                    CommonText(
                      text: 'Orders will be received 24 July 2025',
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.medium,
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: AppColors.buttonColor),
            ],
          ),
        ),
        Spacing.height(18),
        Container(
          padding: EdgeInsets.fromLTRB(24.r, 24.r, 24.r, 10.r),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: AppColors.lightGray),
          ),
          child: Column(
            children: [
              _buildOrderInfoRow('Purchase number', '2509226632'),
              Divider(color: AppColors.lightXGray),
              _buildOrderInfoRow('Order date', '24 July 2025, 05:00 PM'),
              Divider(color: AppColors.lightXGray),
            ],
          ),
        ),
        Spacing.height(32),
        CommonButton(
          text: 'Track Order',
          width: double.infinity,
          backgroundColor: AppColors.buttonColor,
          textColor: AppColors.backGroundColor,
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildOrderInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.r),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          CommonText(
            text: label,
            fontSize: AppDimensions.fontXMedium + 2,
            fontWeight: AppFontWeights.medium,
            color: AppColors.buttonColor,
          ),
          const Spacer(),
          CommonText(
            text: value,
            fontSize: AppDimensions.fontXMedium,
            fontWeight: AppFontWeights.medium,
            color: AppColors.blueLightGray,
          ),
        ],
      ),
    );
  }

  Widget _buildRightSection() {
    return WishListProductListCard(
      products: wishListController.products,
      quantities: wishListController.quantities,
      favorites: wishListController.favorites,
      onIncrement: wishListController.increment,
      onDecrement: wishListController.decrement,
      onToggleFavorite: wishListController.toggleFavorite,
      onDelete: (index) {
        wishListController.products.removeAt(index);
        wishListController.quantities.removeAt(index);
        wishListController.favorites.removeAt(index);
      },
    );
  }
}
