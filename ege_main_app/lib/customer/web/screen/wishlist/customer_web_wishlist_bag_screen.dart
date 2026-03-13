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
import '../../../../api_service/api_params.dart';
import '../../../../farmer/controller/payment/farmer_payment_controller.dart';
import '../../../controller/cart_checklist/cart_check_list_controller.dart';
import '../../../controller/settings/settings_controller.dart';
import '../../../mobile/screens/order_waiting_payment/promo_select_promo_available_screen.dart';
import '../../../web_updated/c_web_widget/c-web_produc_recommendations.dart';
import '../../../web_updated/c_web_widget/c_web_common_header_widget.dart';
import '../../../web_updated/controller/home/c_web_home_controller.dart';
import '../../../widgets/constant_widget.dart';
import 'dart:js' as js;

class CustomerWishlistBagScreen extends StatefulWidget {
  const CustomerWishlistBagScreen({super.key});

  @override
  State<CustomerWishlistBagScreen> createState() =>
      _CustomerWishlistBagScreenState();
}

class _CustomerWishlistBagScreenState extends State<CustomerWishlistBagScreen> {
  final ProfileController profileController = Get.put(ProfileController());
  final ProductSearchController searchController =
      Get.put(ProductSearchController());
  final WishListController wishListController = Get.put(WishListController());
  final CheckOutController checkOutController = Get.put(CheckOutController());
  final CartController cartController = Get.put(CartController());
  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());
  final CartCheckListController cartCheckListController = Get.put(CartCheckListController());
  final PaymentController paymentController = Get.put(PaymentController());
  final SettingsController settingsController = Get.put(SettingsController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      cartController.getCartData();
      settingsController.getAddresses();
      initRazorpayCallbacks();
    });
  }

  void initRazorpayCallbacks() {
    js.context['onPaymentSuccess'] = js.allowInterop((paymentId, orderId, signature) {
      cartCheckListController.isCheckoutLoading(false);
      cartCheckListController.verifyPayment(
        razorpayOrderId: orderId ?? '',
        razorpayPaymentId: paymentId ?? '',
        razorpaySignature: signature ?? '',
        isSubcribe: false
      );
    });

    js.context['onPaymentFailed'] = js.allowInterop((error) {
      cartCheckListController.isCheckoutLoading(false);
      Get.snackbar(
        "Payment Failed",
        error.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.9),
        colorText: Colors.white,
      );
    });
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
                  },
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Spacing.height(34),
                      Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                  Obx(() {
                                    final products =
                                        cWebHomeController.productTypeList
                                            .map((p) => {
                                                  'id': p.id ?? '',
                                                  'name': p.name ?? '',
                                                  'image': (p.images != null &&
                                                          p.images!.isNotEmpty)
                                                      ? p.images!.first
                                                      : '',
                                                  'weight': p.weight ?? '0 kg',
                                                  'price': (p.displayPrice !=
                                                              null &&
                                                          p.displayPrice != 0)
                                                      ? '₹${p.displayPrice!.toStringAsFixed(2)}'
                                                      : (p.pricePerKg != null &&
                                                              p.pricePerKg != 0)
                                                          ? '₹${p.pricePerKg!.toStringAsFixed(2)}'
                                                          : '₹0.00',
                                                  'mrp': p.mrp ?? '00',
                                                  'discount': p.offer ?? '00',
                                                  'offer': p.offer ?? '00',
                                                  'rating': p.averageRating
                                                          ?.toString() ??
                                                      '0.0',
                                                  'isLiked':
                                                      p.isLiked?.toString() ??
                                                          'false',
                                                })
                                            .toList();

                                    return ProductRecommendationsView(
                                      cartController: cartController,
                                      wishlistController: wishListController,
                                      cWebHomeController: cWebHomeController,
                                      productsOverride: products,
                                      showHeader: false,
                                      showLastWidget: false,
                                      isLoading: cWebHomeController
                                          .isProductTypeLoading.value,
                                      isAddToBagLoading: cartController
                                          .isAddToCartLoading.value,
                                      onAddToBag: (product) {
                                        if (product['id'] != null &&
                                            product['id']
                                                .toString()
                                                .isNotEmpty) {
                                          cartController.postCartData(
                                              productId: (product['id'] ?? ""));
                                        }
                                      },
                                      onFavorite: (product) {
                                        if (product['id'] != null &&
                                            product['id']
                                                .toString()
                                                .isNotEmpty) {
                                          final productId = product['id']!;
                                          if (product['isLiked'] == 'false') {
                                            wishListController.addToWishlist(
                                                productId,
                                                onSuccess: (wishlistItemId) {
                                              cWebHomeController
                                                  .getProductsByType(
                                                      cWebHomeController
                                                          .selectedProductType
                                                          .value);
                                            });
                                          } else {
                                            wishListController
                                                .removeFromWishList(
                                                    productId:
                                                        product["id"] ?? '');
                                            cWebHomeController
                                                .getProductsByType(
                                                    cWebHomeController
                                                        .selectedProductType
                                                        .value);
                                          }
                                        }
                                      },
                                    );
                                  }),
                                ],
                              ),
                            ),
                    ],
                  ),
                ),
                Spacing.height(90),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: Get.width * 0.11),
                  child: CommonWebFooter(padding: EdgeInsets.zero),
                ),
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
      final customerType = profileController.profileData.value?.customerType ?? ApiParams.b2b;


      if (cartController.isCartLoading.value) {
        return Center(child: CommonLoader());
      }

      if (cartController.getCartList.isEmpty) {
        return Center(
          child: CommonText(
              text: AppTexts.emptyCart,
              fontSize: AppDimensions.fontMedium,
              color: AppColors.grayColorWild),
        );
      }

      return WishListProductListCard(
        products: cartController.getCartList
            .map((cartItem) => {
                  'netWorkImage': cartItem.product.images.isNotEmpty
                      ? cartItem.product.images.first
                      : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                  'name': cartItem.product.name,
                  'quantity': '${cartItem.quantity}kg',
                  'price': '${ Constant.calculatePriceByCustomerType(
                    customerType: customerType,
                    pricePerKg: cartItem.product.pricePerKg ?? 0,
                    retailMarkupPercent: cartItem.product.retailMarkupPercent ?? 0,
                  )}',
                })
            .toList(),
        quantities:
            cartController.getCartList.map((item) => item.quantity).toList(),
        favorites: cartController.getCartList
            .map((item) => item.product.isLiked)
            .toList(),
        onQuantityIncrement: (index) {
          final cartItem = cartController.getCartList[index];
          cartController.incrementQuantity(
              cartItem.id, cartItem.product.id, cartItem.quantity);
        },
        onQuantityDecrement: (index) {
          final cartItem = cartController.getCartList[index];
          cartController.decrementQuantity(
              cartItem.id, cartItem.product.id, cartItem.quantity);
        },
        onFavoriteToWishlist: (index) {
          final cartItem = cartController.getCartList[index];
          final product = cartItem.product;

          if (product.isLiked == true) {
            wishListController.removeFromWishList(
                productId: cartItem.product.id);
            print("Remove from wishlist - Product ID: ${product.id}");
            cartController.getCartData();
          } else {
            print("Adding to wishlist product ID: ${product.id}");
            wishListController.addToWishlist(product.id ?? '',
                onSuccess: (wishlistItemId) {
              cartController.getCartData();
            });
          }
        },
        onDeleteToWishlist: (index) {
          final cartItem = cartController.getCartList[index];
          cartController.deleteCartItem(
              cartItem.id, cartItem.product.id, cartItem.quantity);
        },
      );
    });
  }

  Widget _buildRightSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Spacing.height(18),
        Column(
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
              children: List.generate(checkOutController.paymentMethods.length,
                  (index) {
                final method = checkOutController.paymentMethods[index];
                return GestureDetector(
                  onTap: () {
                    checkOutController.selectedPaymentMethod.value =
                        method['title'];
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
                            groupValue:
                                checkOutController.selectedPaymentMethod.value,
                            onChanged: (value) {
                              checkOutController.selectedPaymentMethod.value =
                                  value!;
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
              children: List.generate(1,
                  (index) {
                final method = checkOutController.billingAddress[index];
                return Obx(() {
                  if( settingsController.isLoadingAddresses.value){
                    return CommonLoader();
                  }
                  return GestureDetector(
                    onTap: () {
                      checkOutController.selectedBillingAddress.value =
                          method['title'];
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
                              Icons.home,
                              size: 20.sp,
                            ),
                          ),
                          Spacing.width(12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CommonText(
                                  text:settingsController.addressList[0].label,
                                  fontSize: AppDimensions.fontMedium,
                                  fontWeight: AppFontWeights.bold,
                                ),
                                SizedBox(height: 4.h),
                                CommonText(
                                  text: settingsController.addressList[0].address,
                                  fontSize: AppDimensions.fontSmall,
                                  color: AppColors.blueLightGray,
                                ),
                              ],
                            ),
                          ),
                          Radio<String>(
                            value: method['title'],
                            groupValue:
                                checkOutController.selectedBillingAddress.value,
                            onChanged: (value) {
                              checkOutController.selectedBillingAddress.value =
                                  value!;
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
        ),
        Spacing.height(20),
        _carbonSavingInfo(),
        Spacing.height(20),
    Obx(() {
      final customerType = profileController.profileData.value?.customerType ?? ApiParams.b2b;
      final b2cSubtotal = cartController.calculateB2CSubtotal(customerType);
      final subtotal = customerType == ApiParams.b2c
          ? b2cSubtotal
          : (cartController.cartResponseData.value?.originalSubtotal ?? 0.0);
      return OrderSummaryCard(
        orderSummaryTitle: 'Order Summary',
        // subtotal: "₹${(cartController.cartResponseData.value?.subtotal ?? 0).toDouble().toStringAsFixed(2)}",
        subtotal: subtotal.toStringAsFixed(2),
        discount: "₹${(cartController.cartResponseData.value?.discount ?? 0).toDouble().toStringAsFixed(2)}",
        subscriptionBenefit: "₹0.00",
        deliveryFee: "${(cartController.cartResponseData.value?.deliveryFee==0 ? "Free": cartController.cartResponseData.value?.deliveryFee?? 0)}",
        carbonImpact: "₹ ${(cartController.cartResponseData.value?.carbonImpactPoints ?? 0).toDouble().toStringAsFixed(2)}",
      );
    },),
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
              child:  Obx(() {
                wishListController.promoCodeController.text =
                    cartController.cartResponseData.value?.appliedCoupon?.code ?? '';
                return SizedBox(
                  height: 60.h,
                  child: TextField(
                    controller: wishListController.promoCodeController,
                    keyboardType: TextInputType.text,
                    onChanged: (value) {},
                    decoration: InputDecoration(
                      hintText: AppTexts.enterPromoCode,
                      hintStyle: TextStyle(
                          color: AppColors.grayColorWild,
                          fontSize: AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.normal),
                      contentPadding:
                      EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50.r),
                        borderSide:
                        BorderSide(color: AppColors.lightXGray, width: 1.w),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50.r),
                        borderSide:
                        BorderSide(color: AppColors.lightXGray, width: 1.w),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50.r),
                        borderSide:
                        BorderSide(color: AppColors.buttonColor, width: 1.w),
                      ),
                    ),
                  ),
                );
              },)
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
            isLoading: cartCheckListController.isCheckoutLoading.value,
            text: isTapped
                ? AppTexts.placeYourOrder
                : '${AppTexts.checkout} (${cartController.getCartList.length})',
            textColor: AppColors.backGroundColor,
            onPressed: () {
              final totalAmount = cartController.finalAmount.value;
              final selectedAddressId = settingsController.addressList.isNotEmpty &&
                  settingsController.selectedAddIndex.value < settingsController.addressList.length
                  ? settingsController.addressList[settingsController.selectedAddIndex.value].id
                  : '';
              if (totalAmount <= 0) {
                Get.snackbar(
                  "Invalid Amount",
                  "Payment amount must be greater than 0",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red.withOpacity(0.9),
                  colorText: Colors.white,
                );
                return;
              }

              cartCheckListController.isCheckoutLoading(true);
              
              Future.delayed(const Duration(seconds: 30), () {
                if (cartCheckListController.isCheckoutLoading.value) {
                  cartCheckListController.isCheckoutLoading(false);
                  Get.snackbar(
                    "Payment Timeout",
                    "Payment process timed out. Please try again.",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.orange.withOpacity(0.9),
                    colorText: Colors.white,
                  );
                }
              });
              
              Future.delayed(const Duration(milliseconds: 100), () {
                cartCheckListController.checkoutPayment(
                  deliveryAddressId:  selectedAddressId,
                  deliverySpeed: "quick",
                  paymentMethod: "razorpay",
                  isSubcribe: false,
                  subscriptionPlanId: ""
                );
              });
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
    return  GestureDetector(
      onTap: () async {
         await showDialog(
          context: context,
          builder: (context) {
            return Dialog(
              clipBehavior: Clip.antiAlias,
              backgroundColor: AppColors.backGroundColor,insetPadding: EdgeInsets.symmetric(horizontal: 400,vertical: 40),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(45.r)),
              child: PromoCodeSelectScreen(orderAmount: cartController.totalAmount.value),
            );
          },
        );
      },
      child: Container(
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
              child:Obx(() {
              return  CommonText(
              text: "₹${(cartController.cartResponseData.value?.discount ?? 0).toDouble().toStringAsFixed(2)}",
              color: AppColors.successGreen,
              fontSize: AppDimensions.fontMedium - 2,
              fontWeight: AppFontWeights.medium,
              );
            })
          ),
            Spacing.width(8),
            Icon(
              Icons.arrow_forward_ios,
              color: AppColors.blueLightGray,
              size: 25.r,
            ),
          ],
        ),
      ),
    );
  }
}
