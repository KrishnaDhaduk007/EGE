import 'dart:async';
import 'package:ege_main_app/customer/mobile/screens/login/login_responsive.dart';
import 'package:ege_main_app/customer/models/login/login_response_model.dart';
import 'package:ege_main_app/customer/web_updated/screens/screens/customer_web_home_screen.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../config/app_config.dart';
import '../../../delivery/widgets/delivery_bottom_nav.dart';
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import '../../widgets/c_common_bottom_nav.dart';
// customer credential //
// username: 0987154324 //
// password: 123456 //

class LoginController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  // final TextEditingController webMobileNumberController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final FocusNode mobileFocusNode = FocusNode();

  RxInt isEmailSelected = 0.obs;

  RxBool isMobileValid = false.obs;
  var isLoginEnabled = false.obs;
  RxInt secondsRemaining = 10.obs;
  late Timer timer;
  var isLoading = false.obs;

  RxBool rememberMe = false.obs;
  PageController pageController = PageController();
  RxInt currentPage = 0.obs;
  RxBool webNewPassCheck = false.obs;
  RxBool webResetPassCheck = false.obs;

  List<Map<String, dynamic>> data = [
    {
      'title': "Email",
      "subTitle": "Your email: *****dyne@mail.com",
    },
    {'title': "Phone Number", "subTitle": "Your phone: *******4566"},
  ];

  void validateLoginFields() {
    isLoginEnabled.value = emailController.text.isNotEmpty &&
        passwordController.text.isNotEmpty;
  }

  void startCountdown() {
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (secondsRemaining.value == 1) {
        timer.cancel();
        // Navigate to Sign In Page
        Get.to(LoginResponsive());
      } else {
        secondsRemaining.value--;
      }
    });
  }

  List<Map<String, String>> pageViewData = [
    {
      'title': 'The easiest way to sale\nyour Veggies',
      'description':
          'Create an ecommerce EGE ID backed by powerful tools\nthat help you find customers, drive sales, and manage\nyour day-to-day inventory.',
      'image': 'login_logo.png'
    },
    {
      'title': 'Grow Your Business\nOnline',
      'description':
          'Reach more customers with our digital marketplace\nand boost your vegetable sales with smart analytics\nand marketing tools.',
      'image': 'login_logo.png'
    },
    {
      'title': 'Manage Inventory\nEasily',
      'description':
          'Keep track of your stock, manage orders, and\nstreamline your business operations with our\nintuitive dashboard.',
      'image': 'login_logo.png'
    },
  ];

  @override
  void onInit() {
    emailController.addListener(validateLoginFields);
    passwordController.addListener(validateLoginFields);
    mobileController.addListener(() {
      isMobileValid.value = mobileController.text.trim().isNotEmpty;
    });
    super.onInit();
  }

  @override
  void onClose() {
    mobileController.dispose();
    mobileFocusNode.dispose();
    super.onClose();
  }

  /// Added 05/09
  login(BuildContext context) {
    isLoading(true);

    String input = emailController.text.trim();
    Map<String, String> body = {};

    if (AppConfig.appFlavor == AppFlavor.customer) {
      body[ApiParams.mobile] = input;
    } else if (AppConfig.appFlavor == AppFlavor.delivery) {
      if (isValidEmail(input)) {
        body[ApiParams.email] = input;
      } else {
        body[ApiParams.mobile] = input;
      }
    }

    body[ApiParams.password] = passwordController.text;

    ApiClient().postRequest(
      url: ApiConstant.login,
      body: body,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isLoading(false);

          LoginResponseModel loginResponseModel = LoginResponseModel.fromJson(data as Map<String, dynamic>);

          GetStorageData().saveStorage(GetStorageData.userData, loginResponseModel);
          GetStorageData().saveStorage(GetStorageData.authToken, loginResponseModel.token);

          if (loginResponseModel.user?.id != null) {
            GetStorageData().saveStorage("userId", loginResponseModel.user!.id);
            print("User ID saved: ${loginResponseModel.user!.id}");
          }

          Constant().showCommonSnackBar(message: "Login Successfully");

          if (AppConfig.appFlavor == AppFlavor.customer) {
            /// Navigate based on platform (web or mobile)
            if (kIsWeb) {
              Get.offAll(() => const CustomerWebHomeScreen());
            } else {
              Get.offAll(() => CustomerMainScreen());
            }
          } else if (AppConfig.appFlavor == AppFlavor.delivery) {
            Get.offAll(() => DeliveryMainScreen());
          }
        },
        onErrorCallback: (message, statusCode) {
          isLoading(false);
          // Optionally show error
        },
      ),
    );
  }
  forgotPassword(String mobile) {
    isLoading(true);

    ApiClient().postRequest(
        url: ApiConstant.fForgotPassword,
        body: {
          ApiParams.mobile: mobile,
        },
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) {
            isLoading(false);

            Constant().showCommonSnackBar(message: "$data");
            // Get.to(FEnterNewPasswordScreen());
            mobileController.clear();
            webNewPassCheck.value =true;
          },
          onErrorCallback: (message, statusCode) {
            isLoading(false);
            Constant().showCommonSnackBar(message: message, isError: true);
          },
        ));
  }

// login(BuildContext context) {
  //   if (AppConfig.appFlavor != AppFlavor.delivery) {
  //     isLoading(true);
  //     ApiClient().postRequest(
  //         url: ApiConstant.fLoginUrl,
  //         body: {
  //           AppConfig.appFlavor == AppFlavor.customer
  //               ? ApiParams.mobile
  //               : ApiParams.email: emailController.text,
  //           ApiParams.password: passwordController.text,
  //         },
  //         listener: CommonApiResponseListener(
  //           onSuccessCallback: (data) {
  //             isLoading(false);
  //             LoginResponseModel loginResponseModel = LoginResponseModel.fromJson(data as Map<String, dynamic>);
  //
  //             GetStorageData().saveStorage(GetStorageData.userData,loginResponseModel);
  //             GetStorageData().saveStorage(GetStorageData.authToken,loginResponseModel.token);
  //             Constant().showCommonSnackBar(message: "Login Successfully");
  //             Get.offAll(() => MainScreen());
  //           },
  //           onErrorCallback: (message, statusCode) {
  //             isLoading(false);
  //           },
  //         ));
  //   }
  // }
}
