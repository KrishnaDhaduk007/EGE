import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:barcode/barcode.dart';
import 'package:barcode_widget/barcode_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class FarmerProductOrderDetailsDialog extends StatelessWidget {
  final String userId;
  final String date;
  final String time;
  final String paymentStatus;
  final String barcode;

  const FarmerProductOrderDetailsDialog({
    super.key,
    required this.userId,
    required this.date,
    required this.time,
    required this.paymentStatus,
    required this.barcode,
  });

  @override
  Widget build(BuildContext context) {

    String barcodeData = barcode;
    try {
      final decoded = jsonDecode(barcode);
      barcodeData = decoded['productId'] ?? barcode;
    } catch (e) {
      barcodeData = barcode;
    }

    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 15),
      backgroundColor: AppColors.backGroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: EdgeInsets.all(16.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with close button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonText(
                  text: 'Product & Order Details',
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.semiBold,
                ),
                InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: const Icon(Icons.close, color: Colors.grey),
                ),
              ],
            ),

            Spacing.height(20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonText(
                  text: 'User ID',
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.medium,
                  color: AppColors.slateGray,
                ),
                CommonText(
                  text: userId,
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.medium,
                ),
              ],
            ),

            Spacing.height(10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonText(
                  text: 'Date',
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.medium,
                  color: AppColors.slateGray,
                ),
                CommonText(
                  text: date,
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.medium,
                ),
              ],
            ),

            Spacing.height(10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonText(
                  text: 'Time',
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.medium,
                  color: AppColors.slateGray,
                ),
                CommonText(
                  text: time,
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.medium,
                ),
              ],
            ),

            Spacing.height(15),

            // Payment Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonText(
                  text: 'Payment Status',
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.medium,
                  color: AppColors.slateGray,
                ),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.mediumGreen,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    child: CommonText(
                      text: "Paid",
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.medium,
                      color: AppColors.pinkMagenta,
                    ),
                  ),
                ),
              ],
            ),

            Spacing.height(25),
            Container(
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: AppColors.gray),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 23.w, vertical: 12.h),
                child: BarcodeWidget(
                  barcode: Barcode.code128(),
                  data: barcodeData,//'1234567890',
                  width: double.infinity,
                  height: 80,
                  drawText: false,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class BarcodeImageWidget extends StatelessWidget {
  final String barcodeBase64;

  const BarcodeImageWidget({super.key, required this.barcodeBase64});

  @override
  Widget build(BuildContext context) {
    String base64String = barcodeBase64;
    if (base64String.startsWith("data:image")) {
      base64String = base64String.split(",").last;
    }

    Uint8List bytes = base64Decode(base64String);

    return Image.memory(
      bytes,
      width: double.infinity,
      height: 80,
      fit: BoxFit.cover,
    );
  }
}

class ProductOrderDetailsDialogNew extends StatefulWidget {
  final String userId;
  final String date;
  final String time;
  // final String paymentStatus;
  final String barcode;

  const ProductOrderDetailsDialogNew({
    super.key,
    required this.userId,
    required this.date,
    required this.time,
    required this.barcode,
  });

  @override
  State<ProductOrderDetailsDialogNew> createState() => _ProductOrderDetailsDialogNewState();
}

class _ProductOrderDetailsDialogNewState extends State<ProductOrderDetailsDialogNew> {
  final GlobalKey _barcodeKey = GlobalKey();
  Future<void> _downloadBarcodeImage() async {
    try {
      var status = await Permission.storage.request();
      if (!status.isGranted) {
        Get.snackbar('Permission Denied', 'Storage permission is required to save images');
        return;
      }

      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );
      RenderRepaintBoundary boundary = _barcodeKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      
      if (byteData == null) {
        Get.back();
        Get.snackbar('Error', 'Failed to capture barcode image');
        return;
      }

      Uint8List bytes = byteData.buffer.asUint8List();
      Directory? downloadsDirectory;
      if (Platform.isAndroid) {
        downloadsDirectory = Directory('/storage/emulated/0/Download');
      } else {
        downloadsDirectory = await getDownloadsDirectory();
      }

      if (downloadsDirectory == null) {
        Get.back();
        Get.snackbar('Error', 'Could not access downloads directory');
        return;
      }

      String fileName = "barcode_${DateTime.now().millisecondsSinceEpoch}.png";
      File file = File('${downloadsDirectory.path}/$fileName');
      await file.writeAsBytes(bytes);

      Get.back();

      if (await file.exists()) {
        Get.snackbar('Success', 'Barcode image saved to Downloads folder');
      } else {
        Get.snackbar('Error', 'Failed to save image');
      }
    } catch (e) {
      Get.back();
      Get.snackbar('Error', 'Failed to download barcode: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 15),
      backgroundColor: AppColors.backGroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: EdgeInsets.all(16.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Header
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CommonText(
                  text: 'Product & Order Details',
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.semiBold,
                ),Spacer(),
                InkWell(
                  onTap: () {
                    _downloadBarcodeImage();
                  },
                  child: const Icon(Icons.download, color: Colors.grey),
                ),
                SizedBox(width: 10,),
                InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: const Icon(Icons.close, color: Colors.grey),
                ),
              ],
            ),

            Spacing.height(20),

            // ✅ User ID
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonText(
                  text: 'User ID',
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.medium,
                  color: AppColors.slateGray,
                ),
                CommonText(
                  text: widget.userId,
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.medium,
                ),
              ],
            ),

            Spacing.height(10),

            // ✅ Date
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonText(
                  text: 'Date',
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.medium,
                  color: AppColors.slateGray,
                ),
                CommonText(
                  text:  widget.date,
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.medium,
                ),
              ],
            ),

            Spacing.height(10),

            // ✅ Time
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonText(
                  text: 'Time',
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.medium,
                  color: AppColors.slateGray,
                ),
                CommonText(
                  text:  widget.time,
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.medium,
                ),
              ],
            ),

            // Spacing.height(15),

            // ✅ Payment Status
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     CommonText(
            //       text: 'Payment Status',
            //       fontSize: AppDimensions.fontMedium,
            //       fontWeight: AppFontWeights.medium,
            //       color: AppColors.slateGray,
            //     ),
            //     Container(
            //       decoration: BoxDecoration(
            //         color: AppColors.mediumGreen,
            //         borderRadius: BorderRadius.circular(8),
            //       ),
            //       child: Padding(
            //         padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            //         child: CommonText(
            //           text: paymentStatus, // 👈 dynamic from API
            //           fontSize: AppDimensions.fontMedium,
            //           fontWeight: AppFontWeights.medium,
            //           color: AppColors.pinkMagenta,
            //         ),
            //       ),
            //     ),
            //   ],
            // ),

            Spacing.height(25),

            RepaintBoundary(
              key: _barcodeKey,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppColors.gray,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 23.w, vertical: 12.h),
                  child: BarcodeImageWidget(
                    barcodeBase64: widget.barcode,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
