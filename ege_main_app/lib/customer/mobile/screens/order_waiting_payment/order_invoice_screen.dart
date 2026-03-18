import 'package:ege_main_app/customer/controller/invoice/invoice_controller.dart';
import 'package:ege_main_app/customer/services/pdf_service.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_payment_info_card.dart';
import 'package:ege_main_app/farmer/screen/product_details/farmer_product_order_details_dialog.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OrderInvoiceScreen extends StatefulWidget {
  final String orderId;
  const OrderInvoiceScreen({super.key, required this.orderId});

  @override
  State<OrderInvoiceScreen> createState() => _OrderInvoiceScreenState();
}

class _OrderInvoiceScreenState extends State<OrderInvoiceScreen> {
  final InvoiceController invoiceController = Get.put(InvoiceController());

  @override
  void initState() {
    super.initState();
    invoiceController.getInvoiceData(orderId: widget.orderId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightXXGray,
      appBar: CommonAppBar(
        showGradient: true,
        backgroundColor: AppColors.lightXXGray,
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        actions: [
          Container(
            padding: EdgeInsets.all(6.r),
            decoration: BoxDecoration(color: AppColors.backGroundColor, shape: BoxShape.circle),
            child: InkWell(
              splashColor: Colors.transparent,
              onTap: () async {
                final invoice = invoiceController.getInvoiceList.value;
                if (invoice != null) {
                  await PdfService.generateAndDownloadInvoicePdf(invoice);
                }
              },
              child: getSvgImage(ImagePath.downloadSvg, color: AppColors.darkOrange, width: 22.w, height: 22.h),
            ),
          ),
          Spacing.width(15)
        ],
        title: AppTexts.invoice,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppDimensions.paddingAllXMedium,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(color: AppColors.backGroundColor, borderRadius: BorderRadius.circular(16.r)),
                child: Padding(
                  padding: AppDimensions.paddingAllXMedium,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommonText(
                                text: AppTexts.invoiceNumber,
                                fontSize: AppDimensions.fontSmall,
                                fontWeight: AppFontWeights.semiBold,
                                color: AppColors.blueLightGray,
                              ),
                              Obx(() => CommonText(
                                text: invoiceController.getInvoiceList.value?.invoiceNumber ?? '-',
                                fontSize: AppDimensions.fontXMedium,
                                fontWeight: AppFontWeights.bold,
                              )),
                            ],
                          ),
                          Spacer(),
                          Container(
                            padding: EdgeInsets.all(15.r),
                            decoration: BoxDecoration(color: AppColors.lightXXGray, shape: BoxShape.circle),
                            child: getSvgImage(ImagePath.receiptTextSvg, color: AppColors.buttonColor),
                          ),
                        ],
                      ),
                      Spacing.height(15),
                      Container(
                        margin: EdgeInsets.only(bottom: 15.h),
                        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
                        decoration: BoxDecoration(
                          color: AppColors.backGroundColor,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: AppColors.lightGray,
                          ),
                        ),
                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CommonText(
                                  text: AppTexts.totalPayment,
                                  fontSize: AppDimensions.fontSmall,
                                  fontWeight: AppFontWeights.medium,
                                  color: AppColors.blueLightGray,
                                ),
                                Spacing.height(3),
                                Obx(() => CommonText(
                                  text: '₹${invoiceController.getInvoiceList.value?.totalPayment ?? '0'}',
                                  fontSize: AppDimensions.fontMedium,
                                  fontWeight: AppFontWeights.bold,
                                  color: AppColors.buttonColor,
                                )),
                              ],
                            ),
                            Spacer(),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                CommonText(
                                  text: AppTexts.purchaseTime,
                                  fontSize: AppDimensions.fontSmall,
                                  fontWeight: AppFontWeights.medium,
                                  color: AppColors.blueLightGray,
                                ),
                                Spacing.height(3),
                                Obx(() => CommonText(
                                  text: invoiceController.getInvoiceList.value?.purchaseTime ?? '-',
                                  fontSize: AppDimensions.fontMedium,
                                  fontWeight: AppFontWeights.bold,
                                  color: AppColors.buttonColor,
                                )),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Obx(() {
                        if (invoiceController.getInvoiceList.value?.barcode != null) {
                          return Container(
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.r), color: AppColors.lightGray.withOpacity(0.5)),
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 16.w),
                              child: BarcodeImageWidget(barcodeBase64: "${invoiceController.getInvoiceList.value?.barcode}"),
                            ),
                          );
                        } else {
                          return SizedBox.shrink();
                        }
                      }),
                      Spacing.height(20),
                      CommonText(
                        text: AppTexts.purchasedItem,
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: AppFontWeights.bold,
                      ),
                      Spacing.height(10),
                      Obx(() {
                        final items = invoiceController.getInvoiceList.value?.items ?? [];
                        return Column(
                          children: items.asMap().entries.map((entry) {
                            final index = entry.key;
                            final item = entry.value;
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (index > 0) Spacing.height(12),
                                OrderSummaryRow(
                                  label: item.name,
                                  value: '₹${item.price}',
                                  fontSize: AppDimensions.fontSmall,
                                  labelColor: AppColors.buttonColor,
                                ),
                                Spacing.height(3),
                                CommonText(
                                  text: "${AppTexts.quantity}: ${item.quantity}${AppTexts.kgCap}",
                                  fontSize: AppDimensions.fontSmall,
                                  fontWeight: AppFontWeights.medium,
                                  color: AppColors.blueLightGray,
                                ),
                              ],
                            );
                          }).toList(),
                        );
                      }),
                      Spacing.height(24),
                      CommonText(
                        text: AppTexts.paymentMethod,
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: AppFontWeights.bold,
                      ),
                      Spacing.height(8),
                      Obx(() => OrderSummaryRow(
                        label: AppTexts.payment,
                        value: "${invoiceController.getInvoiceList.value?.paymentMethod ?? '-'}",
                        endImage: ImagePath.upi,
                      )),
                      Spacing.height(24),
                      CommonText(
                        text: AppTexts.orderSummary,
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: AppFontWeights.bold,
                      ),
                      Spacing.height(15),
                      Obx(() => OrderSummaryRow(
                        label: AppTexts.subTotal,
                        value: '₹${invoiceController.getInvoiceList.value?.summary.subtotal ?? '0.00'}',
                      )),
                      Spacing.height(10),
                      Obx(() {

                        return OrderSummaryRow(
                          label: AppTexts.discount,
                          value: invoiceController.getInvoiceList.value?.summary.discount != "0.00"
                              ? '-₹${invoiceController.getInvoiceList.value?.summary.discount}' : '₹0.00',
                        );
                      }),
                      Spacing.height(10),
                      Obx(() => OrderSummaryRow(
                        label: AppTexts.subscriptionBenefit,
                        value: '₹${invoiceController.getInvoiceList.value?.summary.subscriptionBenefit ?? '0.00'}',
                      )),
                      Spacing.height(10),
                      Obx(() => OrderSummaryRow(
                        label: AppTexts.deliveryFee,
                        value: '${invoiceController.getInvoiceList.value?.summary.deliveryFee ?? '0.00'}',
                        valueColor: AppColors.alertRed,
                      )),
                      Spacing.height(10),
                      Obx(() => OrderSummaryRow(
                        label: AppTexts.carbonImpact,
                        value: invoiceController.getInvoiceList.value?.summary.carbonImpact != "0.00" ?  '-₹${invoiceController.getInvoiceList.value?.summary.carbonImpact}' : "0.00",
                        image: ImagePath.carbon,
                        valueColor: AppColors.pinkMagenta,
                        labelColor: AppColors.pinkMagenta,
                      )),
                      // Spacing.height(10),
                      Spacing.height(5),
                      Divider(color: AppColors.darkGray.withOpacity(0.4)),
                      Spacing.height(5),
                      Obx(() => OrderSummaryRow(
                        label: AppTexts.orderTotal,
                        value: '₹${invoiceController.getInvoiceList.value?.summary.orderTotal ?? '0.00'}',
                        valueColor: AppColors.buttonColor,
                        labelColor: AppColors.buttonColor,
                      )),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
