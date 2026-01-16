import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/cart_checklist/cart_check_list_controller.dart';
import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/checkout/checkout_success_screen.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_payment_info_card.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
import 'package:ege_main_app/customer/models/settings/address/address_model.dart';
import 'package:ege_main_app/farmer/controller/payment/farmer_payment_controller.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerMobileDetailCheckoutScreen extends StatefulWidget {
  final String deliveryType;
  final GetAddressModel? selectedAddress;
  final String? selectAddressId;
  final String? fullAddress;
  final String? addressLabel;
  const CustomerMobileDetailCheckoutScreen({super.key, required this.deliveryType, this.selectedAddress, this.fullAddress, this.addressLabel,this.selectAddressId});

  @override
  State<CustomerMobileDetailCheckoutScreen> createState() => _CustomerMobileDetailCheckoutScreenState();
}

class _CustomerMobileDetailCheckoutScreenState extends State<CustomerMobileDetailCheckoutScreen> {
  CartCheckListController cartCheckListController = Get.put(CartCheckListController());
  final CartController cartController = Get.find<CartController>();
  final ProfileController profileController = Get.find<ProfileController>();
  final PaymentController paymentController = Get.put(PaymentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        showGradient: true,
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            Get.back();
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        actions: [],
        title: AppTexts.detailCheckout,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: AppDimensions.paddingAllXMedium,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(
                  text: AppTexts.purchasedItem,
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.bold,
                ),
                Spacing.height(20),
                Obx(
                  () {
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: cartController.getCartList.length,
                      separatorBuilder: (context, index) => SizedBox(),
                      itemBuilder: (context, index) {
                        final item = cartController.getCartList[index];

                        return InkWell(
                          onTap: () {},
                          child: Container(
                            color: AppColors.backGroundColor,
                            child: Padding(
                              padding: EdgeInsets.only(bottom: 15.h),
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
                                        CommonText(
                                          text: item.product.name,
                                          fontSize: AppDimensions.fontMedium,
                                          fontWeight: AppFontWeights.bold,
                                        ),
                                        Spacing.height(6),
                                        CommonText(
                                          text: "${AppTexts.quantity}: ${item.quantity}",
                                          fontSize: AppDimensions.fontSmall,
                                          fontWeight: AppFontWeights.medium,
                                        ),
                                        Spacing.height(6),
                                        CommonText(
                                          text: "₹${item.product.pricePerKg.toStringAsFixed(2)}",
                                          fontSize: AppDimensions.fontMedium,
                                          fontWeight: AppFontWeights.bold,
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
                  },
                ),
                Spacing.height(20),
                CommonText(
                  text: AppTexts.deliveryAddress,
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.bold,
                ),
                Spacing.height(15),
                Row(
                  children: [
                    Container(
                      height: 70.h,
                      width: 70.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: Colors.grey[200],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: getAssetImage(ImagePath.mapPng, boxFit: BoxFit.contain),
                      ),
                    ),
                    Spacing.width(16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText(text: widget.addressLabel ?? AppTexts.hintFullAddress, fontSize: AppDimensions.fontMedium, fontWeight: AppFontWeights.bold),
                          Spacing.height(6),
                          CommonText(
                            text: widget.fullAddress ?? AppTexts.hintFullAddress,
                            fontSize: AppDimensions.fontSmall,
                            color: AppColors.buttonColor,
                            fontWeight: AppFontWeights.medium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // Spacing.height(20),
                // CommonText(
                //   text: AppTexts.paymentMethod,
                //   fontSize: AppDimensions.fontXMedium,
                //   fontWeight: AppFontWeights.bold,
                // ),
                // Spacing.height(20),
                // Container(
                //   margin: EdgeInsets.only(bottom: 15.h),
                //   padding: EdgeInsets.symmetric(vertical: 10.h),
                //   decoration: BoxDecoration(
                //     color: AppColors.backGroundColor,
                //     borderRadius: BorderRadius.circular(12.r),
                //     border: Border.all(
                //       color: AppColors.lightGray,
                //     ),
                //   ),
                //   child: Row(
                //     children: [
                //       // Icon Circle
                //       Spacing.width(16),
                //       Container(
                //         padding: EdgeInsets.all(10.r),
                //         decoration: BoxDecoration(
                //           color: AppColors.lightXXGray,
                //           shape: BoxShape.circle,
                //         ),
                //         child: getSvgImage(ImagePath.upi),
                //       ),
                //       Spacing.width(12),
                //       CommonText(
                //         text: AppTexts.upi,
                //         fontSize: AppDimensions.fontMedium,
                //         fontWeight: AppFontWeights.bold,
                //       ),
                //       Spacer(),
                //       CommonText(
                //         text: AppTexts.random123upi,
                //         fontSize: AppDimensions.fontSmall,
                //         color: AppColors.blueLightGray,
                //       ),
                //       Spacing.width(16),
                //     ],
                //   ),
                // ),
                Spacing.height(25),
                Obx(
                  () {
                    return OrderSummaryRow(
                      label: AppTexts.subTotal,
                      value: '₹${cartController.cartResponseData.value?.originalSubtotal.toStringAsFixed(2)}',
                      // value: '₹${cartController.cartResponseData.value?.totalAmount.toStringAsFixed(2)}',
                      // value: '₹${cartController.totalAmount.value.toStringAsFixed(2)}',
                    );
                  },
                ),
                Spacing.height(10),
                Obx(
                  () {
                    return OrderSummaryRow(
                      label: AppTexts.discount,
                      value: cartController.cartResponseData.value!.discount > 0 ? '-₹${cartController.cartResponseData.value!.discount.toStringAsFixed(2)}' : '₹0.00',
                      // value: cartController.discountAmount.value > 0 ? '-₹${cartController.discountAmount.value.toStringAsFixed(2)}' : '₹0.00',
                    );
                  },
                ),
                Spacing.height(10),
                // OrderSummaryRow(
                //   label: AppTexts.subscriptionBenefit,
                //   value: '₹0.00',
                // ),
                // Spacing.height(10),
                OrderSummaryRow(
                  label: AppTexts.deliveryFee,
                  value: cartController.cartResponseData.value?.deliveryFee == 0
                      ? 'Free'
                      : '₹${cartController.cartResponseData.value?.deliveryFee.toString() ?? '0'}',
                  valueColor: AppColors.alertRed,
                ),
                Spacing.height(10),
                // OrderSummaryRow(
                //   label: AppTexts.carbonImpact,
                //   value: ((cartController.cartResponseData.value?.carbonImpactPoints ?? 0) > 0)
                //       ? '-₹${cartController.cartResponseData.value?.carbonImpactPoints}'
                //       : '₹0',
                //   // value: '-₹5.00',
                //   image: ImagePath.carbon,
                //   valueColor: AppColors.pinkMagenta,
                //   labelColor: AppColors.pinkMagenta,
                // ),
                // Spacing.height(10),
                Obx(
                  () {
                    return OrderSummaryRow(
                      label: AppTexts.grandTotal,
                      value: '₹${cartController.cartResponseData.value?.subtotal.toStringAsFixed(2)}',
                      // value: '₹${cartController.cartResponseData.value?.totalAmount.toStringAsFixed(2)}',
                      // value: '₹${cartController.finalAmount.value.toStringAsFixed(2)}',
                      valueColor: AppColors.buttonColor,
                      labelColor: AppColors.buttonColor,
                    );
                  },
                ),
                Spacing.height(30),
                SizedBox(height: MediaQuery.of(context).size.height),
                /// temp hide
                // TrendingNowSection(titleText: AppTexts.youMightAlsoLike),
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
              color: AppColors.transparent,
              width: double.infinity,
              child: CommonButton(
                width: double.infinity,
                text: AppTexts.confirmOrder,
                isLoading: cartCheckListController.isCheckoutLoading.value,
                fontSize: AppDimensions.fontSmall + 1.sp,
                onPressed: () {
                  // Store checkout data before payment
                  cartCheckListController.setCheckoutData(
                    deliveryAddressId: widget.selectAddressId ?? '',
                    deliverySpeed: widget.deliveryType,
                  );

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
                    Constant().showCommonSnackBar(message: "Profile Required, Please complete your profile before checkout", isError: true);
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
                  // Get.to(CheckoutSuccessScreen());
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
