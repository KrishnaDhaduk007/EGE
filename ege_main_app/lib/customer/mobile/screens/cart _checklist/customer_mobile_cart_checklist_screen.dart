import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/cart_checklist/cart_check_list_controller.dart';
import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/farmer/controller/notification/farmer_notification_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/address/address_screen.dart';
import 'package:ege_main_app/customer/models/coupon/get_coupon.dart';
import 'package:ege_main_app/customer/widgets/delivery_type_bottom_sheet.dart';
import 'package:ege_main_app/farmer/screen/product_details/farmer_product_details_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';
import '../order_waiting_payment/promo_select_promo_available_screen.dart';
import '../../../../customer/models/coupon/get_coupon.dart';
import '../settings/notification/notification_screen.dart';

class CartChecklistScreen extends StatefulWidget {
  const CartChecklistScreen({super.key});

  @override
  State<CartChecklistScreen> createState() => _CartChecklistScreenState();
}

class _CartChecklistScreenState extends State<CartChecklistScreen> {

  CartCheckListController cartCheckListController = Get.put(CartCheckListController());
  final CartController  cartController = Get.put(CartController());
  final WishListController wishListController = Get.put(WishListController());
  final ProfileController profileController = Get.put(ProfileController());
  final NotificationController notificationController = Get.put(NotificationController());
  RxBool rxValue = false.obs;
  RxInt discount = 0.obs;

  @override
  void initState() {
    super.initState();
    cartController.getCartData();
    notificationController.getNotifications();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (profileController.profileData.value == null) {
        profileController.getProfileData();
      }
    });
    
    ever(profileController.profileData, (profile) {
      if (profile != null) {
        final isBusiness = profile.customerType == "b2b";
        cartCheckListController.rxValue.value = isBusiness;
      }
    });
    
    if (profileController.profileData.value != null) {
      final profile = profileController.profileData.value!;
      final isBusiness = profile.customerType == "b2b";
      cartCheckListController.rxValue.value = isBusiness;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        leading: InkWell(
          splashColor: AppColors.transparent,
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        actions: [
          InkWell(
            onTap: () {
              Get.to(() => NotificationScreen());
            },
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                CircleAvatar(
                  radius: 16.r,
                  backgroundColor: AppColors.backGroundColor,
                  child: getSvgImage(ImagePath.notificationSvg, color: AppColors.buttonColor, height: 20.h),
                ),
                Positioned(
                  top: -8.h,
                  right: -4.h,
                  child: Obx(() {
                    final count = notificationController.unreadCount.value;
                    if (count == 0) return SizedBox.shrink();
                    return Container(
                      padding: EdgeInsets.all(4.r),
                      constraints: BoxConstraints(minWidth: 15.w, minHeight: 15.h),
                      decoration: BoxDecoration(color: AppColors.alertRed, shape: BoxShape.circle, border: Border.all(color: AppColors.backGroundColor, width: 1.3.w)),
                      alignment: Alignment.center,
                      child: Text(
                        '$count',
                        style: TextStyle(
                          color: AppColors.backGroundColor,
                          fontSize: AppDimensions.fontSmall - 2.sp,
                          fontWeight: AppFontWeights.bold,
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          Spacing.width(15)
        ],
        title: AppTexts.bag,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium.h),
                  child: CommonButton(
                      width: double.infinity,
                      text: AppTexts.switchToBusiness,
                      rightIcon: Padding(
                        padding: EdgeInsets.only(left: 90.w),
                        child: Obx(() {
                        final profile = profileController.profileData.value;
                        final isBusiness = profile?.customerType == "b2b";
                        
                        return FlutterSwitch(
                              value: isBusiness,
                              onToggle: (value) {
                                cartCheckListController.rxValue.value = value;
                                _updateCustomerType(value);
                              },
                              activeColor: AppColors.successActionGreen,
                              inactiveColor: AppColors.lightGray,
                              toggleColor: AppColors.backGroundColor,
                              width: 46.0.w,
                              height: 26.0.h,
                              toggleSize: 24.0,
                              borderRadius: 30.0,
                              padding: 2.0,
                              showOnOff: false,
                            );
                          }),
                      ),
                      onPressed: () {}),
                ),
                Spacing.height(10),
                cartController.getCartList.isNotEmpty ? GestureDetector(
                  onTap: () async {
                    final result = await showDialog(
                      context: context,
                      builder: (context) {
                        return Padding(
                          padding:  EdgeInsets.all(8.0.r),
                          child: PromoCodeSelectScreen(orderAmount: cartController.totalAmount.value),
                        );
                      },
                    );
                    if (result != null && result is Map<String, dynamic>) {
                      try {
                        final couponData = result;
                        if (couponData['success'] == true) {
                          final couponInfo = couponData['coupon'] as Map<String, dynamic>?;
                          if (couponInfo != null) {
                            final coupon = Coupon(
                              code: couponInfo['code']?.toString() ?? '',
                              description: couponInfo['description']?.toString() ?? '',
                              discountType: couponInfo['discountType']?.toString() ?? '',
                              discountValue: couponInfo['discountValue'] ?? 0,
                              minOrderAmount: 0,
                              maxDiscountAmount: 0,
                              userUsedCount: 0,
                            );
                            final discountAmount = (couponData['discountAmount'] as num?)?.toDouble() ?? 0.0;
                            final originalAmount = (couponData['originalAmount'] as num?)?.toDouble() ?? 0.0;
                            final finalAmount = (couponData['finalAmount'] as num?)?.toDouble() ?? 0.0;

                            cartController.applyValidatedCoupon(
                              coupon,
                              discountAmount,
                              originalAmount,
                              finalAmount,
                            );
                          } else {
                            Constant().showCommonSnackBar(message: "Invalid coupon data", isError: true);
                          }
                        } else {
                          Constant().showCommonSnackBar(message: couponData['message']?.toString() ?? "Coupon validation failed", isError: true);
                        }
                      } catch (e) {
                        Constant().showCommonSnackBar(message: "Error applying coupon", isError: true);
                      }
                    }
                  },

                  child: Container(
                    margin: AppDimensions.paddingHorizontalXMedium,
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(30.r), border: Border.all(color: AppColors.lightXGray)),
                    child: Row(
                      children: [
                        getSvgImage(ImagePath.ticketDiscountSvg, color: AppColors.darkOrange),
                        Spacing.width(8),
                        Obx(() => CommonText(
                          text: cartController.selectedCoupon.value != null
                            ? '${cartController.selectedCoupon.value!.code} applied'
                            : AppTexts.selectVoucher,
                          fontSize: AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.bold
                        )),
                        Spacer(),
                        Obx(() => Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(15.r), border: Border.all(color: AppColors.successGreen)),
                          child: CommonText(
                            text: cartController.discountAmount.value > 0
                              ? '${AppTexts.discount} ₹${cartController.discountAmount.value.toStringAsFixed(0)}'
                              : AppTexts.addVoucher,
                            fontSize: AppDimensions.fontSmall - 2.sp,
                            fontWeight: AppFontWeights.medium,
                            color: AppColors.successGreen
                          ),
                        )),
                        Spacing.width(3),
                        Icon(Icons.chevron_right, color: AppColors.blueLightGray),
                      ],
                    ),
                  ),
                ) : SizedBox.shrink(),
                Spacing.height(30),
                Obx(
                  () {

                    if(cartController.isCartLoading.value) {
                      return CommonLoader();
                    }

                    if (cartController.getCartList.isEmpty) {
                      return SizedBox(
                        height: 300.h,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.shopping_cart_outlined,
                                size: 80.sp,
                                color: AppColors.blueLightGray,
                              ),
                              Spacing.height(20),
                              NoDataFound(message:AppTexts.emptyCart ),
                            ],
                          ),
                        ),
                      );
                    }
                    
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: cartController.getCartList.length,
                      separatorBuilder: (context, index) => Padding(
                        padding: EdgeInsets.only(bottom: 10.0.h, top: 5.h),
                        child: Divider(color: AppColors.lightXGray),
                      ),
                      itemBuilder: (context, index) {
                        final item = cartController.getCartList[index];

                        return Slidable(
                          endActionPane: ActionPane(
                            motion: const ScrollMotion(),
                            children: [
                              Spacing.width(25),
                              CustomSlidableAction(
                                onPressed: (context) {
                                  if (item.product.isLiked) {
                                    final wishlistItem = wishListController.wishlistItems.where((wishlistItem) => wishlistItem.product?.id == item.product.id).firstOrNull;

                                    if (wishlistItem != null) {
                                      wishListController.removeFromWishList(productId: item.product.id);
                                    }
                                  } else {
                                    wishListController.addToWishlist(item.product.id, onSuccess: (wishlistItemId) {
                                      cartController.getCartData();
                                    });
                                  }
                                  cartController.getCartData();
                                },
                                backgroundColor: AppColors.lightXXGray,
                                borderRadius: BorderRadius.circular(8.r),
                                child: Center(
                                  child: Icon(item.product.isLiked ? Icons.favorite : Icons.favorite_border, size: 25.sp, color: AppColors.buttonColor),
                                ),
                              ),
                              Spacing.width(12),
                              CustomSlidableAction(
                                onPressed: (context) {
                                  cartController.deleteCartItem(item.id, item.product.id, item.quantity);
                                },
                                backgroundColor: AppColors.alertRed.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8.r),
                                child: Center(child: Icon(Icons.delete, size: 25.sp, color: AppColors.alertRed)),
                              ),
                              Spacing.width(25),
                            ],
                          ),
                          child: InkWell(
                            onTap: () {},
                            child: Container(
                              color: AppColors.backGroundColor,
                              child: Padding(
                                padding: AppDimensions.paddingHorizontalXMedium,
                                child: Row(
                                  children: [
                                    Container(
                                      height: 88.h,
                                      width: 88.w,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8.r),
                                        color: AppColors.blueGrey,
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(8.r),
                                        child: Image.network(
                                          item.product.images.isEmpty ? "https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=300&h=200&fit=crop" : item.product.images.first,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) {
                                            return Container(color: AppColors.blueGrey, child: const Icon(Icons.error));
                                          },
                                        ),
                                      ),
                                    ),
                                    Spacing.width(16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CommonText(text: item.product.name, fontSize: AppDimensions.fontMedium, fontWeight: AppFontWeights.bold),
                                          Spacing.height(6),
                                          CommonText(text: "${AppTexts.quantity}: ${item.quantity}", fontSize: AppDimensions.fontSmall, fontWeight: AppFontWeights.medium),
                                          Spacing.height(6),
                                          Row(
                                            children: [
                                              CommonText(text: "₹${item.product.pricePerKg.toStringAsFixed(2)}", fontSize: AppDimensions.fontMedium, fontWeight: AppFontWeights.bold),
                                              Spacer(),
                                              Row(
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      if (item.quantity > 1) {
                                                        cartController.putCartData(item.id, item.product.id, item.quantity - 1);
                                                      } else {
                                                        cartController.deleteCartItem(item.id, item.product.id, item.quantity);
                                                      }
                                                    },
                                                    child: Container(
                                                      width: 24.w,
                                                      height: 24.h,
                                                      decoration: BoxDecoration(border: Border.all(color: AppColors.lightGray), borderRadius: BorderRadius.circular(6)),
                                                      child: Icon(Icons.remove, size: 16, color: AppColors.blueLightGray),
                                                    ),
                                                  ),
                                                  Spacing.width(12),
                                                  CommonText(text: '${item.quantity}', fontSize: AppDimensions.fontSmall, fontWeight: FontWeight.bold),
                                                  Spacing.width(12),
                                                  GestureDetector(
                                                    onTap: () {
                                                      cartController.putCartData(item.id, item.product.id, item.quantity + 1);
                                                    },
                                                    child: Container(
                                                      width: 24.w,
                                                      height: 24.h,
                                                      decoration: BoxDecoration(border: Border.all(color: AppColors.lightGray), borderRadius: BorderRadius.circular(6)),
                                                      child: Icon(Icons.add, size: 16.sp, color: AppColors.buttonColor),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
                Spacing.height(200),
              ],
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.height),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              // height: 50,
              padding: AppDimensions.paddingAllLarge,
              color: AppColors.backGroundColor,
              width: double.infinity,
              child: Column(
                children: [
                  Obx(() => CommonButton(
                    width: double.infinity,
                    text: AppTexts.youAreSavingCO2OnThisOrder(cartController.totalCo2Savings.value),
                    fontSize: 13,
                    backgroundColor: AppColors.pinkMagenta,
                    icon: getSvgImage(ImagePath.carbon, width: 19.w, height: 19.h),
                    onPressed: () {},
                  )),
                  Spacing.height(20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText(text: AppTexts.totalPrice, fontSize: AppDimensions.fontSmall, color: AppColors.blueLightGray),
                          Obx(
                            () {
                              if (cartController.discountAmount.value > 0) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CommonText(
                                      text: '₹${cartController.totalAmount.value.toStringAsFixed(2)}',
                                      fontSize: AppDimensions.fontSmall,
                                      fontWeight: AppFontWeights.medium,
                                      color: AppColors.blueLightGray,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                    CommonText(
                                      text: '₹${cartController.finalAmount.value.toStringAsFixed(2)}',
                                      fontSize: AppDimensions.fontLarge,
                                      fontWeight: AppFontWeights.bold,
                                      color: AppColors.successGreen,
                                    ),
                                  ],
                                );
                              } else {
                                return CommonText(
                                    text: '₹${( cartController.cartResponseData.value!.cart.isEmpty ? 0.00 :
                                        cartController.totalAmount.value >= 599
                                            ? cartController.totalAmount.value
                                            : cartController.totalAmount.value - 80
                                    ).toStringAsFixed(2)}',
                                  fontSize: AppDimensions.fontLarge,
                                  fontWeight: AppFontWeights.bold
                                );
                              }
                            },
                          )
                        ],
                      ),
                      Obx(() => CommonButton(
                            width: 150.w,
                            height: 60.h,
                            text: cartCheckListController.isCheckoutLoading.value ? "Processing..." : "${AppTexts.checkout} (${cartController.getCartList.value.length})",
                            isLoading: cartCheckListController.isCheckoutLoading.value,
                            fontSize: AppDimensions.fontSmall + 1.sp,
                            onPressed: () {
                              if(cartController.getCartList.isNotEmpty){
                                DeliveryTypeBottomSheet.show(
                                  context: context,
                                  onDeliverySelected: (deliveryType) {
                                    Get.to(() => CustomerAddressScreen(deliveryType: deliveryType,isFromCheckout: true));
                                  },
                                );
                              }

                              // Hidden payment logic - can be restored later if needed
                              /*
                              final loginData = GetStorageData().getLoginData();
                              final profileData = profileController.profileData.value;
                              String userName = '';
                              String userEmail = '';
                              String userContact = '';

                              if (loginData?.user != null) {
                                final user = loginData!.user!;
                                userName = '${user.firstName ?? ''} ${user.lastName ?? ''}'.trim();
                                userContact = user.mobile ?? '';
                              }
                              if (profileData != null) {
                                if (userName.isEmpty) {
                                  userName = '${profileData.firstName} ${profileData.lastName}'.trim();
                                }
                                if (userContact.isEmpty) {
                                  userContact = profileData.mobile;
                                }
                                userEmail = profileData.email ?? '';
                              }
                              if (userName.isEmpty) {
                                Get.snackbar(
                                  'Profile Required ',
                                  'Please complete your profile before checkout',
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: Colors.orange.withOpacity(0.9),
                                  colorText: Colors.white,
                                );
                                return;
                              }

                              final totalAmount = cartController.finalAmount.value;
                              cartCheckListController.isCheckoutLoading(true);

                              Future.delayed(const Duration(milliseconds: 100), () {
                                paymentController.openCheckout(
                                  amount: totalAmount.toInt() * 100,
                                  name: userName.isNotEmpty ? userName : 'Customer',
                                  email: userEmail.isNotEmpty ? userEmail : 'customer@example.com',
                                  contact: userContact.isNotEmpty ? userContact : '0000000000',
                                );

                                Future.delayed(const Duration(seconds: 2), () {
                                  if (cartCheckListController.isCheckoutLoading.value) {
                                    cartCheckListController.isCheckoutLoading(false);
                                  }
                                });
                              });
                              */
                            },
                          )),
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  void _updateCustomerType(bool isBusiness) {
    final profile = profileController.profileData.value;
    if (profile != null) {
      profileController.updateProfileData(
        firstName: profile.firstName,
        lastName: profile.lastName,
        email: profile.email ?? '',
        mobile: profile.mobile,
        address: profile.address ?? '',
        city: profile.city,
        province: profile.province,
        postalCode: profile.postalCode,
        country: profile.country,
        industry: profile.industry ?? '',
        customerType: isBusiness ? "b2b" : "b2c",
        shouldNavigateBack: false,
        showSnackbar: false,
      );
    }
  }

  void _showAvailabilityBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              CommonButton(
                  width: double.infinity,
                  text: AppTexts.businessPrice,
                  // text: 'Switch to Business',
                  rightIcon: Padding(
                    padding: EdgeInsets.only(left: 90.w),
                    child: Obx(() => FlutterSwitch(
                          value: rxValue.value,
                          onToggle: (value) => rxValue.value = value,
                          activeColor: AppColors.greenColor,
                          inactiveColor: AppColors.lightGray,
                          toggleColor: AppColors.backGroundColor,
                          width: 44.0.w,
                          height: 24.0.h,
                          toggleSize: 24.0,
                          borderRadius: 30.0,
                          padding: 2.0,
                          showOnOff: false
                        )),
                  ),
                  backgroundColor: AppColors.pinkMagenta,
                  onPressed: () {
                    // Navigator.pop(context);
                    // Get.to(CheckoutScreen());
                  }),
              Spacing.height(20),
              CommonText(text: AppTexts.orderSummary, fontSize: AppDimensions.fontXMedium, fontWeight: AppFontWeights.bold),
              Spacing.height(15),
              OrderSummaryRow(label: AppTexts.subTotal, value: '₹960.97'),
              Spacing.height(10),
              OrderSummaryRow(label: AppTexts.discount, value: '-₹100.00'),
              Spacing.height(10),
              OrderSummaryRow(label: AppTexts.subscriptionBenefit, value: '₹30.00'),
              Spacing.height(10),
              OrderSummaryRow(label: AppTexts.deliveryFee, value: 'Free', valueColor: AppColors.alertRed),
              Spacing.height(10),
              OrderSummaryRow(label: AppTexts.carbonImpact, value: '-₹50.00', image: ImagePath.carbon, valueColor: AppColors.pinkMagenta, labelColor: AppColors.pinkMagenta),
            ],
          ),
        );
      },
    );
  }
}
