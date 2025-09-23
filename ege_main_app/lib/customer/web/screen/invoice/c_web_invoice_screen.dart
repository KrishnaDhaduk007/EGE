import 'package:ege_main_app/customer/controller/my_order/my_order_controller.dart';
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/web/widgets/c_profile_details_widget.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_payment_info_card.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_shipping_info_card.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_wishList_product_bag_card.dart';
import 'package:ege_main_app/customer/widgets/common_web_appbar.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CWebInvoiceScreen extends StatefulWidget {
  const CWebInvoiceScreen({super.key});

  @override
  State<CWebInvoiceScreen> createState() => _CWebInvoiceScreenState();
}

class _CWebInvoiceScreenState extends State<CWebInvoiceScreen> {
  final MyOrderController myOrderController = Get.put(MyOrderController());
  final ProductSearchController searchController =
      Get.put(ProductSearchController());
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
                      text: "Invoice",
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
                    if (!isTabletOrMobile)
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

  Widget _buildRightSection() {
    return Column(
      children: [
        ProfileDetailsWidget(
          invoiceNumber: '#220615V5UTVXJ',
          totalPayment: '\$79.97',
          purchaseTime: '20 July 2026',
          purchasedItems: [
            {
              'name': 'Celery',
              'quantity': 'Quantity: 4 kg',
              'price': '\$72.40',
              'hasLowCarbonIcon': true,
            },
            {
              'name': 'Broad Beans',
              'quantity': 'Quantity: 1 kg',
              'price': '\$4.36',
              'hasLowCarbonIcon': false,
            },
          ],
          paymentMethod: 'random@upi',
          orderSummary: {
            'Subtotal': '\$84.97',
            'Discount': '-\$10.00',
            'Subscription Benefit': '\$0.00',
            'Delivery Fee': 'Free',
            'Carbon Impact': '-\$5.00',
          },
          orderTotal: '\$79.97',
        )
      ],
    );
  }

  Widget _buildLeftSection() {
    return Column(
      children: [
        WishListProductListCard(
          products: wishListController.products,
          quantities: wishListController.quantities,
          favorites: wishListController.favorites,
          onIncrement: wishListController.increment,
          onDecrement: wishListController.decrement,
          // onToggleFavorite: wishListController.toggleFavorite,
          onToggleFavorite: (index) {
            wishListController.favorites[index] = !wishListController.favorites[index];
          },
          onDelete: (index) {
            wishListController.products.removeAt(index);
            wishListController.quantities.removeAt(index);
            wishListController.favorites.removeAt(index);
          },
        ),
        Spacing.height(15),
        Divider(color: AppColors.lightGray),
        Spacing.height(15),
        CWebShippingInfoCard(
          shipmentTitle: 'Shipment',
          shipmentValue: 'Payment Information',
          receiptTitle: 'Receipt',
          receiptValue: '000458679674',
          deliveryAddressTitle: 'Delivery Address',
          deliveryAddressValue: 'Home',
        ),
        Spacing.height(18),
        CWebPaymentSummaryCard(
          paymentMethod: 'random@upi',
          subtotal: '\$96.97',
          discount: '-\$10.00',
          subscriptionBenefit: '\$0.00',
          deliveryFee: 'Free',
          carbonImpact: '-\$5.00',
          total: '\$79.97',
        ),

      ],
    );
  }
}
