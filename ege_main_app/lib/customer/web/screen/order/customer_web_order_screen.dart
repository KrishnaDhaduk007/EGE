import 'package:ege_main_app/customer/controller/my_order/my_order_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/wishlish/favorite_screen.dart';
import 'package:ege_main_app/customer/web/screen/profile/customer_web_profile_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../delivery/controller/delivery/delivery_controller.dart';
import '../../../../delivery/controller/history/delivery_history_controller.dart';
import '../../../../delivery/model/history/delivery_history_model.dart';
import '../../../../delivery/widgets/delivery_review_sheet.dart';
import '../../../../utils/app_texts.dart';
import '../../../../widgets/common_loader/common_loader.dart';
import '../../../../widgets/no_data/no_data_found.dart';
import '../../../web_updated/c_web_widget/c_web_common_header_widget.dart';
import '../../../widgets/common_web_footer.dart';
import '../invoice/customer_web_invoice_screen.dart';
import 'customer_web_order_details_screen.dart';

final MyOrderController myOrderController = Get.put(MyOrderController());

class CustomerWebMyOrderScreen extends StatefulWidget {
  const CustomerWebMyOrderScreen({super.key});

  @override
  State<CustomerWebMyOrderScreen> createState() =>
      _CustomerWebMyOrderScreenState();
}

class _CustomerWebMyOrderScreenState extends State<CustomerWebMyOrderScreen> {
  final HistoryController historyController = Get.put(HistoryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            CommonHeaderWidget(
              isTopBanner: true,
              onPressed: () {
                Get.to(CustomerWebProfileScreen());
              },
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CommonText(
                        text: AppTexts.myOrder,
                        fontSize: AppDimensions.fontMedium,
                        color: AppColors.buttonColor,
                        fontWeight: AppFontWeights.bold,
                      ),
                      Spacing.height(20),
                      SizedBox(width: Get.width / 2.8),
                      ...myOrderController.filters.asMap().entries.map((entry) {
                        int index = entry.key;
                        var filter = entry.value;
                        return Obx(() => Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: FilterButton(
                                label: filter['label'],
                                icon: filter['icon'],
                                isHighlighted: myOrderController
                                        .selectedFilterIndex.value ==
                                    index,
                                onTap: () {
                                  myOrderController.selectedFilterIndex.value =
                                      index;
                                },
                              ),
                            ));
                      }).toList(),
                    ],
                  ),
                  Spacing.height(20),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final w = constraints.maxWidth;

                      int crossAxisCount;
                      if (w >= 1400) {
                        crossAxisCount = 4;
                      } else if (w >= 1200) {
                        crossAxisCount = 4;
                      } else if (w >= 900) {
                        crossAxisCount = 3;
                      } else if (w >= 600) {
                        crossAxisCount = 2;
                      } else {
                        crossAxisCount = 1;
                      }
                      final childAspectRatio = 1.4;
                      return Obx(
                        () {
                          List<DeliveryHistoryModel> filteredOrders =
                              myOrderController.filterOrdersByStatus(
                                  historyController.deliveryHistory);

                          if (historyController.isHistoryLoading.value) {
                            return Padding(
                                padding: EdgeInsets.all(20),
                                child: Center(child: CommonLoader()));
                          }

                          if (historyController.deliveryHistory.isEmpty ||
                              filteredOrders.isEmpty) {
                            return Center(
                                child: NoDataFound(
                                    message: AppTexts.noOrdersFound));
                          }

                          return GridView.builder(
                            shrinkWrap: true,

                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: filteredOrders.length,
                            padding: EdgeInsets.zero,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: crossAxisCount,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: childAspectRatio,
                            ),
                            itemBuilder: (_, i) =>
                                OrderCard(deliveryHistory: filteredOrders[i]),
                          );
                        },
                      );
                    },
                  ),
                  Spacing.height(40),
                  Padding(
                    padding: EdgeInsets.only(
                        left: Get.width * 0.05,
                        right: Get.width * 0.05,
                        bottom: Get.width * 0.01),
                    child: CommonWebFooter(padding: EdgeInsets.zero),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OrderCard extends StatelessWidget {
  OrderCard({super.key, required this.deliveryHistory});

  final MyOrderController myOrderController = Get.put(MyOrderController());
  final DeliveryHistoryModel deliveryHistory;

  final TextEditingController _writeReviewController = TextEditingController();
  final DeliveryController deliveryController = Get.put(DeliveryController());

  int get filter => myOrderController.selectedFilterIndex.value;

  String getButtonText() {
    if (filter == 2) return deliveryHistory.status;
    if (filter == 1) return AppTexts.addReview;
    if (filter == 0) return AppTexts.trackOrder;
    return AppTexts.viewDetails;
  }

  @override
  Widget build(BuildContext context) {
    final product = deliveryHistory.products.isNotEmpty
        ? deliveryHistory.products.first
        : null;
    return GestureDetector(
      onTap: () {
        Get.to(() => CustomerWebInvoiceScreen(orderId: deliveryHistory.id));
      },
      child: Container(
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
            border: Border.all(color: AppColors.lightGray),
            borderRadius: BorderRadius.circular(16.r)),
        child: Column(
          children: [
            Row(
              children: [
                Icon(
                  Icons.store,
                  size: 15.sp,
                  color: Colors.grey,
                ),
                Spacing.width(12),
                Expanded(
                  child: CommonText(
                    text: product?.name ?? '-',
                    fontSize: AppDimensions.fontNenoSmall,
                    fontWeight: AppFontWeights.bold,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Obx(
                  () {
                    return Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: myOrderController.getStatusBgColor(),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: CommonText(
                        text: myOrderController.getStatusText(),
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: AppFontWeights.bold,
                        color: myOrderController.getStatusTextColor(),
                      ),
                    );
                  },
                ),
              ],
            ),
            Spacing.height(10),
            Divider(color: AppColors.lightGray),
            Spacing.height(5),
            Row(
              children: [
                Container(
                  width: 69.w,
                  height: 72.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey[200],
                  ),
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: product != null && product.image.isNotEmpty
                          ? Image.network(
                              product.image,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.error),
                            )
                          : getAssetImage(
                              "mushrooms.png",
                              boxFit: BoxFit.cover,
                            )),
                ),
                Spacing.width(16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonText(
                        text: product?.name ?? '-',
                        fontSize: AppDimensions.fontNenoSmall,
                        fontWeight: AppFontWeights.bold,
                      ),
                      Spacing.height(4),
                      CommonText(
                        text: '${AppTexts.quantity}: ${product?.qty ?? 0}',
                        fontSize: AppDimensions.fontNenoSmall,
                        fontWeight: AppFontWeights.medium,
                      ),
                      Spacing.height(5),
                      CommonText(
                        text: '₹${product?.price.toStringAsFixed(2) ?? '0.00'}',
                        fontSize: AppDimensions.fontNenoSmall,
                        fontWeight: AppFontWeights.bold,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Spacing.height(15),
            Obx(
              () {
                return myOrderController.selectedFilterIndex.value == 2
                    ? Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommonText(
                                text: 'Canceled date',
                                fontSize: AppDimensions.fontNenoSmall,
                                color: AppColors.blueLightGray,
                              ),
                              const SizedBox(height: 4),
                              CommonText(
                                text: 'July 23, 2025',
                                fontSize: AppDimensions.fontNenoSmall,
                                fontWeight: AppFontWeights.bold,
                              ),
                            ],
                          ),
                          // Spacer(),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              CommonText(
                                text: 'Order Total',
                                fontSize: AppDimensions.fontNenoSmall,
                                color: AppColors.blueLightGray,
                              ),
                              const SizedBox(height: 4),
                              CommonText(
                                text:
                                    '₹${product?.price.toStringAsFixed(2) ?? '0.00'}',
                                fontSize: AppDimensions.fontNenoSmall,
                                fontWeight: AppFontWeights.bold,
                              ),
                            ],
                          ),
                        ],
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommonText(
                                text: 'Order Total',
                                fontSize: AppDimensions.fontNenoSmall,
                                color: AppColors.blueLightGray,
                              ),
                              const SizedBox(height: 4),
                              CommonText(
                                text:
                                    '₹${product?.price.toStringAsFixed(2) ?? '0.00'}',
                                fontSize: AppDimensions.fontNenoSmall,
                                fontWeight: AppFontWeights.bold,
                              ),
                            ],
                          ),
                          Obx(
                            () {
                              return CommonButton(
                                width: 100,
                                height: 40,
                                backgroundColor: AppColors.pinkMagenta,
                                text: getButtonText(),
                                fontSize: 10,
                                onPressed: () {
                                  if (getButtonText() == AppTexts.addReview) {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return Dialog(
                                          clipBehavior: Clip.antiAlias,
                                          backgroundColor: AppColors.backGroundColor,insetPadding: EdgeInsets.symmetric(horizontal: 400,vertical: 40),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(45.r)),
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: DeliveryReviewSheet(
                                              products: product!,
                                              isReviewLoading: false,
                                              writeReviewController: _writeReviewController,
                                              reviewOnPressed: (photo, reviewText) {
                                                if(reviewText.isEmpty) {
                                                  Constant().showCommonSnackBar(message: "Please write a review before submitting", isError: true);
                                                  return;
                                                }
                                                deliveryController.submitDeliveryReview(orderId: deliveryHistory.id ?? "", review: reviewText, photo: photo);
                                              },
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  }else if(getButtonText() == AppTexts.trackOrder){
                                    Get.to(() => CustomerWebMyOrderDetailsScreen(orderId: deliveryHistory.id ?? "",));
                                  }

                                  },
                              );
                            },
                          ),
                        ],
                      );
              },
            ),
          ],
        ),
      ),
    );
  }
}
