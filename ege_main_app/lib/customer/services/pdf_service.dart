import 'package:ege_main_app/customer/models/invoice/invoice_model.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:io';
import '../../utils/images.dart';

class PdfService {
  static Future<void> generateAndDownloadInvoicePdf(InvoiceModel invoice) async {
    final pdf = pw.Document();
    
    final logoImageBytes = await _loadImageBytes("assets/svg_image/${ImagePath.appLogoPinkMagentaSvg}");
    final logoSvgString = await _loadSvgString("assets/svg_image/${ImagePath.appLogoPinkMagentaSvg}");
    
    final pink = PdfColor.fromInt(0xFFDE0C78);
    final textColor = PdfColor(0.2, 0.2, 0.2);
    final grayColor = PdfColor(0.4, 0.4, 0.4);
    final lightGrayColor = PdfColor(0.96, 0.96, 0.96);

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Header
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      if (logoSvgString != null)
                        pw.SvgImage(svg: logoSvgString, width: 40, height: 40)
                      else if (logoImageBytes != null)
                        pw.Image(pw.MemoryImage(logoImageBytes), width: 40, height: 40)

                      else
                        pw.Container(
                          width: 40,
                          height: 40,
                          decoration: pw.BoxDecoration(
                            color: pink,
                            shape: pw.BoxShape.circle,
                          ),
                          child: pw.Center(
                            child: pw.Text(
                              'EGE',
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColor(1, 1, 1),
                              ),
                            ),
                          ),
                        ),
                      pw.SizedBox(height: 15),
                      pw.Text(
                        'INVOICE',
                        style: pw.TextStyle(
                          fontSize: 28,
                          fontWeight: pw.FontWeight.bold,
                          color: pink,
                        ),
                      ),
                      pw.SizedBox(height: 8),
                      pw.Text(
                        'Invoice Number: ${invoice.invoiceNumber}',
                        style: pw.TextStyle(
                          fontSize: 14,
                          color: grayColor,
                        ),
                      ),
                    ],
                  ),

                ],
              ),
              
              pw.SizedBox(height: 24),
              
              pw.Container(
                padding: const pw.EdgeInsets.all(16),
                decoration: pw.BoxDecoration(
                  color: lightGrayColor,
                  borderRadius: pw.BorderRadius.circular(8),
                  border: pw.Border.all(color: PdfColor(0.88, 0.88, 0.88)),
                ),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          AppTexts.totalPayment,
                          style: pw.TextStyle(
                            fontSize: 12,
                            color: grayColor,
                          ),
                        ),
                        pw.SizedBox(height: 4),
                        pw.Text(
                          'Rs.${invoice.totalPayment}',
                          style: pw.TextStyle(
                            fontSize: 18,
                            fontWeight: pw.FontWeight.bold,
                            color: pink,
                          ),
                        ),
                      ],
                    ),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        pw.Text(
                          AppTexts.purchaseTime,
                          style: pw.TextStyle(
                            fontSize: 12,
                            color: grayColor,
                          ),
                        ),
                        pw.SizedBox(height: 4),
                        pw.Text(
                          invoice.purchaseTime,
                          style: pw.TextStyle(
                            fontSize: 14,
                            fontWeight: pw.FontWeight.bold,
                            color: grayColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              pw.SizedBox(height: 24),
              
              // Purchased Items Section
              pw.Text(
                AppTexts.purchasedItem,
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  color: textColor,
                ),
              ),
              pw.SizedBox(height: 12),
              
              // Items List
              ...invoice.items.map((item) => pw.Container(
                margin: const pw.EdgeInsets.only(bottom: 12),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Expanded(
                          child: pw.Text(
                            item.name,
                            style: pw.TextStyle(
                              fontSize: 14,
                              fontWeight: pw.FontWeight.bold,
                              color: textColor,
                            ),
                          ),
                        ),
                        pw.Text(
                          'Rs.${item.price}',
                          style: pw.TextStyle(
                            fontSize: 14,
                            fontWeight: pw.FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      '${AppTexts.quantity}: ${item.quantity}${AppTexts.kgCap}',
                      style: pw.TextStyle(
                        fontSize: 12,
                        color: grayColor,
                      ),
                    ),
                  ],
                ),
              )).toList(),
              
              pw.SizedBox(height: 24),
              
              // Payment Method
              pw.Text(
                AppTexts.paymentMethod,
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  color: textColor,
                ),
              ),
              pw.SizedBox(height: 8),
              pw.Row(
                children: [
                  pw.Text(
                    AppTexts.payment,
                    style: pw.TextStyle(
                      fontSize: 14,
                      color: textColor,
                    ),
                  ),
                  pw.SizedBox(width: 8),
                  pw.Text(
                    invoice.paymentMethod,
                    style: pw.TextStyle(
                      fontSize: 14,
                      fontWeight: pw.FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                ],
              ),
              
              pw.SizedBox(height: 24),
              
              // Order Summary
              pw.Text(
                AppTexts.orderSummary,
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  color: textColor,
                ),
              ),
              pw.SizedBox(height: 12),
              
              // Summary Items
              _buildSummaryRow('Subtotal', 'Rs.${invoice.summary.subtotal}', textColor),
              pw.SizedBox(height: 8),
              _buildSummaryRow(
                'Discount', 
                invoice.summary.discount != "0.00" ? '-Rs.${invoice.summary.discount}' : 'Rs.0.00', 
                textColor
              ),
              pw.SizedBox(height: 8),
              _buildSummaryRow('Subscription Benefit', 'Rs.${invoice.summary.subscriptionBenefit}', textColor),
              pw.SizedBox(height: 8),
              _buildSummaryRow('Delivery Fee', 'Rs.${invoice.summary.deliveryFee}', textColor, PdfColor(1.0, 0.32, 0.32)),
              pw.SizedBox(height: 8),
              _buildSummaryRow('Carbon Impact', 
                invoice.summary.carbonImpact != "0.00" ? '-Rs.${invoice.summary.carbonImpact}' : "Rs.0.00", 
                textColor,
                  PdfColor(1.0, 0.32, 0.32)
              ),
              
              pw.SizedBox(height: 8),
              pw.Divider(color: PdfColor(0.8, 0.8, 0.8)),
              pw.SizedBox(height: 8),
              
              _buildSummaryRow('Order Total', 'Rs.${invoice.summary.orderTotal}', textColor, pink, true),
              
              pw.Spacer(),
              
              // Footer
              pw.Center(
                child: pw.Text(
                  'Thank you for your purchase!',
                  style: pw.TextStyle(
                    fontSize: 12,
                    color: grayColor,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );

    final bytes = await pdf.save();

// Real system Downloads folder
    final downloadsDir = Directory('/storage/emulated/0/Download');

    if (!await downloadsDir.exists()) {
      await downloadsDir.create(recursive: true);
    }

    final file = File(
      '${downloadsDir.path}/invoice_${invoice.invoiceNumber}.pdf',
    );

    await file.writeAsBytes(bytes);

    Constant().showCommonSnackBar(
      message: 'Invoice saved to Downloads folder!',
      isError: false,
    );
  }

  static Future<String?> _loadSvgString(String assetPath) async {
    try {
      final byteData = await rootBundle.load(assetPath);
      return String.fromCharCodes(byteData.buffer.asUint8List());
    } catch (e) {
      print('Error loading SVG from $assetPath: $e');
      return null;
    }
  }

  static Future<Uint8List?> _loadImageBytes(String assetPath) async {
    try {
      // For SVG files, we need to convert them first
      if (assetPath.endsWith('.svg')) {
        // Try to load as PNG instead - you should have a PNG version of your logo
        final pngPath = assetPath.replaceAll('.svg', '.png');
        try {
          final byteData = await rootBundle.load(pngPath);
          return byteData.buffer.asUint8List();
        } catch (e) {
          print('PNG version not found, trying SVG fallback: $e');
          // If PNG doesn't exist, return null to use fallback
          return null;
        }
      } else {
        // Load PNG files normally
        final byteData = await rootBundle.load(assetPath);
        return byteData.buffer.asUint8List();
      }
    } catch (e) {
      print('Error loading image from $assetPath: $e');
      return null;
    }
  }

  static pw.Widget _buildSummaryRow(String label, String value, PdfColor textColor, 
      [PdfColor? valueColor, bool isBold = false]) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Text(
          label,
          style: pw.TextStyle(
            fontSize: isBold ? 14 : 12,
            fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
            color: textColor,
          ),
        ),
        pw.Text(
          value,
          style: pw.TextStyle(
            fontSize: isBold ? 14 : 12,
            fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
            color: valueColor ?? textColor,
          ),
        ),
      ],
    );
  }
}
