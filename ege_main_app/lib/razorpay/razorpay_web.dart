import 'dart:js' as js;

class RazorpayWeb {
  static void openCheckout(
      int amount,
      String? name,
      String? email,
      String? contact,
      ) {
    var options = {
      'key': 'rzp_test_R7aKSq3MmQm8zj',
      'amount': amount,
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
    js.context.callMethod('openRazorpay', [options]);
  }
}