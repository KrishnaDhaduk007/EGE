import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/check_out/check_out_controller.dart';
import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_order_summary_card.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_wishList_product_bag_card.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../web_updated/c_web_widget/c_web_common_header_widget.dart';
import '../../../web_updated/c_web_widget/c_web_trending_now_section.dart';
import '../../../widgets/constant_widget.dart';
import '../order/customer_web_order_details_screen.dart';

class CustomerWishlistBagScreen extends StatefulWidget {
  const CustomerWishlistBagScreen({super.key});

  @override
  State<CustomerWishlistBagScreen> createState() => _CustomerWishlistBagScreenState();
}

class _CustomerWishlistBagScreenState extends State<CustomerWishlistBagScreen> {
  final ProfileController profileController = Get.put(ProfileController());
  final ProductSearchController searchController = Get.put(ProductSearchController());
  final WishListController wishListController = Get.put(WishListController());
  final CheckOutController checkOutController = Get.put(CheckOutController());
  final CartController cartController = Get.put(CartController());

  @override
  void initState() {
    super.initState();
    cartController.getCartData();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTabletOrMobile = constraints.maxWidth < 900;
        return Scaffold(
          backgroundColor: AppColors.backGroundColor,
          body: SingleChildScrollView(
            // padding: AppDimensions.paddingAllMedium,
            child: Column(
              children: [
                CommonHeaderWidget(
                  isTopBanner: true,
                  onPressed: () {
                    Get.to(CustomerWebMyOrderDetailsScreen());
                  },
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Spacing.height(34),
                      isTabletOrMobile
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLeftSection(),
                                Spacing.height(24),
                                _buildRightSection(),
                              ],
                            )
                          : Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CommonText(
                                    text: AppTexts.bag,
                                    fontSize: AppDimensions.fontXMedium,
                                    color: AppColors.buttonColor,
                                    fontWeight: AppFontWeights.bold,
                                  ),
                                  Spacing.height(20),
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(child: _buildLeftSection()),
                                      Spacing.width(50),
                                      Expanded(
                                          child: Column(
                                        children: [
                                          _buildRightSection(),
                                        ],
                                      )),
                                    ],
                                  ),
                                  Spacing.height(20),
                                  TrendingNowSection(
                                    titleText: AppTexts.recommendedProducts,
                                    isGridView: true,
                                    isCarbonView: false,
                                  ),
                                ],
                              ),
                            ),
                    ],
                  ),
                ),
                Spacing.height(90),
                CommonWebFooter(padding: EdgeInsets.zero),
                Spacing.height(20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLeftSection() {
    return Obx(() {
      if (cartController.isCartLoading.value) {
        return Center(child: CommonLoader());
      }

      if (cartController.getCartList.isEmpty) {
        return Center(
          child: CommonText(text: AppTexts.emptyCart, fontSize: AppDimensions.fontMedium, color: AppColors.grayColorWild),
        );
      }

      return WishListProductListCard(
        products: cartController.getCartList
            .map((cartItem) => {
                  'netWorkImage': cartItem.product.images.isNotEmpty ? cartItem.product.images.first : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                  'name': cartItem.product.name,
                  'quantity': '${cartItem.quantity}kg',
                  'price': '₹${(cartItem.product.pricePerKg * cartItem.quantity).toStringAsFixed(2)}',
                })
            .toList(),
        quantities: cartController.getCartList.map((item) => item.quantity).toList(),
        favorites: cartController.getCartList.map((item) => item.product.isLiked).toList(),
        onQuantityIncrement: (index) {
          final cartItem = cartController.getCartList[index];
          cartController.incrementQuantity(cartItem.id, cartItem.product.id, cartItem.quantity);
        },
        onQuantityDecrement: (index) {
          final cartItem = cartController.getCartList[index];
          cartController.decrementQuantity(cartItem.id, cartItem.product.id, cartItem.quantity);
        },
        onFavoriteToWishlist: (index) {
          final cartItem = cartController.getCartList[index];
          final product = cartItem.product;
          
          if (product.isLiked == true) {
            wishListController.removeFromWishList(productId: cartItem.product.id);
            print("Remove from wishlist - Product ID: ${product.id}");
            cartController.getCartData();
          } else {
            print("Adding to wishlist product ID: ${product.id}");
            wishListController.addToWishlist(product.id ?? '', onSuccess: (wishlistItemId) {
              cartController.getCartData();
            });
          }
        },
        onDeleteToWishlist: (index) {
          final cartItem = cartController.getCartList[index];
          cartController.deleteCartItem(cartItem.id, cartItem.product.id, cartItem.quantity);
        },
      );
    });
  }

  Widget _buildRightSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Spacing.height(18),
        Obx(() {
          if (!wishListController.isCheckoutTapped.value) {
            return SizedBox.shrink();
          }

          return Column(
            children: [
              Row(
                children: [
                  CommonText(
                    text: AppTexts.paymentMethod,
                    fontSize: AppDimensions.fontXMedium + 2,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.buttonColor,
                  ),
                  Spacer(),
                  CommonText(
                    text: AppTexts.viewAll,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.darkOrange,
                  ),
                ],
              ),
              Spacing.height(20),
              Column(
                children: List.generate(checkOutController.paymentMethods.length, (index) {
                  final method = checkOutController.paymentMethods[index];
                  return GestureDetector(
                    onTap: () {
                      checkOutController.selectedPaymentMethod.value = method['title'];
                    },
                    child: Container(
                      margin: EdgeInsets.only(bottom: 15.h),
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      decoration: BoxDecoration(
                        color: AppColors.backGroundColor,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: AppColors.lightGray,
                        ),
                      ),
                      child: Row(
                        children: [
                          Spacing.width(12),
                          Container(
                            padding: EdgeInsets.all(12.r),
                            decoration: BoxDecoration(
                              color: AppColors.lightXXGray,
                              shape: BoxShape.circle,
                            ),
                            child: getSvgImage(
                              method['image'],
                              height: 40.h,
                              width: 40.w,
                            ),
                          ),
                          Spacing.width(12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CommonText(
                                  text: method['title'],
                                  fontSize: AppDimensions.fontMedium,
                                  fontWeight: AppFontWeights.bold,
                                ),
                                SizedBox(height: 4.h),
                                CommonText(
                                  text: method['subtitle'],
                                  fontSize: AppDimensions.fontSmall,
                                  color: AppColors.blueLightGray,
                                ),
                              ],
                            ),
                          ),
                          Obx(
                            () => Radio<String>(
                              value: method['title'],
                              groupValue: checkOutController.selectedPaymentMethod.value,
                              onChanged: (value) {
                                checkOutController.selectedPaymentMethod.value = value!;
                              },
                              activeColor: AppColors.buttonColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
              Spacing.height(8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CommonText(
                    text: AppTexts.billingAddress,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                  ),
                  CommonText(
                    text: AppTexts.addNew,
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.darkOrange,
                  ),
                ],
              ),
              Spacing.height(20),
              Column(
                children: List.generate(checkOutController.billingAddress.length, (index) {
                  final method = checkOutController.billingAddress[index];
                  return Obx(() {
                    return GestureDetector(
                      onTap: () {
                        checkOutController.selectedBillingAddress.value = method['title'];
                      },
                      child: Container(
                        margin: EdgeInsets.only(bottom: 15.h),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        decoration: BoxDecoration(
                          color: AppColors.backGroundColor,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: AppColors.lightGray,
                          ),
                        ),
                        child: Row(
                          children: [
                            Spacing.width(16),
                            Container(
                              width: 48.h,
                              height: 48.w,
                              decoration: BoxDecoration(
                                color: AppColors.lightXXGray,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                method['icon'],
                                color: method['iconColor'],
                                size: 20.sp,
                              ),
                            ),
                            Spacing.width(12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CommonText(
                                    text: method['title'],
                                    fontSize: AppDimensions.fontMedium,
                                    fontWeight: AppFontWeights.bold,
                                  ),
                                  SizedBox(height: 4.h),
                                  CommonText(
                                    text: method['subtitle'],
                                    fontSize: AppDimensions.fontSmall,
                                    color: AppColors.blueLightGray,
                                  ),
                                ],
                              ),
                            ),
                            Radio<String>(
                              value: method['title'],
                              groupValue: checkOutController.selectedBillingAddress.value,
                              onChanged: (value) {
                                checkOutController.selectedBillingAddress.value = value!;
                              },
                              activeColor: AppColors.buttonColor,
                            ),
                          ],
                        ),
                      ),
                    );
                  });
                }),
              ),
            ],
          );
        }),
        Spacing.height(20),
        _carbonSavingInfo(),
        Spacing.height(20),
        OrderSummaryCard(
          orderSummaryTitle: 'Order Summary',
          subtotal: "₹${cartController.totalAmount.value.toStringAsFixed(2)}",
          discount: "-₹10.00",
          subscriptionBenefit: "₹0.00",
          deliveryFee: "Free",
          carbonImpact: "-₹5.00",
        ),
        Spacing.height(30),
        Obx(() {
          if (!wishListController.isCheckoutTapped.value) {
            return Column(
              children: [
                _voucherSection(),
                Spacing.height(18),
              ],
            );
          } else {
            return SizedBox.shrink();
          }
        }),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 60.h,
                child: TextField(
                  controller: wishListController.promoCodeController,
                  keyboardType: TextInputType.text,
                  onChanged: (value) {},
                  decoration: InputDecoration(
                    hintText: AppTexts.enterPromoCode,
                    hintStyle: TextStyle(color: AppColors.grayColorWild, fontSize: AppDimensions.fontMedium, fontWeight: AppFontWeights.normal),
                    contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50.r),
                      borderSide: BorderSide(color: AppColors.lightXGray, width: 1.w),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50.r),
                      borderSide: BorderSide(color: AppColors.lightXGray, width: 1.w),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50.r),
                      borderSide: BorderSide(color: AppColors.buttonColor, width: 1.w),
                    ),
                  ),
                ),
              ),
            ),
            Spacing.width(12),
            SizedBox(
              height: 54.h,
              width: 141.w,
              child: CommonButton(
                text: AppTexts.apply,
                textColor: AppColors.backGroundColor,
                backgroundColor: AppColors.lightGray,
                onPressed: () {},
              ),
            ),
          ],
        ),
        Spacing.height(18),
        Obx(() {
          final isTapped = wishListController.isCheckoutTapped.value;
          return CommonButton(
            backgroundColor: AppColors.buttonColor,
            width: double.infinity,
            text: isTapped ? AppTexts.placeYourOrder : '${AppTexts.checkout} (${cartController.getCartList.length})',
            textColor: AppColors.backGroundColor,
            onPressed: () {
              wishListController.isCheckoutTapped.value = !isTapped;
            },
          );
        })
      ],
    );
  }

  Widget _carbonSavingInfo() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMedium - 4,
        vertical: AppDimensions.paddingMedium - 4,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.darkGreen,
            AppColors.darkGreen.withOpacity(0.7),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(50.r),
      ),
      child: Row(
        children: [
          getSvgImage("carbon.svg"),
          Spacing.width(8),
          CommonText(
            text: AppTexts.youAreSavingCO2OnThisOrder(2.4),
            color: AppColors.backGroundColor,
            fontSize: AppDimensions.fontMedium,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }

  Widget _voucherSection() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMedium - 4,
        vertical: AppDimensions.paddingSmall - 4,
      ),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(50.r),
        border: Border.all(
          color: AppColors.lightXGray,
          width: 1.w,
        ),
      ),
      child: Row(
        children: [
          getSvgImage("ticket-discount.svg", color: AppColors.darkOrange),
          Spacing.width(12),
          CommonText(
            text: AppTexts.vouchersUsed(1),
            // text: "1 Voucher Used",
            color: AppColors.buttonColor,
            fontSize: AppDimensions.fontXMedium - 2,
            fontWeight: AppFontWeights.bold,
          ),
          Spacer(),
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: AppColors.backGroundColor,
              borderRadius: BorderRadius.circular(50.r),
              border: Border.all(
                color: AppColors.successGreen,
                width: 1.w,
              ),
            ),
            child: CommonText(
              text: "${AppTexts.discount} ₹10",
              color: AppColors.successGreen,
              fontSize: AppDimensions.fontMedium - 2,
              fontWeight: AppFontWeights.medium,
            ),
          ),
          Spacing.width(8),
          Icon(
            Icons.arrow_forward_ios,
            color: AppColors.blueLightGray,
            size: 25.r,
          ),
        ],
      ),
    );
  }
}
