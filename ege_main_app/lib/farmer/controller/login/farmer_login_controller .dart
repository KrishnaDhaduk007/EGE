// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../../app_config.dart';
// import '../../../customer/api_service/api_client.dart';
// import '../../../customer/api_service/api_const.dart';
// import '../../../customer/api_service/api_listener.dart';
// import '../../../customer/api_service/api_params.dart';
// import '../../../customer/mobile/screens/home/customer_mobile_home_screen.dart';
// import '../../../delivery/screen/home/delivery_home_screen.dart';
// import '../../../utils/constant.dart';
// import '../../screen/home/farmer_home_screen.dart';
// import '../../screen/login/farmer_enter_new_password_screen.dart';
// import '../../tell_us_about_your_self/tell_us_about_your_self_screen.dart';
//
// class FLoginController extends GetxController {
//   // final TextEditingController emailController = TextEditingController(text: "0987654321");
//   // final TextEditingController passwordController = TextEditingController(text: "123456");
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final TextEditingController webMobileNumberController = TextEditingController();
//   final TextEditingController newPasswordController = TextEditingController();
//   final TextEditingController confirmPasswordController = TextEditingController();
//   final TextEditingController mobileController = TextEditingController();
//   final FocusNode mobileFocusNode = FocusNode();
//
//   RxBool rememberMe = false.obs;
//   var isLoginEnabled = false.obs;
//   var isLoading = false.obs;
//   RxBool isMobileValid = false.obs;
//
//   void updateLoginEnabled() {
//     final isMobileValid = emailController.text.length == 10 &&
//         RegExp(r'^[0-9]+$').hasMatch(emailController.text);
//
//     final password = passwordController.text;
//     final isPasswordValid =
//         password.isNotEmpty &&
//             password.length >= 6 &&
//             RegExp(r'[A-Z]').hasMatch(password) &&
//             RegExp(r'[a-z]').hasMatch(password) &&
//             RegExp(r'\d').hasMatch(password) &&
//             RegExp(r'[!@#\$&*~]').hasMatch(password);
//
//     isLoginEnabled.value = isMobileValid && isPasswordValid;
//   }
//
//
//
//   // login(BuildContext context) {
//   //   update();
//   //   // Get.to(FHomeScreen());
//   //   isLoading(true);
//   //   ApiClient().postRequest(
//   //       url: ApiConstant.fLoginUrl,
//   //       body: {
//   //         ApiParams.mobile: emailController.text,
//   //         ApiParams.password: passwordController.text,
//   //       },
//   //       listener: CommonApiResponseListener(
//   //         onSuccessCallback: (data) {
//   //           isLoading(false);
//   //
//   //           Get.to(FHomeScreen());
//   //         },
//   //         onErrorCallback: (p0, p1) {
//   //           isLoading(false);
//   //         },
//   //       ));
//   // }
//
//   login(BuildContext context) {
//     update();
//     isLoading(true);
//
//     ApiClient().postRequest(
//       url: ApiConstant.fLoginUrl,
//       body: {
//         ApiParams.mobile: emailController.text,
//         ApiParams.password: passwordController.text,
//       },
//       listener: CommonApiResponseListener<Map<String, dynamic>>(
//         onSuccessCallback: (data) {
//           isLoading(false);
//
//           try {
//             print("data=====> $data");
//
//             final userData = data['user'];
//             print("userData=====> $userData");
//
//             final role = userData['role'];
//
//             if (role == "farmer") {
//               AppConfig.appFlavor = AppFlavor.farmer;
//               Get.to(FHomeScreen());
//             } else if (role == "customer") {
//               AppConfig.appFlavor = AppFlavor.customer;
//               Get.to(MobileHomeScreen());
//             } else if (role == "delivery") {
//               AppConfig.appFlavor = AppFlavor.delivery;
//               Get.to(DHomeScreen());
//             } else {
//               Constant().showCommonSnackBar(message: "Invalid role selected");
//             }
//
//           } catch (e) {
//             print("Exception while parsing login response: $e");
//             Constant().showCommonSnackBar(
//               message: "Something went wrong during login",
//               isError: true,
//             );
//           }
//         },
//         onErrorCallback: (message, statusCode) {
//           isLoading(false);
//         },
//       ),
//     );
//   }
//
//
//
//   forgotPassword(String mobile) {
//     ApiClient().postRequest(
//         url: ApiConstant.fForgotPassword,
//         body: {
//           ApiParams.mobile: mobile,
//         },
//         listener: CommonApiResponseListener(
//           onSuccessCallback: (data) {
//             Constant().showCommonSnackBar(message: "$data");
//             Get.to(FEnterNewPasswordScreen());
//           },
//
//         ));
//   }
//
// }
//
// extension on Object? {
//   operator [](String other) {}
// }
import 'package:ege_main_app/config/app_config.dart';
import 'package:ege_main_app/customer/mobile/screens/home/customer_mobile_home_screen.dart';
import 'package:ege_main_app/customer/models/login/login_response_model.dart';
import 'package:ege_main_app/delivery/widgets/delivery_bottom_nav.dart';
import 'package:ege_main_app/farmer/screen/home/farmer_home_screen.dart';
import 'package:ege_main_app/farmer/screen/login/farmer_enter_new_password_screen.dart';
import 'package:ege_main_app/farmer/screen/sign_up/farmer_ege_verification_dialog.dart';
import 'package:ege_main_app/farmer/screen/sign_up/farmer_success_state_screen.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';


class FarmerLoginController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController webMobileNumberController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final FocusNode mobileFocusNode = FocusNode();

  RxBool rememberMe = false.obs;
  var isLoginEnabled = false.obs;
  var isLoading = false.obs;
  var isForgotPassLoading = false.obs;
  var isResetLoading = false.obs;
  RxBool isMobileValid = false.obs;
  var isPasswordValid = false.obs;
  RxBool isResetEnabled = false.obs;

  // Local notifications setup
  final FlutterLocalNotificationsPlugin _fln = FlutterLocalNotificationsPlugin();
  final AndroidNotificationChannel _channel = const AndroidNotificationChannel(
    'default_channel_id',
    'General',
    description: 'Default channel for general notifications',
    importance: Importance.high,
  );

  Future<void> _initLocalNotifications() async {
    const AndroidInitializationSettings androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosInit = DarwinInitializationSettings();
    const InitializationSettings initSettings = InitializationSettings(android: androidInit, iOS: iosInit);

    await _fln.initialize(initSettings);
    await _fln
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);
  }

  Future<String?> _prepareAndFetchFcmToken() async {
    final messaging = FirebaseMessaging.instance;
    await messaging.requestPermission(alert: true, badge: true, sound: true);
    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true, badge: true, sound: true,
    );
    final token = await messaging.getToken();
    debugPrint('FCM token: $token');
    return token;
  }

  Future<void> _showTestNotification({required String title, required String body}) async {
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        _channel.id,
        _channel.name,
        channelDescription: _channel.description,
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: const DarwinNotificationDetails(),
    );
    await _fln.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      details,
    );
  }

  Future<void> testPushThenGoToSignUp() async {
    await _initLocalNotifications();
    final token = await _prepareAndFetchFcmToken();
    await _showTestNotification(
      title: 'FCM Ready',
      body: 'Hey... Test..'
      // body: token != null ? 'Token fetched: ${token.substring(0, token.length > 8 ? 8 : token.length)}...' : 'No token',
    );
    // Get.offAll(FarmerHomeScreen());

  }

  void checkResetEnabled() {
    isResetEnabled.value = validatePassword(newPasswordController.text) == null &&
        newPasswordController.text == confirmPasswordController.text;
  }

  void updateMobileValidation(String phone) {
    final error = validateMobile(phone);
    isMobileValid.value = error == null;
  }

  void  updateLoginEnabled() {
    isMobileValid.value = emailController.text.length == 10 &&
        RegExp(r'^[0-9]+$').hasMatch(emailController.text);

    final password = passwordController.text;
    final isPasswordValid = password.isNotEmpty &&
        password.length >= 6 &&
        RegExp(r'[A-Z]').hasMatch(password) &&
        RegExp(r'[a-z]').hasMatch(password) &&
        RegExp(r'\d').hasMatch(password) &&
        RegExp(r'[!@#\$&*~]').hasMatch(password);

    // Now properly set the loginEnabled state
    isLoginEnabled.value = isMobileValid.value && isPasswordValid;
  }

  login(BuildContext context) {
    update();
    isLoading(true);

    ApiClient().postRequest(
      url: ApiConstant.login,
      body: {
        ApiParams.mobile: emailController.text,
        ApiParams.password: passwordController.text,
      },
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) async {
          isLoading(false);

          try {
            LoginResponseModel loginResponseModel = LoginResponseModel.fromJson(data);

            /// Added 27/08
            GetStorageData().saveStorage(GetStorageData.userData,loginResponseModel);
            GetStorageData().saveStorage(GetStorageData.authToken,loginResponseModel.token);
            GetStorageData().saveStorage("userPassword", passwordController.text.trim());

            if (loginResponseModel.user?.id != null) {
              GetStorageData().saveStorage("userId", loginResponseModel.user!.id);
              print("User ID saved: ${loginResponseModel.user!.id}");
            }

            Constant().showCommonSnackBar(message: "Login Successfully");
            print("data=====> $data");

            final userData = data['user'];
            print("userData=====> $userData");

            final role = userData['role'];

            if (role == "farmer") {
              AppConfig.appFlavor = AppFlavor.farmer;
              // Get.to(FHomeScreen());
              Get.offAll(FarmerHomeScreen());
            } else if (role == "customer") {
              AppConfig.appFlavor = AppFlavor.customer;
              // Get.to(MobileHomeScreen());
              Get.offAll(CustomerMobileHomeScreen());
            } else if (role == "delivery") {
              AppConfig.appFlavor = AppFlavor.delivery;
              // Get.to(DHomeScreen());
              Get.offAll(DeliveryMainScreen());

            } else {
              Constant().showCommonSnackBar(message: "Invalid role selected");
            }

          } catch (e) {
            print("Exception while parsing login response: $e");
            Constant().showCommonSnackBar(
              message: "Something went wrong during login",
              isError: true,
            );
          }
        },
        onErrorCallback: (message, statusCode) {
          isLoading(false);
        },
      ),
    );
  }

  forgotPassword(String mobile,BuildContext context) {
    isForgotPassLoading(true);

    ApiClient().postRequest(
        url: ApiConstant.fForgotPassword,
        body: {
          ApiParams.mobile: mobile,
        },
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) {
            isForgotPassLoading(false);
            Constant().showCommonSnackBar(message: "$data");
            showVerificationDialog(context);
            mobileController.clear();
          },
          onErrorCallback: (message, statusCode) {
            isForgotPassLoading(false);
            Constant().showCommonSnackBar(message: message, isError: true);
          },

        ));
  }

  void resetPassword() {
    if (!isResetEnabled.value) return;

    final newPassword = newPasswordController.text;
    isResetLoading.value = true;

    String? token = GetStorageData().getStorage(GetStorageData.authToken);
    if (token == null) {
      isResetLoading.value = false;
      Constant().showCommonSnackBar(message: "Session expired. Please verify OTP again.", isError: true);
      return;
    }

    ApiClient().postRequest(
      url: ApiConstant.resetPasswordUrl,
      body: {
        'newPassword': newPassword,
      },
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final response = data as Map<String, dynamic>;
          isResetLoading.value = false;
          Constant().showCommonSnackBar(message: "${response['message']}");
          
          GetStorageData().removeStorage(GetStorageData.authToken);
          GetStorageData().removeStorage("userId");
          
          Get.to(FarmerSuccessStateScreen());
        },
        onErrorCallback: (message, statusCode) {
          isResetLoading.value = false;
          Constant().showCommonSnackBar(message: message, isError: true,);
        },
      ),
    );
  }

  void showVerificationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return FarmerEgeVerificationDialog(
          isLoading: isVerifying.value,
          phoneNumber:mobileController.text,
          onVerify: (code) {
            verifyOtp(code);
          },
          onResendCode: () {
            resendOtp();
          },
        );
      },
    );
  }

  resendOtp() {
    ApiClient().postRequest(
        url: ApiConstant.fResendOtp,
        body: {
          ApiParams.mobile: mobileController.text,
        },
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) {
            try {
              final response = data as Map<String, dynamic>;
              final message = response['message'] ?? 'OTP resent successfully';
              Constant().showCommonSnackBar(message: message);
            } catch (e) {
              Constant().showCommonSnackBar(message: 'OTP resent successfully');
            }
          },
          onErrorCallback: (message, statusCode) {
            Constant().showCommonSnackBar(message: message, isError: true);
          },
        ));
  }

  var isVerifying = false.obs;

  verifyOtp(String otp) {
    isVerifying.value = true;

    ApiClient().postRequest(
        url: ApiConstant.fVerifyOtp,
        body: {
          ApiParams.mobile: mobileController.text,
          ApiParams.otp: otp,
        },
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) {
            isVerifying.value = false;
            
            try {
              final response = data as Map<String, dynamic>;
              final token = response['token'];
              final user = response['user'];
              
              if (token != null) {
                GetStorageData().saveStorage(GetStorageData.authToken, token);
                print("Token saved: $token");
              }
              
              if (user != null && user['id'] != null) {
                GetStorageData().saveStorage("userId", user['id']);
                print("User ID saved: ${user['id']}");
              }
              
              Constant().showCommonSnackBar(message: "${response['message']}");
            } catch (e) {
              print("Error parsing OTP response: $e");
              Constant().showCommonSnackBar(message: "OTP verified successfully");
            }
            
            Get.to(FarmerEnterNewPasswordScreen());
          },
          onErrorCallback: (message, statusCode) {
            isVerifying.value = false;
            Constant().showCommonSnackBar(message: message, isError: true);

          },
        ));
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    webMobileNumberController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    mobileController.dispose();
    mobileFocusNode.dispose();
    super.onClose();
  }

}

