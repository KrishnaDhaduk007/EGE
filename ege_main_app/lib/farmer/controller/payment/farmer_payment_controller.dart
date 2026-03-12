import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

import '../../../customer/controller/cart_checklist/cart_check_list_controller.dart';
import '../../../razorpay/razorpay_web.dart';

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
    String? orderId,
  }) {
    // Validate amount
    if (amount <= 0) {
      Constant().showCommonSnackBar(message: "Invalid Amount, Payment amount must be greater than 0", isError: true);

      // Get.snackbar(
      //   'Invalid Amount ',
      //   'Payment amount must be greater than 0',
      //   snackPosition: SnackPosition.BOTTOM,
      //   backgroundColor: Colors.red.withOpacity(0.9),
      //   colorText: Colors.white,
      // );
      return;
    }

    if (kIsWeb) {

      RazorpayWeb.openCheckout(
        amount,
        name,
        email,
        contact,
          orderId
      );

      return;
    }


    var options = {
      'key': 'rzp_test_R7aKSq3MmQm8zj',
      'amount': amount,
      'order_id': orderId,
      'currency': 'INR',
      'name': name?.isNotEmpty == true ? name : 'EGE Customer',
      'description': 'Payment for order',
      'prefill': {
        'contact': contact?.isNotEmpty == true ? contact : '9123456789',
        'email': email?.isNotEmpty == true ? email : 'customer@example.com',
      },
      'external': {
        'wallets': ['paytm']
      },
      'theme': {
        'color': '#22c55e'
      },
      'modal': {
        'backdropclose': false,
        'escape': false,
        'handleback': true
      }
    };

    debugPrint("🟢 Opening Razorpay Checkout with options: $options");

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('❌ Razorpay Error while opening: $e');
      Constant().showCommonSnackBar(message: "Payment Error, Unable to open payment gateway. Please try again.", isError: true);

      // Get.snackbar(
      //   'Payment Error ❌',
      //   'Unable to open payment gateway. Please try again.',
      //   snackPosition: SnackPosition.BOTTOM,
      //   backgroundColor: Colors.red.withOpacity(0.9),
      //   colorText: Colors.white,
      // );
    }
  }

  /// Payment Success Callback
  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    debugPrint("✅ PAYMENT SUCCESS");
    debugPrint("   Payment ID   : ${response.paymentId}");
    debugPrint("   Order ID     : ${response.orderId}");
    debugPrint("   Signature    : ${response.signature}");
    CartCheckListController controller = Get.find<CartCheckListController>();
    controller.isCheckoutLoading(false);
    try {
      CartCheckListController cartController = Get.find<CartCheckListController>();
      cartController.isCheckoutLoading(false);
    } catch (e) {
      debugPrint("❌ Error resetting loading state: $e");
    }
    // Show success message immediately
    Get.snackbar(
      'Payment Success ✅',
      'Payment ID: ${response.paymentId}',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.withOpacity(0.9),
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
    );

    try {
      controller.verifyPayment(
        razorpayOrderId: response.orderId!,
        razorpayPaymentId: response.paymentId!,
        razorpaySignature: response.signature!,
          isSubcribe: false
      );
    } catch (e) {
      debugPrint(" Error finding CartCheckListController: $e");
      Get.offAllNamed('/home');
    }
  }

  /// Payment Failure Callback
  void _handlePaymentError(PaymentFailureResponse response) {
    debugPrint("❌ PAYMENT FAILED");
    debugPrint("   Code    : ${response.code}");
    debugPrint("   Message : ${response.message}");

    try {
      CartCheckListController cartController = Get.find<CartCheckListController>();
      cartController.isCheckoutLoading(false);
    } catch (e) {
      debugPrint("❌ Error resetting loading state: $e");
    }

    Get.snackbar(
      'Payment Failed ❌',
      'Reason: ${response.message}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  /// External Wallet Callback
  void _handleExternalWallet(ExternalWalletResponse response) {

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
