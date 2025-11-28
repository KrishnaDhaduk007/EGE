import 'package:ege_main_app/apiservice/api_client.dart';
import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/apiservice/api_listener.dart';
import 'package:ege_main_app/farmer/models/refer_earn/f_referra_lInfo_model.dart';
import 'package:ege_main_app/farmer/models/refer_earn/f_referral_share_urls_model.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FReferralController extends GetxController {

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // var totalReferralEarnings = 0.obs;
  var isLoading = false.obs;
  var isGetPaidLoading = false.obs;
  var isAddReferralLoading = false.obs;

  var referralInfo = Rxn<ReferralInfoResponse>();
  var shareUrls = Rxn<ReferralShareUrlsResponse>();

  @override
  void onInit() {
    super.onInit();
    getReferralInfo();
    getReferralShareUrls();
  }

  void getReferralInfo() {
    isLoading.value = true;

    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.referralInfoUrl,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isLoading.value = false;
          referralInfo.value = ReferralInfoResponse.fromJson(data);

          fullNameController.text = referralInfo.value?.data.user.name ??"";
          phoneController.text = referralInfo.value?.data.user.mobile ??"";
          emailController.text = "";
          // passwordController

        },
        onErrorCallback: (message, statusCode) {
          isLoading.value = false;
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  void getReferralShareUrls() {
    isLoading.value = true;

    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.referralShareUrls,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isLoading.value = false;
          shareUrls.value = ReferralShareUrlsResponse.fromJson(data);
        },
        onErrorCallback: (message, statusCode) {
          isLoading.value = false;
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  requestReferralPayout({int? amount}) {
    isGetPaidLoading(true);

    ApiClient().postRequest(
      url: ApiConstant.referralRequestPayoutUrl,
      body: {
        "amount": amount,
      },
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isGetPaidLoading(false);

          if (data is Map<String, dynamic>) {
            final message = data["message"] ?? "Payout request successful!";
            Constant().showCommonSnackBar(message: message, isError: false);
          } else {
            Constant().showCommonSnackBar(message: "Payout request successful!", isError: false);
          }
        },
        onErrorCallback: (message, statusCode) {
          isGetPaidLoading(false);
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  void addReferrer({
    required String referralCode,
    required String firstName,
    required String lastName,
    required String mobile,
    required String email,
    // required String password,
    String role = "farmer",
  }) {
    isAddReferralLoading(true);

    final userPassword = GetStorageData().getStorage("userPassword") ?? "";

    ApiClient().postRequest(
      url: ApiConstant.addReferrerUrl,
      body: {
        "referralCode": referralCode,
        "referredUserData": {
          "firstName": firstName, "lastName": lastName,
          "mobile": mobile, "email": email,
          "password": userPassword, "role": role,
        }
      },
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isAddReferralLoading(false);

          final message = (data is Map<String, dynamic>)
              ? data["message"] ?? "Referral added successfully!"
              : "Referral added successfully!";
          Constant().showCommonSnackBar(message: message, isError: false);

          fullNameController.clear();
          phoneController.clear();
          emailController.clear();
          passwordController.clear();
        },
        onErrorCallback: (message, statusCode) {
          isAddReferralLoading(false);
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }



// void getTotalReferralEarnings() {
//   isLoading.value = true;
//
//   ApiClient().getRequest<Map<String, dynamic>>(
//     url: ApiConstant.referralsUrl,
//     listener: CommonApiResponseListener<Map<String, dynamic>>(
//       onSuccessCallback: (data) {
//         isLoading.value = false;
//         totalReferralEarnings.value = data['totalReferralEarnings'] ?? 0;
//       },
//       onErrorCallback: (message, statusCode) {
//         isLoading.value = false;
//         Constant().showCommonSnackBar(message: message, isError: true);
//       },
//     ),
//   );
// }

}
