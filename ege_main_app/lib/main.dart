import 'package:ege_main_app/config.dart';
import 'package:ege_main_app/customer/mobile/screens/cart%20_checklist/cart_checklist_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/category/c_category_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/category/sub_category_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/checkout/add_debit_card_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/checkout/add_upi.dart';
import 'package:ege_main_app/customer/mobile/screens/checkout/checkout_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/checkout/detail_checkout_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/checkout/select_payment_method_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/login/login_responsive.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/c_live_tracking_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/my_order_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/order_detail_invoice_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/order_detail_order_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/order_detail_tracking_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/promo_select_promo_available_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/profile/carbon_Impact_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/profile/mobile_profile_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/profile/transaction_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/address/address_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/notification/notification_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/notification/push_notification_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/settings_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/splash/splash_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/subscription/c_manage_subscription_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/subscription/subscription_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/wishlish/c_wishlist_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/wishlish/favorite_screen.dart';
import 'package:ege_main_app/customer/states/payment_%20success_widget.dart';
import 'package:ege_main_app/customer/web/screen/profile/c_web_profile_screen.dart';
import 'package:ege_main_app/customer/web/screen/subscription/c_web_subscription_vitamins_details_screen.dart';
import 'package:ege_main_app/customer/web/screen/web_customer_home_screen.dart';
import 'package:ege_main_app/customer/web_updated/screens/c_web_home_screen.dart';
import 'package:ege_main_app/customer/widgets/c_common_bottom_nav.dart';
import 'package:ege_main_app/delivery/screen/bank/d_add_bank_screen.dart';
import 'package:ege_main_app/delivery/screen/delivery_zone/delivery_zone_screen.dart';
import 'package:ege_main_app/farmer/screen/home/f_home_screen.dart';
import 'package:ege_main_app/farmer/screen/login/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sizer/sizer.dart';
import 'delivery/widgets/d_common_bottom_nav.dart';

// void main() {
//   SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
//     statusBarColor: Colors.transparent,
//     statusBarIconBrightness: Brightness.dark,
//   ));
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//       designSize: kIsWeb ? const Size(1440, 1024) : const Size(375, 812),
//       builder: (context, child) => GetMaterialApp(
//         debugShowCheckedModeBanner: false,
//         title: 'EGE App',
//         theme: ThemeData(
//           primarySwatch: Colors.green,
//         ),
//         home: kIsWeb ? const LoginResponsive() : const SplashScreen(),
//         // home: MainScreen(),
//       ),
//     );
//   }
// }

/// todo : new add code
// import 'package:flutter/material.dart';
// import 'package:flutter/foundation.dart'; // for kIsWeb
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'widgets/c_common_bottom_nav.dart';
//
// void main() {
//   // Ensure Flutter bindings are initialized
//   WidgetsFlutterBinding.ensureInitialized();
//
//   SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
//     statusBarColor: Colors.transparent,
//     statusBarIconBrightness: Brightness.dark,
//   ));
//
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//       designSize: kIsWeb ? const Size(1440, 1024) : const Size(375, 812),
//       minTextAdapt: true,
//       splitScreenMode: true,
//       useInheritedMediaQuery: true,
//       ensureScreenSize: true,
//       builder: (context, child) {
//         return GetMaterialApp(
//           debugShowCheckedModeBanner: false,
//           title: 'EGE App',
//           // theme: ThemeData(
//           //   primarySwatch: Colors.green,
//           //   // Add material design version for consistency
//           //   useMaterial3: false,
//           // ),
//           builder: (context, widget) {
//             ScreenUtil.init(context);
//             return widget!;
//           },
//           home: MainScreen(),
//         );
//       },
//     );
//   }
// }

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  const flavor = String.fromEnvironment('flavor');
  await GetStorage.init();

  AppConfig.appFlavor = AppFlavor.values.firstWhere((e) => e.name == flavor, orElse: () => AppFlavor.customer);
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    Widget home;
    /// Map Key
    // AIzaSyBTcQjIVmyk841A7L1irT50FWaNyBWdBQw
    switch (AppConfig.appFlavor) {
      case AppFlavor.customer:
        home = const SplashScreen();
        // home = const CWebHomeScreen();
        // home = CWebWishlistScreen();
        // home = const CWebWishlistDetailsScreen();
        // home =  CWebSubscriptionScreen();
        // home =  CWebSubscriptionVitaminsScreen();
        // home =  CWishlistBagScreen();
        // home =  PaymentSuccessWidget();
        // home =  CWebMyOrderScreen();
        // home =  CWebMyOrderDetailsScreen();
        // home =  CWebInvoiceScreen();
        // home =  CWebAddressScreen();
        // home =  CWebProfileScreen();
        // home =  VeggieShopHomePage();
        break;
      case AppFlavor.farmer:
        // home = const ProductsScreen();
        // home = const SettingsMenuScreen();
        // home = const ProductsAddNewScreen();
        // home = const ProductDetailsScreen();
        // home = const SettingTaxesDutiesScreen();
        // home = const CartChecklistScreen();
        // home = const FSuccessStateScreen();
        // home = const FNotificationsScreen();
        home = const LoginScreen();
        // home = const CartChecklistScreen();
        // home =  SignInPage();
        // home = const FHomeScreen();
        break;
      case AppFlavor.delivery:
        // home = const ForgotPasswordScreen();
        // home =  DeliveryHistoryScreen();
        // home =  DeliveryHistoryScreen();
        // home =  DeliveryZonePage();
        // home =  DMainScreen();
        // home =  DHomeScreen();
        // home = DeliveryZoneScreen();
        // home = AddBankScreen();
        home = const SplashScreen();
        break;
    }

    return ScreenUtilInit(
      designSize: kIsWeb ? const Size(1440, 1024) : const Size(375, 812),
      useInheritedMediaQuery: true,
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (BuildContext context, Widget? child) {
        return Sizer(builder: (context, orientation, deviceType) {
          return GetMaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'EGE App',
            theme: ThemeData(
              primarySwatch: Colors.green,
            ),
            // home: kIsWeb ? const WebUpdatedHomeScreen() : PromoCodeSelectScreen(),
            home: kIsWeb ? const LoginResponsive() : CMainScreen(),
            // home: kIsWeb ? const CWebSubscriptionScreen() : home,
            // home: kIsWeb ?  WebCustomerHomeScreen() : home,
            // home: kIsWeb ? const LoginResponsive() : home,
            // home: SettingPaymentBillingScreen(),
            // home: FavoriteScreen(),
          );
        });
      },
    );
  }
}


class SignInPage extends StatefulWidget {
  const SignInPage({super.key});
  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  GoogleSignInAccount? _currentUser;
  bool _initialized = false;

  // ✅ TextEditingController for email
  final TextEditingController _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initializeGoogleSignIn();
  }

  Future<void> _initializeGoogleSignIn() async {
    await GoogleSignIn.instance.initialize(
      serverClientId: '1234567890-abcxyz.apps.googleusercontent.com',
      // serverClientId: 'YOUR_WEB_CLIENT_ID.apps.googleusercontent.com',
    );
    setState(() {
      _initialized = true;
    });

    GoogleSignIn.instance.authenticationEvents.listen((event) {
      if (event is GoogleSignInAuthenticationEventSignIn) {
        setState(() {
          _currentUser = event.user;
          _emailController.text = event.user.email;
        });
      } else if (event is GoogleSignInAuthenticationEventSignOut) {
        setState(() {
          _currentUser = null;
          _emailController.clear();
        });
      }
    });

    try {
      final user =
      await GoogleSignIn.instance.attemptLightweightAuthentication();
      if (user != null) {
        setState(() {
          _currentUser = user;
          _emailController.text = user.email;
        });
      }
    } catch (e) {
      print("Lightweight auth failed: $e");
    }
  }

  Future<void> _handleSignIn() async {
    if (!_initialized) await _initializeGoogleSignIn();
    try {
      final user = await GoogleSignIn.instance.authenticate(
        scopeHint: ['email'],
      );
      if (user != null) {
        setState(() {
          _currentUser = user;
          _emailController.text = user.email;
        });
      }
    } on GoogleSignInException catch (e) {
      print("Sign in error: ${e.code} ${e.description}");
    } catch (e) {
      print("Other error: $e");
    }
  }

  Future<void> _handleSignOut() async {
    await GoogleSignIn.instance.disconnect();
    setState(() {
      _currentUser = null;
      _emailController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Google Sign-In v7')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ✅ TextField for showing selected email
            TextField(
              controller: _emailController,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            _currentUser == null
                ? ElevatedButton(
              onPressed: _handleSignIn,
              child: const Text('Sign in with Google'),
            )
                : Column(
              children: [
                if (_currentUser?.photoUrl != null)
                  CircleAvatar(
                    backgroundImage: NetworkImage(_currentUser!.photoUrl!),
                    radius: 40,
                  ),
                const SizedBox(height: 10),
                Text('Name: ${_currentUser!.displayName}'),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _handleSignOut,
                  child: const Text('Sign out'),
                ),
              ],
            ),
          ],
        ),
      ),

      // ✅ Bottom bar showing signed-in email
      bottomNavigationBar: _currentUser != null
          ? Container(
        padding: const EdgeInsets.all(12),
        color: Colors.blueGrey.shade50,
        child: Text(
          "Signed in as: ${_currentUser!.email}",
          style:
          const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          textAlign: TextAlign.center,
        ),
      )
          : null,
    );
  }
}



