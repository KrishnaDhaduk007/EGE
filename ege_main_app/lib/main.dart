import 'package:ege_main_app/config/app_config.dart';
import 'package:ege_main_app/customer/mobile/screens/login/login_responsive.dart';
import 'package:ege_main_app/customer/mobile/screens/splash/splash_screen.dart';
import 'package:ege_main_app/customer/widgets/c_common_bottom_nav.dart';
import 'package:ege_main_app/farmer/screen/home/farmer_home_screen.dart';
import 'package:ege_main_app/farmer/screen/login/login_screen.dart';
import 'package:ege_main_app/services/firebase_service.dart';
import 'package:ege_main_app/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sizer/sizer.dart';
import 'delivery/widgets/delivery_bottom_nav.dart';

/// Map Key
// AIzaSyBTcQjIVmyk841A7L1irT50FWaNyBWdBQw

/// first letter capital
// textCapitalization: TextCapitalization.words,


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  
  final firebaseService = FirebaseService();
  await firebaseService.initializeNotifications();
  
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

    final storedToken = GetStorageData().getStorage(GetStorageData.authToken);
    final loginData = GetStorageData().getLoginData();
    final storedRole = loginData?.user?.role;

    if (storedToken != null && storedToken.toString().isNotEmpty) {
      if (storedRole != null) {
        switch (storedRole) {
          case 'farmer':
            home = FarmerHomeScreen();
            break;
          case 'customer':
            home = CustomerMainScreen();
            break;
          case 'delivery':
            home = DeliveryMainScreen();
            break;
          default:
            switch (AppConfig.appFlavor) {
              case AppFlavor.customer:
                home = CustomerMainScreen();
                break;
              case AppFlavor.farmer:
                home = FarmerHomeScreen();
                break;
              case AppFlavor.delivery:
                home = DeliveryMainScreen();
                break;
            }
        }
      } else {
        switch (AppConfig.appFlavor) {
          case AppFlavor.customer:
            home = CustomerMainScreen();
            break;
          case AppFlavor.farmer:
            home = FarmerHomeScreen();
            break;
          case AppFlavor.delivery:
            home = DeliveryMainScreen();
            break;
        }
      }
    } else {
      switch (AppConfig.appFlavor) {
        case AppFlavor.customer:
          home = const SplashScreen();
          break;
        case AppFlavor.farmer:
          final token = GetStorageData().getStorage(GetStorageData.authToken);
          home = (token != null && token.toString().isNotEmpty) ? FarmerHomeScreen() : LoginScreen();
          break;
        case AppFlavor.delivery:
          home = const SplashScreen();
          break;
      }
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
            title: AppConfig.appName,
            theme: ThemeData(
              primarySwatch: Colors.green,
            ),
            // home: kIsWeb ? const WebUpdatedHomeScreen() : PromoCodeSelectScreen(),
            // home: kIsWeb ? LoginResponsive() : CustomerMobileHomeScreen(),
            home: kIsWeb ? LoginResponsive() : home,
            // home: kIsWeb ? LoginResponsive() : FEgeOnboardingFlow(),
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
      setState(() {
        _currentUser = user;
        _emailController.text = user.email;
      });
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



// import 'package:ege_main_app/customer/controller/my_order/my_order_controller.dart';
// import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/customer_mobile_order_status_screen.dart';
// import 'package:ege_main_app/delivery/controller/history/delivery_history_controller.dart';
// import 'package:ege_main_app/delivery/model/history/delivery_history_model.dart';
// import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/customer_mobile_detail_order_screen.dart';
// import 'package:ege_main_app/customer/mobile/screens/wishlish/favorite_screen.dart';
// import 'package:ege_main_app/utils/app_texts.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/utils/images.dart';
// import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
// import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// final MyOrderController myOrderController = Get.put(MyOrderController());
//
// class MyOrderScreen extends StatefulWidget {
//   const MyOrderScreen({super.key});
//
//   @override
//   State<MyOrderScreen> createState() => _MyOrderScreenState();
// }
//
// class _MyOrderScreenState extends State<MyOrderScreen> {
//   final HistoryController historyController = Get.put(HistoryController());
//
//   @override
//   void initState() {
//     historyController.getDeliveryHistory();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backGroundColor,
//       appBar: CommonAppBar(
//         showGradient: true,
//         leading: InkWell(
//           splashColor: Colors.transparent,
//           onTap: () {
//             Get.back();
//           },
//           child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
//         ),
//         actions: [
//           IconButton(
//             icon: getSvgImage(ImagePath.notificationSvg, color: AppColors.buttonColor),
//             onPressed: () {},
//           ),
//         ],
//         title: AppTexts.myOrder,
//       ),
//       body: Column(
//         children: [
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
//             child: Row(
//               children: myOrderController.filters.asMap().entries.map((entry) {
//                 int index = entry.key;
//                 var filter = entry.value;
//                 return Padding(
//                   padding: EdgeInsets.only(right: 8.0.w),
//                   child: Obx(() => FilterButton(
//                     label: filter['label'],
//                     icon: filter['icon'],
//                     isHighlighted: myOrderController.selectedFilterIndex.value == index,
//                     onTap: () {
//                       myOrderController.selectedFilterIndex.value = index;
//                     },
//                   )),
//                 );
//               }).toList(),
//             ),
//           ),
//           Expanded(
//             child: Obx(() {
//               if (historyController.isHistoryLoading.value) {
//                 return Padding(padding: EdgeInsets.all(20), child: Center(child: CommonLoader()));
//               }
//
//               if (historyController.deliveryHistory.isEmpty) {
//                 return Padding(padding: EdgeInsets.all(20), child: Center(child: NoDataFound(message: AppTexts.noOrdersFound)));
//               }
//
//               return ListView.builder(
//                 padding: EdgeInsets.all(20.r),
//                 itemCount: myOrderController.orders.length,
//                 itemBuilder: (context, index) {
//                   return OrderCard(order: myOrderController.orders[index], deliveryHistory: historyController.deliveryHistory[index]);
//                 },
//               );
//             }),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class OrderCard extends StatelessWidget {
//   final OrderItem order;
//   final DeliveryHistoryModel deliveryHistory;
//
//   const OrderCard({super.key, required this.order, required this.deliveryHistory});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.only(bottom: 16.h),
//       padding: EdgeInsets.all(20.r),
//       decoration: BoxDecoration(border: Border.all(color: AppColors.lightGray), borderRadius: BorderRadius.circular(16.r)),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               getSvgImage(ImagePath.shopSvg),
//               Spacing.width(12),
//               CommonText(text: order.storeName, fontSize: AppDimensions.fontSmall, fontWeight: AppFontWeights.bold),
//               const Spacer(),
//               Obx(
//                     () {
//                   return Container(
//                     padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
//                     decoration: BoxDecoration(
//                       color: myOrderController.selectedFilterIndex.value == 0
//                           ? AppColors.buttonColor.withOpacity(0.09)
//                           : myOrderController.selectedFilterIndex.value == 1
//                           ? Color(0xffFFF5EA)
//                           : myOrderController.selectedFilterIndex.value == 2
//                           ? Color(0xFFF2FDF6)
//                           : myOrderController.selectedFilterIndex.value == 3
//                           ? AppColors.pinkMagenta.withOpacity(0.09)
//                           : myOrderController.selectedFilterIndex.value == 4
//                           ? AppColors.alertRed.withOpacity(0.09)
//                           : myOrderController.selectedFilterIndex.value == 5
//                           ? AppColors.blue.withOpacity(0.09)
//                           : AppColors.lightXXGray,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: CommonText(
//                       text: myOrderController.selectedFilterIndex.value == 0
//                           ? AppTexts.assigned
//                           : myOrderController.selectedFilterIndex.value == 1
//                           ? AppTexts.pending
//                           : myOrderController.selectedFilterIndex.value == 2
//                           ? AppTexts.completed
//                           : myOrderController.selectedFilterIndex.value == 3
//                           ? AppTexts.received
//                           : myOrderController.selectedFilterIndex.value == 4
//                           ? AppTexts.confirmed
//                           : myOrderController.selectedFilterIndex.value == 5
//                           ? AppTexts.canceled
//                           : AppTexts.assigned,
//                       fontSize: AppDimensions.fontSmall,
//                       fontWeight: AppFontWeights.bold,
//                       color: myOrderController.selectedFilterIndex.value == 0
//                           ? AppColors.buttonColor
//                           : myOrderController.selectedFilterIndex.value == 1
//                           ? AppColors.darkOrange
//                           : myOrderController.selectedFilterIndex.value == 2
//                           ? AppColors.successGreen
//                           : myOrderController.selectedFilterIndex.value == 3
//                           ? AppColors.pinkMagenta
//                           : myOrderController.selectedFilterIndex.value == 4
//                           ? AppColors.alertRed
//                           : myOrderController.selectedFilterIndex.value == 5
//                           ? AppColors.blue
//                           : Colors.green,
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ),
//           Spacing.height(10),
//           Divider(color: AppColors.lightGray),
//           Spacing.height(5),
//           Row(
//             children: [
//               Container(
//                 width: 69.w,
//                 height: 72.h,
//                 decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.r), color: AppColors.lightGrayBorder),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(12.r),
//                   child: getAssetImage("mushrooms.png", boxFit: BoxFit.cover),
//                 ),
//               ),
//               Spacing.width(16),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CommonText(
//                       text: order.productName,
//                       fontSize: AppDimensions.fontMedium,
//                       fontWeight: AppFontWeights.bold,
//                     ),
//                     Spacing.height(4),
//                     CommonText(
//                       text: '${AppTexts.quantity}: ${order.quantity}',
//                       fontSize: AppDimensions.fontSmall,
//                       fontWeight: AppFontWeights.medium,
//                     ),
//                     Spacing.height(5),
//                     CommonText(
//                       text: '₹${order.price.toStringAsFixed(2)}',
//                       fontSize: AppDimensions.fontMedium,
//                       fontWeight: AppFontWeights.bold,
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           Obx(
//                 () {
//               return myOrderController.selectedFilterIndex.value == 0
//                   ? SizedBox()
//                   : Column(
//                 children: [
//                   Spacing.height(5),
//                   Divider(color: AppColors.lightGray),
//                   Spacing.height(8),
//                   myOrderController.selectedFilterIndex.value == 0
//                       ? SizedBox()
//                       : Row(
//                     children: [
//                       Expanded(
//                         child: CommonText(
//                           text: AppTexts.moreItemDynamic(2),
//                           // text: '2 more item',
//                           fontSize: 10,
//                           fontWeight: AppFontWeights.medium,
//                         ),
//                       ),
//                       Icon(
//                         Icons.arrow_forward_ios,
//                         size: 10.sp,
//                         color: AppColors.buttonColor,
//                       ),
//                     ],
//                   ),
//                   Spacing.height(8),
//                   Divider(color: AppColors.lightGray),
//                 ],
//               );
//             },
//           ),
//           Spacing.height(15),
//           Obx(
//                 () {
//               return myOrderController.selectedFilterIndex.value == 5
//                   ? Row(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         CommonText(
//                           text: AppTexts.canceledDate,
//                           fontSize: AppDimensions.fontSmall,
//                           color: AppColors.blueLightGray,
//                         ),
//                         const SizedBox(height: 4),
//                         CommonText(
//                           text: 'July 23, 2025',
//                           fontSize: AppDimensions.fontMedium,
//                           fontWeight: AppFontWeights.bold,
//                         ),
//                       ],
//                     ),
//                   ),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       children: [
//                         CommonText(
//                           text: AppTexts.orderTotal,
//                           fontSize: AppDimensions.fontSmall,
//                           color: AppColors.blueLightGray,
//                         ),
//                         const SizedBox(height: 4),
//                         CommonText(
//                           text: '₹${order.price.toStringAsFixed(2)}',
//                           fontSize: AppDimensions.fontMedium,
//                           fontWeight: AppFontWeights.bold,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               )
//                   : Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         CommonText(
//                           text: AppTexts.orderTotal,
//                           fontSize: AppDimensions.fontSmall,
//                           color: AppColors.blueLightGray,
//                         ),
//                         const SizedBox(height: 4),
//                         CommonText(
//                           text: '₹${order.price.toStringAsFixed(2)}',
//                           fontSize: AppDimensions.fontMedium,
//                           fontWeight: AppFontWeights.bold,
//                         ),
//                       ],
//                     ),
//                   ),
//                   Obx(
//                         () {
//                       return CommonButton(
//                         width: 120,
//                         height: 50,
//                         text: myOrderController.selectedFilterIndex.value == 2
//                             ? order.status
//                             : myOrderController.selectedFilterIndex.value == 1
//                             ? AppTexts.payNow
//                             : myOrderController.selectedFilterIndex.value == 0
//                             ? AppTexts.trackOrder
//                             : 'View Details',
//                         fontSize: 13,
//                         onPressed: () {
//                           if (myOrderController.selectedFilterIndex.value == 0) {
//                             Get.to(OrderDetailTrackingScreen());
//                           }
//                           if (myOrderController.selectedFilterIndex.value == 1) {
//                             Get.to(OrderDetailTrackingScreen());
//                           } else {
//                             Get.to(OrderDetailOrderScreen());
//                           }
//                         },
//                       );
//                     },
//                   ),
//                 ],
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
