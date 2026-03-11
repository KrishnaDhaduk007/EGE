import 'dart:js' as js;

class RazorpayWeb {
  static void openCheckout(
      int amount,
      String? name,
      String? email,
      String? contact,
      String? orderId,
      ) {
    final options = js.JsObject.jsify({
      'key': 'rzp_test_R7aKSq3MmQm8zj',
      'amount': amount,
      'order_id': orderId,
      'currency': 'INR',
      'name': (name?.isNotEmpty == true) ? name : 'EGE Customer',
      'description': 'Payment for order',
      'prefill': {
        'contact': (contact?.isNotEmpty == true) ? contact : '9123456789',
        'email': (email?.isNotEmpty == true) ? email : 'customer@example.com',
      },
      'theme': {'color': '#22c55e'},
      'modal': {
        'backdropclose': false,
        'escape': false,
        'handleback': true,
      },
    });

    js.context.callMethod('openRazorpay', [options]);
  }
}