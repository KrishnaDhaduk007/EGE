// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// class DSignUpController extends GetxController {
//   final TextEditingController fullNameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//
//   final TextEditingController firstNameController = TextEditingController();
//   final TextEditingController lastNameController = TextEditingController();
//   final TextEditingController mobileNumberController = TextEditingController();
//
//   var isLoginEnabled = false.obs;
//   RxBool termsAndConditionsCheck = false.obs;
//   var isLogin = false.obs;
//
//   void validateSignUpFields() {
//     isLoginEnabled.value = firstNameController.text.isNotEmpty &&
//         lastNameController.text.isNotEmpty &&
//         mobileNumberController.text.isNotEmpty &&
//         passwordController.text.isNotEmpty;
//   }
//
//   @override
//   void onInit() {
//     passwordController.addListener(validateSignUpFields);
//     firstNameController.addListener(validateSignUpFields);
//     lastNameController.addListener(validateSignUpFields);
//     mobileNumberController.addListener(validateSignUpFields);
//     super.onInit();
//   }
//
//   // signUp(BuildContext context) {
//   //   isLogin(true);
//   //   ApiClient().postRequest(
//   //     url: ApiConstant.fSignUpUrl,
//   //     body: {
//   //       ApiParams.firstName: firstNameController.text,
//   //       ApiParams.lastName: lastNameController.text,
//   //       ApiParams.mobile: mobileNumberController.text,
//   //       ApiParams.password: passwordController.text,
//   //       ApiParams.role: ApiParams.roleDelivery,
//   //     },
//   //     listener: CommonApiResponseListener(
//   //       onSuccessCallback: (data) {
//   //         isLogin(false);
//   //
//   //         if (data is Map<String, dynamic>) {
//   //           GetStorageData().saveStorage(GetStorageData.authToken, data["token"]);
//   //           GetStorageData().saveStorage("userPassword", passwordController.text.trim());
//   //         }
//   //
//   //         showVerificationDialog(context);
//   //       },
//   //       onErrorCallback: (message, statusCode) {
//   //         isLogin(false);
//   //         Constant().showCommonSnackBar(message: message, isError: true);
//   //       },
//   //     ),
//   //   );
//   // }
//
// }
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/config/app_config.dart';
import 'package:ege_main_app/customer/mobile/screens/verification_code/verification_code_screen_1.dart';
import 'package:ege_main_app/customer/widgets/c_common_bottom_nav.dart';
import 'package:ege_main_app/delivery/screen/availability_toggle/availability_toggle_screen.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DSignUpController extends GetxController {
  /// Web section
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController mobileNumberController = TextEditingController();

  /// Mobile section
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailOrMobileController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();
  // final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  var isLoginEnabled = false.obs;
  RxBool termsAndConditionsCheck = false.obs;
  var issSgnUpLogin = false.obs;
  var isVerifying = false.obs;

  void validateSignUpFields() {
    if (AppConfig.appFlavor == AppFlavor.delivery) {
      isLoginEnabled.value = fullNameController.text.isNotEmpty && emailOrMobileController.text.isNotEmpty && pinCodeController.text.isNotEmpty && passwordController.text.isNotEmpty;
    } else {
      isLoginEnabled.value = fullNameController.text.isNotEmpty && emailOrMobileController.text.isNotEmpty && passwordController.text.isNotEmpty;
    }
  }

  @override
  void onInit() {
    // passwordController.addListener(validateSignUpFields);
    super.onInit();
  }

  void updateSignUpEnabled() {
    final mobile = mobileNumberController.text;
    final isMobileValid = mobile.length == 10 && RegExp(r'^[0-9]+$').hasMatch(mobile);

    final password = passwordController.text;
    final isPasswordValid = password.isNotEmpty && password.length >= 6 &&
        RegExp(r'[A-Z]').hasMatch(password) && RegExp(r'[a-z]').hasMatch(password) &&
        RegExp(r'\d').hasMatch(password) && RegExp(r'[!@#\$&*~]').hasMatch(password);

    final isFirstNameValid = firstNameController.text.isNotEmpty;
    final isLastNameValid = lastNameController.text.isNotEmpty;

    isLoginEnabled.value = isMobileValid && isPasswordValid && isFirstNameValid && isLastNameValid;
  }

  /// Added 05/09
  signUp(BuildContext context) {
    issSgnUpLogin(true);

    String input = emailOrMobileController.text.trim();
    bool isEmail = isValidEmail(input, isRequired: true);

    final body = {
      ApiParams.firstName: fullNameController.text,
      ApiParams.lastName: kIsWeb ? lastNameController.text : "demo",
      ApiParams.password: passwordController.text,
      if (AppConfig.appFlavor == AppFlavor.delivery) ApiParams.pinCode: pinCodeController.text,
      ApiParams.role: AppConfig.appFlavor == AppFlavor.delivery ? ApiParams.roleDeliveryPartner : ApiParams.roleCustomer,
      // ApiParams.role: ApiParams.roleDeliveryPartner,
    };

    if (isEmail) {
      body[ApiParams.email] = input;
    } else {
      body[ApiParams.mobile] = input;
    }

    ApiClient().postRequest(
      url: ApiConstant.fSignUpUrl,
      body: body,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          issSgnUpLogin(false);

          if (data is Map<String, dynamic>) {
            GetStorageData().saveStorage(GetStorageData.authToken, data["token"]);
            GetStorageData().saveStorage("userPassword", passwordController.text.trim());
            if (data["user"] != null && data["user"]["id"] != null) {
              String userId = data["user"]["id"].toString();
              GetStorageData().saveStorage("userId", userId);
            }
          }

          Get.to(() => VerificationCodeScreen1(email: isEmail ? input : null, mobile: !isEmail ? input : null,
                // email: emailController.text.trim(),
              ));
        },
        onErrorCallback: (message, statusCode) {
          issSgnUpLogin(false);
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  /// Added 05/09
  verifyOtp(String otp) {
    isVerifying.value = true;

    final Map<String, dynamic> body = {ApiParams.otp: otp};

    String input = emailOrMobileController.text.trim();
    bool isEmail = isValidEmail(input, isRequired: true);

    if (isEmail) {
      body[ApiParams.email] = input;
    } else {
      body[ApiParams.mobile] = input;
    }

    ApiClient().postRequest(
        url: ApiConstant.fVerifyOtp,
        body: body,
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) {
            isVerifying.value = false;
            Constant().showCommonSnackBar(message: "$data");
            if (AppConfig.appFlavor == AppFlavor.delivery) {
              Get.to(AvailabilityToggleScreen());
            } else if (AppConfig.appFlavor == AppFlavor.customer) {
              Get.to(CustomerMainScreen());
            }
          },
          onErrorCallback: (message, statusCode) {
            isVerifying.value = false;
            Constant().showCommonSnackBar(message: message, isError: true);
          },
        ));
  }

  /// Added 05/09
  resendOtp() {
    final Map<String, dynamic> body = {};

    String input = emailOrMobileController.text.trim();
    bool isEmail = isValidEmail(input, isRequired: true);

    if (isEmail) {
      body[ApiParams.email] = input;
    } else {
      body[ApiParams.mobile] = input;
    }

    ApiClient().postRequest(
        url: ApiConstant.fResendOtp,
        body: body,
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) {
            Constant().showCommonSnackBar(message: "$data");
          },
        ));
  }

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    mobileNumberController.dispose();
    fullNameController.dispose();
    emailOrMobileController.dispose();
    pinCodeController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
