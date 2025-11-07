import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class PaymentController extends GetxController {
  late Razorpay _razorpay;

  @override
  void onInit() {
    super.onInit();

    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);

    debugPrint("✅ Razorpay Initialized");
  }

  /// Open Razorpay Checkout
  void openCheckout({
    required int amount,
    String? name,
    String? email,
    String? contact,
  }) {
    var options = {
      'key': 'rzp_test_R7aKSq3MmQm8zj',
      'amount': amount,
      'name': name ?? 'My App',
      'description': 'Payment for order',
      'prefill': {
        'contact': contact ?? '9123456789',
        'email': email ?? 'test@example.com',
      },
      'external': {
        'wallets': ['paytm']
      }
    };

    debugPrint("🟢 Opening Razorpay Checkout with options: $options");

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('❌ Razorpay Error while opening: $e');
    }
  }

  /// Payment Success Callback
  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    debugPrint("✅ PAYMENT SUCCESS");
    debugPrint("   Payment ID   : ${response.paymentId}");
    debugPrint("   Order ID     : ${response.orderId}");
    debugPrint("   Signature    : ${response.signature}");

    Get.snackbar(
      'Payment Success ✅',
      'Payment ID: ${response.paymentId}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  /// Payment Failure Callback
  void _handlePaymentError(PaymentFailureResponse response) {
    debugPrint("❌ PAYMENT FAILED");
    debugPrint("   Code    : ${response.code}");
    debugPrint("   Message : ${response.message}");

    Get.snackbar(
      'Payment Failed ❌',
      'Reason: ${response.message}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  /// External Wallet Callback
  void _handleExternalWallet(ExternalWalletResponse response) {
    debugPrint("💳 EXTERNAL WALLET SELECTED");
    debugPrint("   Wallet Name : ${response.walletName}");

    Get.snackbar(
      'External Wallet 💳',
      'Selected: ${response.walletName}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  void onClose() {
    _razorpay.clear();
    debugPrint("🧹 Razorpay instance cleared");
    super.onClose();
  }
}
