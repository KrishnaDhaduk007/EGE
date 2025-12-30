import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/app_config.dart';
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import '../../../utils/storage.dart';
import '../../tell_us_about_your_self/tell_us_about_your_self_screen.dart';
import 'farmer_ege_verification_dialog.dart';

// farmer credential //
// username: 9106037364 //
// password: admin@123 //

class FSignUpController extends GetxController {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController mobileNumberController = TextEditingController();
  final TextEditingController referralCodeController = TextEditingController();

  var isLoginEnabled = false.obs;
  var isLogin = false.obs;
  var isVerifying = false.obs;

  void validateSignUpFields() {
    isLoginEnabled.value = firstNameController.text.isNotEmpty &&
        lastNameController.text.isNotEmpty &&
        mobileNumberController.text.isNotEmpty &&
        passwordController.text.isNotEmpty;
  }

  void updateSignUpEnabled() {
    final mobile = mobileNumberController.text;
    final isMobileValid = mobile.length == 10 && RegExp(r'^[0-9]+$').hasMatch(mobile);

    final password = passwordController.text;
    final isPasswordValid = password.isNotEmpty &&
        password.length >= 6 &&
        RegExp(r'[A-Z]').hasMatch(password) &&
        RegExp(r'[a-z]').hasMatch(password) &&
        RegExp(r'\d').hasMatch(password) &&
        RegExp(r'[!@#\$&*~]').hasMatch(password);

    final isFirstNameValid = firstNameController.text.isNotEmpty;
    final isLastNameValid = lastNameController.text.isNotEmpty;

    isLoginEnabled.value = isMobileValid && isPasswordValid && isFirstNameValid && isLastNameValid;
  }


  /// N. 02/07
  Rx<AppFlavor?> selectedFlavor = AppConfig.appFlavor.obs;
  List<Map<String, dynamic>> get flavorOptions => [
        {'label': 'Customer', 'value': AppFlavor.customer},
        {'label': 'Farmer', 'value': AppFlavor.farmer},
        {'label': 'Delivery', 'value': AppFlavor.delivery},
      ];

  @override
  void onInit() {
    // passwordController.addListener(validateSignUpFields);
    // firstNameController.addListener(validateSignUpFields);
    // lastNameController.addListener(validateSignUpFields);
    // mobileNumberController.addListener(validateSignUpFields);
    firstNameController.addListener(updateSignUpEnabled);
    lastNameController.addListener(updateSignUpEnabled);
    mobileNumberController.addListener(updateSignUpEnabled);
    passwordController.addListener(updateSignUpEnabled);
    super.onInit();
  }

  RxBool termsAndConditionsCheck = false.obs;

  signUp(BuildContext context) {
    // update();
    isLogin(true);
    ApiClient().postRequest(
        url: ApiConstant.fSignUpUrl,
        body: {
          ApiParams.firstName: firstNameController.text,
          ApiParams.lastName: lastNameController.text,
          ApiParams.mobile: mobileNumberController.text,
          ApiParams.password: passwordController.text,
          if (referralCodeController.text.isNotEmpty) ApiParams.referralCode: referralCodeController.text,
          /// N. 02/07
          ApiParams.role: ApiParams.roleFarmer,
        },
        // },
        listener: CommonApiResponseListener(onErrorCallback: (message, statusCode) {
          isLogin(false);
        },
            // onSuccessCallback: (data) {
            //   isLogin(false);
            //   // GetStorageData().saveStorage(GetStorageData.userData,data);
            //   // GetStorageData().saveStorage(GetStorageData.authToken,data?["token"]);
            //   Get.to(FEgeOnboardingFlow());
            //   // _showVerificationDialog(context);
            //   print("SuccessEEE: $data");
            //   print("EEEEEEE: ${data?["token"]}");
            //   GetStorageData().saveStorage(GetStorageData.authToken,data?["token"]);
            //
            //
            // },

          onSuccessCallback: (data) {
          isLogin(false);

          late Map<String, dynamic> parsedData;

          if (data is String) {
          } else if (data is Map<String, dynamic>) {
            parsedData = data;
          } else {
            return;
          }
          //
          // print("Parsed data: $parsedData");
          // print("Token from parsed data: ${parsedData["token"]}");

          GetStorageData().saveStorage(GetStorageData.authToken, parsedData["token"]);
          GetStorageData().saveStorage("userPassword", passwordController.text.trim());

          if (parsedData["user"] != null && parsedData["user"]["id"] != null) {
            String userId = parsedData["user"]["id"].toString();
            GetStorageData().saveStorage("userId", userId);
          }

          /// Added 28/08
          // Get.to(FEgeOnboardingFlow());
          showVerificationDialog(context);
            }));
  }

  void showVerificationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return FarmerEgeVerificationDialog(
          isLoading: isVerifying.value,
          phoneNumber: mobileNumberController.text,
          onVerify: (code) {
            /// N. 02/07 hide
            verifyOtp(code);

            /// N. 02/07 added only for testing
            // if (selectedFlavor.value == AppFlavor.farmer) {
            //   Get.to(FHomeScreen());
            // } else if (selectedFlavor.value == AppFlavor.customer) {
            //   Get.to(MobileHomeScreen());
            // } else if (selectedFlavor.value == AppFlavor.delivery) {
            //   Get.to(DHomeScreen());
            // } else {
            //   Constant().showCommonSnackBar(message: "Invalid role selected");
            // }
          },
          onResendCode: () {
            resendOtp();
          },
        );
      },
    );
  }

  verifyOtp(String otp) {
    isVerifying.value = true;

    ApiClient().postRequest(
        url: ApiConstant.fVerifyOtp,
        body: {
          ApiParams.mobile: mobileNumberController.text,
          ApiParams.otp: otp,
        },
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) {
            isVerifying.value = false;
            Constant().showCommonSnackBar(message: "$data");
            /// Added 28/08
            Get.to(FEgeOnboardingFlow());

            /// Added 28/08 Hide
            // if (selectedFlavor.value == AppFlavor.farmer) {
            //   Get.to(FHomeScreen());
            // } else if (selectedFlavor.value == AppFlavor.customer) {
            //   Get.to(MobileHomeScreen());
            // } else if (selectedFlavor.value == AppFlavor.delivery) {
            //   Get.to(DHomeScreen());
            // } else {
            //   Constant().showCommonSnackBar(message: "Invalid role selected");
            // }
          },
          onErrorCallback: (message, statusCode) {
            isVerifying.value = false;
            Constant().showCommonSnackBar(message: message, isError: true);

          },
        ));
  }

  resendOtp() {
    ApiClient().postRequest(
        url: ApiConstant.fResendOtp,
        body: {
          ApiParams.mobile: mobileNumberController.text,
        },
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) {
            Constant().showCommonSnackBar(message: "$data");
          },
        ));
  }
}
