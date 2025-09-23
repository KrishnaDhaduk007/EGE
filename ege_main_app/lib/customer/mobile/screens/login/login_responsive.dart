import 'package:ege_main_app/customer/mobile/screens/checkout/detail_checkout_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/login/mobile_login_screen_1.dart';
import 'package:ege_main_app/customer/mobile/screens/profile/transaction_screen.dart';
import 'package:ege_main_app/customer/web_updated/screens/c_web_home_screen.dart';
import 'package:ege_main_app/customer/web_updated/screens/store/c_web_store_screen.dart';
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../web/screen/order/c_web_order_details_screen.dart';
import '../../../web_updated/screens/transaction/c_web_transaction_screen.dart';
import '../order_waiting_payment/my_order_screen.dart';
import '../profile/carbon_Impact_screen.dart';
import 'login_web.dart';

class LoginResponsive extends StatelessWidget {
  const LoginResponsive({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (context) => const MobileLoginScreen1(),
      // desktop: (context) => const WebUpdatedHomeScreen(),
      // desktop: (context) => const CWebStoreScreen(),
      // desktop: (context) => const CWishlistBagScreen(),
      // desktop: (context) => const MyOrderScreen(),
      // desktop: (context) =>  TransactionScreen(),
      // desktop: (context) =>  CWebTransactionScreen(),
      desktop: (context) =>  CarbonImpactScreen(),
      // desktop: (context) => const CWebMyOrderDetailsScreen(),
      tablet: (context) => const LoginWeb(),
      // desktop: (context) => const LoginWeb(),
      // tablet: (context) => const LoginWeb(),
    );
  }
}
