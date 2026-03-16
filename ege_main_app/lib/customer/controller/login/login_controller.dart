import 'dart:async';
import 'package:ege_main_app/customer/mobile/screens/forgot_password/customer_mobile_enter_new_password_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/forgot_password/success_new_password_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/login/login_responsive.dart';
import 'package:ege_main_app/customer/models/login/login_response_model.dart';
import 'package:ege_main_app/customer/web_updated/screens/screens/customer_web_home_screen.dart';
import 'package:ege_main_app/farmer/controller/login/farmer_login_controller%20.dart';
import 'package:ege_main_app/farmer/screen/home/farmer_home_screen.dart';
import 'package:ege_main_app/farmer/screen/login/login_screen.dart';
import 'package:ege_main_app/farmer/screen/sign_up/farmer_ege_verification_dialog.dart';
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

class LoginController extends GetxController {
  final TextEditingController emailController = TextEditingController(text: "9825805271");
  final TextEditingController passwordController = TextEditingController(text: "Test@123");
  // final TextEditingController emailController = TextEditingController(text: "admin@delivery.com");
  // final TextEditingController passwordController = TextEditingController(text: "Delivery@123");
  // final TextEditingController webMobileNumberController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final FocusNode mobileFocusNode = FocusNode();
  String storedMobileNumber = "";

  RxInt isEmailSelected = 0.obs;

  RxBool isMobileValid = false.obs;
  var isLoginEnabled = false.obs;
  RxInt secondsRemaining = 10.obs;
  late Timer timer;
  var isLoading = false.obs;
  var isForgotPasswordLoading = false.obs;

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
    isLoginEnabled.value = emailController.text.isNotEmpty && passwordController.text.isNotEmpty;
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
    {'title': 'The easiest way to sale\nyour Veggies', 'description': 'Create an ecommerce EGE ID backed by powerful tools\nthat help you find customers, drive sales, and manage\nyour day-to-day inventory.', 'image': 'login_logo.png'},
    {'title': 'Grow Your Business\nOnline', 'description': 'Reach more customers with our digital marketplace\nand boost your vegetable sales with smart analytics\nand marketing tools.', 'image': 'login_logo.png'},
    {'title': 'Manage Inventory\nEasily', 'description': 'Keep track of your stock, manage orders, and\nstreamline your business operations with our\nintuitive dashboard.', 'image': 'login_logo.png'},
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
    emailController.dispose();
    passwordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    mobileController.dispose();
    mobileFocusNode.dispose();
    pageController.dispose();
    if (timer.isActive) timer.cancel();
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

          String? apiRole = loginResponseModel.user?.role;

          if (apiRole == AppConfig.roleName) {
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
          } else {
            Constant().showCommonSnackBar(
                message: "Please use the correct app role for this account",
                isError: true
            );
          }
        },
        onErrorCallback: (message, statusCode) {
          isLoading(false);
          // Optionally show error
        },
      ),
    );
  }

  forgotPassword(String mobile, BuildContext context) {
    isForgotPasswordLoading(true);
    storedMobileNumber = mobile;

    ApiClient().postRequest(
        url: ApiConstant.fForgotPassword,
        body: {
          ApiParams.mobile: mobile,
        },
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) {
            isForgotPasswordLoading(false);

            Constant().showCommonSnackBar(message: "$data");
            showVerificationDialog(context);

            // Get.to(EnterNewPasswordScreen());
            mobileController.clear();
            webNewPassCheck.value = true;
          },
          onErrorCallback: (message, statusCode) {
            isForgotPasswordLoading(false);
            Constant().showCommonSnackBar(message: message, isError: true);
          },
        ));
  }

  void showVerificationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Obx(() => FarmerEgeVerificationDialog(
          isLoading: isVerifying.value,
          phoneNumber: storedMobileNumber,
          onVerify: (code) {
            verifyOtp(code);
          },
          onResendCode: () {
            resendOtp();
          },
        ));
      },
    );
  }

  resendOtp() {
    ApiClient().postRequest(
        url: ApiConstant.fResendOtp,
        body: {
          ApiParams.mobile: storedMobileNumber,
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
  var isResetLoading = false.obs;
  RxBool isResetEnabled = false.obs;

  void checkResetEnabled() {
    isResetEnabled.value = validatePassword(newPasswordController.text) == null &&
        newPasswordController.text == confirmPasswordController.text;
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

          Get.to(PasswordUpdatedScreen());
        },
        onErrorCallback: (message, statusCode) {
          isResetLoading.value = false;
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  verifyOtp(String otp) {
    isVerifying.value = true;

    ApiClient().postRequest(
        url: ApiConstant.fVerifyOtp,
        body: {
          ApiParams.mobile: storedMobileNumber,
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

            Get.to(CustomerMobileEnterNewPasswordScreen());
          },
          onErrorCallback: (message, statusCode) {
            isVerifying.value = false;
            Constant().showCommonSnackBar(message: message, isError: true);
          },
        ));
  }
}
