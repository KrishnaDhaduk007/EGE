import 'package:ege_main_app/customer/controller/my_order/my_order_controller.dart';
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_my_order_card.dart';
import 'package:ege_main_app/customer/web/widgets/c_wishlist_header_filter_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/common_web_appbar.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CWebMyOrderScreen extends StatefulWidget {
  const CWebMyOrderScreen({super.key});

  @override
  State<CWebMyOrderScreen> createState() => _CWebMyOrderScreenState();
}

class _CWebMyOrderScreenState extends State<CWebMyOrderScreen> {

  final MyOrderController myOrderController = Get.put(MyOrderController());
  final ProductSearchController searchController = Get.put(ProductSearchController());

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
                    Row(
                      children: [
                        CommonText(
                          text: "My Order",
                          fontSize: AppDimensions.fontXLarge32,
                          fontWeight: AppFontWeights.bold,
                          color: AppColors.buttonColor,
                        ),
                        Spacer(),
                        Obx(
                          () {
                            return CommonWishlistFilterBar(
                              showArrowList: [false, false, false, false, false],
                              filters: [
                                "All Orders",
                                "Waiting Payment",
                                "In Progress",
                                "Completed",
                                "Canceled"
                              ],
                              filterOptionsList: [
                                [],
                                [],
                                [],
                                [],
                              ],
                              selectedIndex: myOrderController.selectedIndex.value,
                              selectedSortOption: myOrderController.selectedWishListOption.value,
                              onFilterTap: (index) {
                                myOrderController.selectedIndex.value = index;
                              },
                              onOptionSelected: (filterIndex, optionIndex) {
                                myOrderController.selectedWishListOption.value =
                                    optionIndex;
                              },
                            );
                          },
                        ),
                      ],
                    ),
                    Spacing.height(50),
                  Obx(() {
                    return WebMyOrderCardListView(
                      orders: myOrderController.webMyOrdersList,
                      selectedIndex: myOrderController.selectedIndex.value,
                      isHorizontal: isTabletOrMobile ? false : true,
                    );
                  }),
                    Spacing.height(90),
                    CommonWebFooter(padding: EdgeInsets.zero),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
