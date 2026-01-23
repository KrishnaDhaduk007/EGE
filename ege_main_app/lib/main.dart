import 'package:ege_main_app/config/app_config.dart';
import 'package:ege_main_app/customer/mobile/screens/login/login_responsive.dart';
import 'package:ege_main_app/customer/mobile/screens/splash/splash_screen.dart';
import 'package:ege_main_app/customer/widgets/c_common_bottom_nav.dart';
import 'package:ege_main_app/farmer/screen/home/farmer_home_screen.dart';
import 'package:ege_main_app/farmer/screen/login/login_screen.dart';
import 'package:ege_main_app/farmer/tell_us_about_your_self/tell_us_about_your_self_screen.dart';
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



