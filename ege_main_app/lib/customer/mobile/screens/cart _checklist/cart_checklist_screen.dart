import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/cart_checklist/cart_check_list_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/checkout/detail_checkout_screen.dart';
import 'package:ege_main_app/farmer/screen/product_details/product_details_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';


// ListView.separated(
//   shrinkWrap: true,
//   physics: NeverScrollableScrollPhysics(),
//   itemCount: controller.items.length,
//   separatorBuilder: (context, index) => Padding(
//     padding: EdgeInsets.only(bottom: 10.0.h, top: 5.h),
//     child: Divider(color: AppColors.lightXGray),
//   ),
//   itemBuilder: (context, index) {
//     final item = controller.items[index];
//     final itemId = item['id'];
//
//     return Padding(
//       padding: AppDimensions.paddingHorizontalXMedium,
//       child: Row(
//         children: [
//           // Image container (static - no Obx needed)
//           Container(
//             height: 88.h,
//             width: 88.w,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(8.r),
//               color: Colors.grey[200],
//             ),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(8.r),
//               child: Image.network(
//                 "https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=300&h=200&fit=crop",
//                 fit: BoxFit.cover,
//                 errorBuilder: (context, error, stackTrace) {
//                   return Container(
//                     color: Colors.grey[300],
//                     child: const Icon(Icons.error),
//                   );
//                 },
//               ),
//             ),
//           ),
//           Spacing.width(16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Static content (no Obx needed)
//                 CommonText(
//                   text: item['name'],
//                   fontSize: AppDimensions.fontMedium,
//                   fontWeight: AppFontWeights.bold,
//                 ),
//                 Spacing.height(6),
//                 CommonText(
//                   text: "Quantity: ${item['quantity_text']}",
//                   fontSize: AppDimensions.fontSmall,
//                   fontWeight: AppFontWeights.medium,
//                 ),
//                 Spacing.height(6),
//                 Row(
//                   children: [
//                     // Static price (no Obx needed)
//                     CommonText(
//                       text: "\$${item['price'].toStringAsFixed(2)}",
//                       fontSize: AppDimensions.fontMedium,
//                       fontWeight: AppFontWeights.bold,
//                     ),
//                     Spacer(),
//
//                     // ONLY wrap the quantity controls with Obx
//                     Obx(() {
//                       final currentQuantity = controller.itemQuantities[itemId] ?? 0;
//
//                       return Row(
//                         children: [
//                           // Remove button
//                           GestureDetector(
//                             onTap: () => controller.updateQuantity(itemId, currentQuantity - 1),
//                             child: Container(
//                               width: 24.w,
//                               height: 24.h,
//                               decoration: BoxDecoration(
//                                 border: Border.all(color: AppColors.lightGray),
//                                 borderRadius: BorderRadius.circular(6),
//                               ),
//                               child: Icon(Icons.remove, size: 16, color: AppColors.blueLightGray),
//                             ),
//                           ),
//                           Spacing.width(12),
//                           // Quantity display
//                           CommonText(
//                             text: '$currentQuantity',
//                             fontSize: AppDimensions.fontSmall,
//                             fontWeight: FontWeight.bold,
//                           ),
//                           Spacing.width(12),
//                           // Add button
//                           GestureDetector(
//                             onTap: () => controller.updateQuantity(itemId, currentQuantity + 1),
//                             child: Container(
//                               width: 24.w,
//                               height: 24.h,
//                               decoration: BoxDecoration(
//                                 border: Border.all(color: AppColors.lightGray),
//                                 borderRadius: BorderRadius.circular(6),
//                               ),
//                               child: Icon(Icons.add, size: 16, color: AppColors.buttonColor),
//                             ),
//                           ),
//                         ],
//                       );
//                     }),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   },
// ),

class CartChecklistScreen extends StatefulWidget {
  const CartChecklistScreen({super.key});

  @override
  State<CartChecklistScreen> createState() => _CartChecklistScreenState();
}

class _CartChecklistScreenState extends State<CartChecklistScreen> {
  CartCheckListController cartCheckListController = Get.put(CartCheckListController());
  final CartController cartController = Get.put(CartController());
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
            icon: getSvgImage('notification.svg', color: AppColors.buttonColor),
            onPressed: () {},
          ),
        ],
        title: "Bag",
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Spacing.height(20),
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
                      getSvgImage("ticket-discount.svg",
                          color: AppColors.darkOrange),
                      Spacing.width(8),
                      CommonText(
                        text: '1 Voucher Used',
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.bold,
                      ),
                      Spacer(),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 8.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15.r),
                          border: Border.all(
                            color: AppColors.successGreen,
                          ),
                        ),
                        child: CommonText(
                          text: 'Discount \$10',
                          fontSize: 10,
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
                Obx(
                  () {
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      // itemCount: cartCheckListController.items.length,
                      itemCount: cartController.getCartList.length,
                      separatorBuilder: (context, index) => Padding(
                        padding: EdgeInsets.only(bottom: 10.0.h, top: 5.h),
                        child: Divider(color: AppColors.lightXGray),
                      ),
                      itemBuilder: (context, index) {
                        print("object====${cartController.getCartList.length}");
                        final item = cartController.getCartList[index];

                        final itemId = item.id;

                        return Slidable(
                          endActionPane: ActionPane(
                            motion: const ScrollMotion(),
                            children: [
                              Spacing.width(25),
                              CustomSlidableAction(
                                onPressed: (context) {
                                  cartCheckListController
                                      .addToFavorites(itemId);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text('Added to favorites!')),
                                  );
                                },
                                backgroundColor: AppColors.lightXXGray,
                                borderRadius: BorderRadius.circular(8.r),
                                child: Center(
                                  child: Icon(
                                    Icons.favorite_border,
                                    size: 20.sp, // Bigger icon
                                    color: AppColors.buttonColor,
                                  ),
                                ),
                              ),
                              Spacing.width(12),
                              CustomSlidableAction(
                                onPressed: (context) {
                                  cartController.deleteCartItem(
                                    item.id,
                                    item.product.id,
                                    item.quantity,
                                  );
                                },
                                backgroundColor: AppColors.lightPick,
                                borderRadius: BorderRadius.circular(8.r),
                                child: Center(
                                  child: Icon(
                                    Icons.delete,
                                    size: 20.sp,
                                    color: Colors.red,
                                  ),
                                ),
                              ),
                              Spacing.width(25),
                            ],
                          ),
                          child: InkWell(
                            onTap: () {
                              Get.to(DetailCheckoutScreen());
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
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                        color: Colors.grey[200],
                                      ),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                        // Image.network("https://your-image-base-url.com/${product.images.first}");
                                        child: Image.network(
                                          "https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=300&h=200&fit=crop",
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                            return Container(
                                              color: Colors.grey[300],
                                              child: const Icon(Icons.error),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                    Spacing.width(16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // Static content (no Obx needed)
                                          CommonText(
                                            text: item.product.name,
                                            // text: item['name'],
                                            fontSize: AppDimensions.fontMedium,
                                            fontWeight: AppFontWeights.bold,
                                          ),
                                          Spacing.height(6),
                                          CommonText(
                                            text: "Quantity: ${item.quantity}",
                                            // text: "Quantity: ${item['quantity_text']}",
                                            fontSize: AppDimensions.fontSmall,
                                            fontWeight: AppFontWeights.medium,
                                          ),
                                          Spacing.height(6),
                                          Row(
                                            children: [
                                              CommonText(
                                                text: "\$${item.product.pricePerKg.toStringAsFixed(2)}", // text: "\$${item['price'].toStringAsFixed(2)}",
                                                fontSize:
                                                    AppDimensions.fontMedium,
                                                fontWeight: AppFontWeights.bold,
                                              ),
                                              Spacer(),
                                              Row(
                                                children: [
                                                  GestureDetector(
                                                    // onTap: () => cartCheckListController.updateQuantity(itemId, currentQuantity - 1),
                                                    onTap: () {
                                                      if (item.quantity > 1) {
                                                        cartController
                                                            .putCartData(
                                                                item.id,
                                                                item.product.id,
                                                                item.quantity -
                                                                    1);
                                                      } else {
                                                        cartController
                                                            .deleteCartItem(
                                                                item.id,
                                                                item.product.id,
                                                                item.quantity);
                                                      }
                                                    },
                                                    child: Container(
                                                      width: 24.w,
                                                      height: 24.h,
                                                      decoration: BoxDecoration(
                                                          border: Border.all(
                                                              color: AppColors
                                                                  .lightGray),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(6)),
                                                      child: Icon(Icons.remove,
                                                          size: 16,
                                                          color: AppColors
                                                              .blueLightGray),
                                                    ),
                                                  ),
                                                  Spacing.width(12),
                                                  CommonText(
                                                      text: '${item.quantity}',
                                                      fontSize: AppDimensions
                                                          .fontSmall,
                                                      fontWeight:
                                                          FontWeight.bold),
                                                  Spacing.width(12),
                                                  GestureDetector(
                                                    // onTap: () => cartCheckListController.updateQuantity(itemId, currentQuantity + 1),
                                                    onTap: () {
                                                      cartController
                                                          .putCartData(
                                                              item.id,
                                                              item.product.id,
                                                              item.quantity +
                                                                  1);
                                                    },
                                                    child: Container(
                                                      width: 24.w,
                                                      height: 24.h,
                                                      decoration: BoxDecoration(
                                                        border: Border.all(
                                                            color: AppColors
                                                                .lightGray),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(6.r),
                                                      ),
                                                      child: Icon(Icons.add,
                                                          size: 16.sp,
                                                          color: AppColors
                                                              .buttonColor),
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
                Spacing.height(100),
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
                    text: "You're saving 2.5kg CO₂ on this order",
                    fontSize: 13,
                    backgroundColor: AppColors.pinkMagenta,
                    icon: getSvgImage(
                      "carbon.svg",
                      width: 19,
                      height: 19,
                    ),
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
                            text: 'Total Price',
                            fontSize: AppDimensions.fontSmall,
                            color: AppColors.blueLightGray,
                          ),
                          CommonText(
                            text: '\$96.97',
                            fontSize: AppDimensions.fontLarge,
                            fontWeight: AppFontWeights.bold,
                          ),
                        ],
                      ),
                      CommonButton(
                        width: 150,
                        height: 50,
                        text: "Checkout (3)",
                        fontSize: 13,
                        onPressed: () {
                          // Get.to(CheckoutScreen());
                          _showAvailabilityBottomSheet(context);

                        },
                      ),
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
                text: 'Business Price',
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
                text: 'Order Summary',
                fontSize: AppDimensions.fontXMedium,
                fontWeight: AppFontWeights.bold,
              ),
              Spacing.height(15),
              OrderSummaryRow(
                label: 'Subtotal',
                value: '\$960.97',
              ),
              Spacing.height(10),
              OrderSummaryRow(
                label: 'Discount',
                value: '-\$100.00',
              ),
              Spacing.height(10),
              OrderSummaryRow(
                label: 'Subscription Benefit',
                value: '\$30.00',
              ),
              Spacing.height(10),
              OrderSummaryRow(
                label: 'Delivery Fee',
                value: 'Free',
                valueColor: AppColors.alertRed,
              ),
              Spacing.height(10),
              OrderSummaryRow(
                label: 'Carbon Impact',
                value: '-\$50.00',
                image: "carbon.svg",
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
