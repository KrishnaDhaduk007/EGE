import 'package:ege_main_app/customer/controller/my_order/my_order_controller.dart';
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/web/widgets/c_profile_details_widget.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_payment_info_card.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_shipping_info_card.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../utils/images.dart';
import '../../../controller/cart/cart_controller.dart';
import '../../../controller/invoice/invoice_controller.dart';
import '../../../web_updated/c_web_widget/c-web_produc_recommendations.dart';
import '../../../web_updated/c_web_widget/c_web_common_header_widget.dart';
import '../../../web_updated/controller/home/c_web_home_controller.dart';
import '../../../widgets/common_button_widget.dart';
import '../../../widgets/constant_widget.dart';

class CustomerWebInvoiceScreen extends StatefulWidget {
  const CustomerWebInvoiceScreen({super.key, required this.orderId});
  final String orderId;

  @override
  State<CustomerWebInvoiceScreen> createState() => _CustomerWebInvoiceScreenState();
}

class _CustomerWebInvoiceScreenState extends State<CustomerWebInvoiceScreen> {
  final MyOrderController myOrderController = Get.put(MyOrderController());
  final ProductSearchController searchController = Get.put(ProductSearchController());
  final WishListController wishListController = Get.put(WishListController());
  final InvoiceController invoiceController = Get.put(InvoiceController());
  final CartController cartController = Get.put(CartController());
  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());

  @override
  void initState() {
    invoiceController.getInvoiceData(orderId: widget.orderId);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          backgroundColor: AppColors.backGroundColor,
          body: SingleChildScrollView(
            child: Column(
              children: [
                CommonHeaderWidget(
                  isTopBanner: true,
                ),
                Spacing.height(34),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      CommonText(
                        text: AppTexts.invoice,
                        fontSize: AppDimensions.fontXLarge32,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.buttonColor,
                      ),
                      Spacing.height(50),
                       Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(child: _buildLeftSection()),
                                Spacing.width(50),
                                Expanded(child: _buildRightSection()),
                                Spacing.width(50),

                                Obx(() {
                                  final products = cWebHomeController.productTypeList
                                      .map((p) => {
                                    'id': p.id ?? '',
                                    'name': p.name ?? '',
                                    'image': (p.images != null && p.images!.isNotEmpty) ? p.images!.first : '',
                                    'weight': p.weight ?? '0 kg',
                                    'price': (p.displayPrice != null && p.displayPrice != 0)
                                        ? '₹${p.displayPrice!.toStringAsFixed(2)}'
                                        : (p.pricePerKg != null && p.pricePerKg != 0)
                                        ? '₹${p.pricePerKg!.toStringAsFixed(2)}'
                                        : '₹0.00',
                                    'mrp': p.mrp ?? '00',
                                    'discount': p.offer ?? '00',
                                    'offer': p.offer ?? '00',
                                    'rating': p.averageRating?.toString() ?? '0.0',
                                    'isLiked': p.isLiked?.toString() ?? 'false',
                                  })
                                      .toList();

                                  return ProductRecommendationsView(
                                    cartController: cartController,
                                    wishlistController: wishListController,
                                    cWebHomeController: cWebHomeController,
                                    productsOverride: products,
                                    showHeader: false,
                                    showLastWidget: false,
                                    isLoading: cWebHomeController.isProductTypeLoading.value,
                                    isAddToBagLoading: cartController.isAddToCartLoading.value,
                                    onAddToBag: (product) {
                                      if (product['id'] != null && product['id'].toString().isNotEmpty) {
                                        cartController.postCartData(productId: (product['id'] ?? ""));
                                      }
                                    },
                                    onFavorite: (product) {
                                      if (product['id'] != null && product['id'].toString().isNotEmpty) {
                                        final productId = product['id']!;
                                        if (product['isLiked'] == 'false') {
                                          wishListController.addToWishlist(productId, onSuccess: (wishlistItemId) {
                                            cWebHomeController.getProductsByType(cWebHomeController.selectedProductType.value);
                                          });
                                        } else {
                                          wishListController.removeFromWishList(productId: product["id"] ?? '');
                                          cWebHomeController.getProductsByType(cWebHomeController.selectedProductType.value);
                                        }
                                      }
                                    },
                                  );
                                }),
                              ],
                            ),
                      Spacing.height(90),
                       CommonWebFooter(padding: EdgeInsets.zero),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRightSection() {
    return  Obx(() {
      if(invoiceController. isInvoiceLoading.value){
        return CommonLoader();
      }
      return Column(
        children: [
          ProfileDetailsWidget(
            invoiceNumber: "${invoiceController.getInvoiceList.value?.invoiceNumber}",
            totalPayment: '₹${invoiceController.getInvoiceList.value?.totalPayment}',
            purchaseTime: '${invoiceController.getInvoiceList.value?.purchaseTime}',
            purchasedItems: invoiceController.getInvoiceList.value?.items.map((e) {
              return {
                'name': e.name, // change according to your model
                'quantity': 'Quantity: ${e.quantity} kg',
                'price': '₹${e.price}',
                'hasLowCarbonIcon': true,
              };
            }).toList() ?? [],
            paymentMethod: '${invoiceController.getInvoiceList.value?.paymentMethod}',

            orderSummary: {
              'Subtotal': '₹${invoiceController.getInvoiceList.value?.summary.subtotal}',
              'Discount': '₹${invoiceController.getInvoiceList.value?.summary.discount}',
              'Subscription Benefit': '₹${invoiceController.getInvoiceList.value?.summary.subscriptionBenefit}',
              'Delivery Fee': '${invoiceController.getInvoiceList.value?.summary.deliveryFee}',
              'Carbon Impact': '₹${invoiceController.getInvoiceList.value?.summary.carbonImpact}',
            },
            orderTotal: '₹${invoiceController.getInvoiceList.value?.summary.orderTotal}',
          ),
          Spacing.height(40),
          CommonButton(
            text: AppTexts.trackOrder,
            width: double.infinity,
            backgroundColor: AppColors.buttonColor,
            textColor: AppColors.backGroundColor,
            onPressed: () {
            },
          ),
        ],
      );
    },);
  }

  Widget _buildLeftSection() {
    return Obx(() {
      if(invoiceController. isInvoiceLoading.value){
        return CommonLoader();
      }
      return  Column(
        children: [
          Column(
      children: List.generate( invoiceController.getInvoiceList.value!.items.length, (index) {
        final item = invoiceController.getInvoiceList.value!.items[index];
        return Padding(
          padding: EdgeInsets.symmetric(
              vertical: AppDimensions.paddingMedium - 4),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20.r),
                    child: SizedBox(
                      width: 74.w,
                      height: 130.h,
                      child: Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                        fit: BoxFit.fill,
                        errorBuilder: (context, error, stackTrace) {
                          return Image.network(
                              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqfRfZnTFQeA68wMO71A35DizJ4z89-r0UYg&s',
                              fit: BoxFit.fill);
                        },
                      ),
                    ),
                  ),
                  Spacing.width(16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CommonText(
                                text: item.name,
                                fontSize: AppDimensions.fontLarge,
                                fontWeight: AppFontWeights.bold,
                                color: AppColors.buttonColor),
                            Spacing.width(4),
                            getSvgImage(ImagePath.lowCarbonGreenSvg,
                                height: 34.h,
                                width: 34.w,
                                color: AppColors.greenColor),
                          ],
                        ),
                        Spacing.height(4),
                        CommonText(
                            text: item.quantity ?? '',
                            fontSize: AppDimensions.fontMedium,
                            color: AppColors.buttonColor,
                            fontWeight: AppFontWeights.bold),
                        Spacing.height(16),
                        CommonText(
                            text: item.price ?? '',
                            fontSize: AppDimensions.fontLarge - 2,
                            fontWeight: AppFontWeights.bold,
                            color: AppColors.buttonColor),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            child: Container(
                              padding: EdgeInsets.all(
                                  AppDimensions.paddingSmall),
                              decoration: BoxDecoration(
                                  color: AppColors.lightXXGray,
                                  borderRadius:
                                  BorderRadius.circular(10.r)),
                              child: Icon(
                                  Icons.favorite_border,
                                  size: 25.r,
                                  color: AppColors.buttonColor),
                            ),
                          ),
                        ],
                      ),
                      Spacing.height(50),
                      CommonButton(
                        width: 140,
                        height: 40,
                        backgroundColor: AppColors.darkGreen,
                        text: "Check Product",
                        fontSize: 10,
                        rightIcon: Padding(
                          padding: const EdgeInsets.only(left: 25),
                          child: Icon(Icons.arrow_right_alt_outlined,color: AppColors.backGroundColor,),
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      }),
      ),
          Spacing.height(15),
          Divider(color: AppColors.lightGray),
          Spacing.height(15),
          CWebShippingInfoCard(
            shipmentTitle: 'Shipment',
            shipmentValue: 'Payment Information',
            receiptTitle: 'Receipt',
            receiptValue: '${invoiceController.getInvoiceList.value?.invoiceNumber}',
            deliveryAddressTitle: 'Delivery Address',
            deliveryAddressValue: 'Home',
          ),
          Spacing.height(18),
         CWebPaymentSummaryCard(
      paymentMethod: '${invoiceController.getInvoiceList.value?.paymentMethod}',
      subtotal: '₹${invoiceController.getInvoiceList.value?.summary.subtotal}',
      discount: '₹${invoiceController.getInvoiceList.value?.summary.discount}',
      subscriptionBenefit: '₹${invoiceController.getInvoiceList.value?.summary.subscriptionBenefit}',
      deliveryFee: '${invoiceController.getInvoiceList.value?.summary.deliveryFee}',
      carbonImpact: '₹${invoiceController.getInvoiceList.value?.summary.carbonImpact}',
      total: '₹${invoiceController.getInvoiceList.value?.summary.orderTotal}',
      )
        ],
      );
    },);
  }
}
