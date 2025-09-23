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
            padding: AppDimensions.paddingAllMedium,
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 1200.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonWebAppbar(
                      controller: searchController.searchValueController,
                      focusNode: searchController.searchFocusNode,
                      onChanged: searchController.onTextChanged,
                      searchItems: searchController.performSearch(searchController.searchText.value),
                      onSearchItemSelected: (item) {
                        searchController.onSearchSubmitted(item.title);
                      },
                      bagTap: () {},
                      notificationTap: () {},
                      padding: EdgeInsets.zero,

                    ),
                    Spacing.height(34),
                    CommonText(
                      text: "Detail Order",
                      fontSize: AppDimensions.fontXLarge32,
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
                    if (!isTabletOrMobile) CommonWebFooter(padding: EdgeInsets.zero),
                  ],
                ),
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
                child: getSvgImage("delivered.svg", height: 34.h, width: 34.w),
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
