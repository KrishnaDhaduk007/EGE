import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/cart_checklist/cart_check_list_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/checkout/detail_checkout_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/checkout/select_payment_method_screen.dart';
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
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';

class CartChecklistScreen extends StatefulWidget {
  const CartChecklistScreen({super.key});

  @override
  State<CartChecklistScreen> createState() => _CartChecklistScreenState();
}

class _CartChecklistScreenState extends State<CartChecklistScreen> {
  CartCheckListController cartCheckListController = Get.put(CartCheckListController());
  final CartController cartController = Get.put(CartController());
  final WishListController wishListController = Get.put(WishListController());
  RxBool rxValue = false.obs;

  @override
  void initState() {
    super.initState();
    cartController.getCartData();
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
          IconButton(
            icon: getSvgImage(ImagePath.notificationSvg, color: AppColors.buttonColor),
            onPressed: () {},
          ),
        ],
        title: AppTexts.bag,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child:Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium.h),
                  child: CommonButton(
                      width: double.infinity,
                      text: AppTexts.switchToBusiness,
                      rightIcon: Padding(
                        padding: EdgeInsets.only(left: 90.w),
                        child: Obx(() => FlutterSwitch(
                          value: cartCheckListController.rxValue.value,
                          onToggle: (val) => cartCheckListController.rxValue.value = val,
                          activeColor: AppColors.successActionGreen,
                          inactiveColor: AppColors.lightGray,
                          toggleColor: AppColors.backGroundColor,
                          width: 46.0.w,
                          height: 26.0.h,
                          toggleSize: 24.0,
                          borderRadius: 30.0,
                          padding: 2.0,
                          showOnOff: false,
                        )),
                      ),
                      onPressed: () {}),
                ),
                Spacing.height(10),
                Container(
                  margin: AppDimensions.paddingHorizontalXMedium,
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    // color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(30.r),
                    border: Border.all(color: AppColors.lightXGray),
                  ),
                  child: Row(
                    children: [
                      getSvgImage(ImagePath.ticketDiscountSvg, color: AppColors.darkOrange),
                      Spacing.width(8),
                      CommonText(
                        text: '1 ${AppTexts.voucherUsed}',
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.bold,
                      ),
                      Spacer(),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15.r),
                          border: Border.all(color: AppColors.successGreen),
                        ),
                        child: CommonText(
                          text: '${AppTexts.discount} \$10',
                          fontSize: AppDimensions.fontSmall-2.sp,
                          fontWeight: AppFontWeights.medium,
                          color: AppColors.successGreen,
                        ),
                      ),
                      Spacing.width(3),
                      Icon(Icons.chevron_right, color: AppColors.blueLightGray),
                    ],
                  ),
                ),
                Spacing.height(30),
                Obx(() {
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
                                  final wishlistItem = wishListController.wishlistItems
                                      .where((wishlistItem) => wishlistItem.product?.id == item.product.id)
                                      .firstOrNull;
                                  
                                  if (wishlistItem != null) {
                                    wishListController.removeFromWishlist(wishlistItem.id, productId: item.product.id);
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
                                child:Icon(
                                    item.product.isLiked ? Icons.favorite : Icons.favorite_border,
                                    size: 25.sp, color: AppColors.buttonColor
                                ),
                              ),
                            ),
                            Spacing.width(12),
                            CustomSlidableAction(
                              onPressed: (context) {
                                cartController.deleteCartItem(item.id, item.product.id, item.quantity);
                              },
                              backgroundColor: AppColors.alertRed.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8.r),
                              child: Center(
                                child: Icon(Icons.delete, size: 25.sp, color: AppColors.alertRed),
                              ),
                            ),
                            Spacing.width(25),
                          ],
                        ),
                        child: InkWell(
                          onTap: () {
                            // Get.to(DetailCheckoutScreen());
                          },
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
                                          return Container(
                                            color: AppColors.blueGrey,
                                            child: const Icon(Icons.error),
                                          );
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
                                        Row(
                                          children: [
                                            CommonText(
                                              text: "₹${item.product.pricePerKg.toStringAsFixed(2)}",
                                              fontSize: AppDimensions.fontMedium,
                                              fontWeight: AppFontWeights.bold,
                                            ),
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
                                                    decoration: BoxDecoration(
                                                        border: Border.all(color: AppColors.lightGray),
                                                        borderRadius: BorderRadius.circular(6.r)
                                                    ),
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
                  CommonButton(
                    width: double.infinity,
                    text: AppTexts.youAreSavingCO2OnThisOrder(2.5),
                    fontSize: 13,
                    backgroundColor: AppColors.pinkMagenta,
                    icon: getSvgImage(ImagePath.carbon, width: 19.w, height: 19.h),
                    onPressed: () {},
                  ),
                  Spacing.height(20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText(
                            text: AppTexts.totalPrice,
                            fontSize: AppDimensions.fontSmall,
                            color: AppColors.blueLightGray,
                          ),
                         Obx(() {
                           return  CommonText(
                             text: '${cartController.totalAmount.value}',
                             fontSize: AppDimensions.fontLarge,
                             fontWeight: AppFontWeights.bold,
                           );
                         },)
                        ],
                      ),
                      Obx(() => CommonButton(
                        width: 150,
                        height: 50,
                        text: cartCheckListController.isCheckoutLoading.value 
                            ? "Processing..." 
                            : "${AppTexts.checkout} (${cartController.getCartList.value.length})",
                        isLoading: cartCheckListController.isCheckoutLoading.value,
                        fontSize: 13,
                        onPressed: () {
                          cartCheckListController.checkoutOrder(
                            paymentStatus: "", paymentType: "" , pinCode: "" , status: ""
                          );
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
                        showOnOff: false,
                      )),
                ),
                backgroundColor: AppColors.pinkMagenta,
                onPressed: () {
                  // Navigator.pop(context);
                  // Get.to(CheckoutScreen());
                },
              ),
              Spacing.height(20),
              CommonText(
                text: AppTexts.orderSummary,
                fontSize: AppDimensions.fontXMedium,
                fontWeight: AppFontWeights.bold,
              ),
              Spacing.height(15),
              OrderSummaryRow(
                label: AppTexts.subTotal,
                value: '\$960.97',
              ),
              Spacing.height(10),
              OrderSummaryRow(
                label: AppTexts.discount,
                value: '-\$100.00',
              ),
              Spacing.height(10),
              OrderSummaryRow(
                label: AppTexts.subscriptionBenefit,
                value: '\$30.00',
              ),
              Spacing.height(10),
              OrderSummaryRow(
                label: AppTexts.deliveryFee,
                value: 'Free',
                valueColor: AppColors.alertRed,
              ),
              Spacing.height(10),
              OrderSummaryRow(
                label: AppTexts.carbonImpact,
                value: '-\$50.00',
                image: ImagePath.carbon,
                valueColor: AppColors.pinkMagenta,
                labelColor: AppColors.pinkMagenta,
              ),
            ],
          ),
        );
      },
    );
  }
}
