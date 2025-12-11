import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/delivery/model/bank_account/delivery_bank_model.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddBankController extends GetxController {
  final TextEditingController ifscController = TextEditingController();
  // final TextEditingController ifscController = TextEditingController(text: "SBIN0000004");
  final TextEditingController accountHolderController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();
  // final TextEditingController accountNumberController = TextEditingController(text: "213212343212345678");
  var selectedBank = ''.obs;
  var isAddBankLoading = false.obs;
  var isUpdateBankLoading = false.obs;
  var isDeleteLoading = false.obs;

  var bankAccounts = <GetBankAccountModel>[].obs;
  var isLoadingBanks = false.obs;

  String? validateBankForm() {
    if (selectedBank.value.isEmpty) {
      return "Please select a bank";
    }

    String? ifscError = validateIfsc(ifscController.text);
    if (ifscError != null) return ifscError;

    String? nameError = validateName(
        accountHolderController.text,
        fieldName: "Account Holder Name"
    );
    if (nameError != null) return nameError;

    String? accountError = validateAccountNumber(accountNumberController.text);
    if (accountError != null) return accountError;

    return null;
  }

  void updateSelectedBank(String value) {
    selectedBank.value = value;
  }

  void getBankAccounts() {
    isLoadingBanks(true);

    ApiClient().getRequest(
      url: ApiConstant.addBankUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          if (data is List) {
            bankAccounts.value = data.map((e) => GetBankAccountModel.fromJson(e)).toList();
          } else {
            bankAccounts.clear();
          }
          isLoadingBanks(false);
        },
        onErrorCallback: (error, statusCode) {
          isLoadingBanks(false);
          Constant().showCommonSnackBar(message: error, isError: true);
        },
      ),
    );
  }

  void clearAddBankData() {
    selectedBank.value = '';
    ifscController.clear();
    accountHolderController.clear();
    accountNumberController.clear();
  }

  void addBankAccount() {
    isAddBankLoading(true);

    String? validationMessage = validateBankForm();
    if (validationMessage != null) {
      Constant().showCommonSnackBar(message: validationMessage,isError: true);
      isAddBankLoading(false);
      return;
    }
    Map<String, dynamic> body = {
      "bankName": selectedBank.value,
      "ifscCode": ifscController.text.trim(),
      "accountHolderName": accountHolderController.text.trim(),
      "accountNumber": accountNumberController.text.trim(),
    };

    ApiClient().postRequest(
      url: ApiConstant.addBankUrl,
      body: body,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          String message = "";
          if (data is Map<String, dynamic> && data['message'] != null) {
            message = data['message'].toString();
          } else {
            message = "Bank account added successfully";
          }

          getBankAccounts();
          clearAddBankData();
          Constant().showCommonSnackBar(message: message);
          Get.back();
          isAddBankLoading(false);
        },
        onErrorCallback: (error, statusCode) {
          isAddBankLoading(false);
          Constant().showCommonSnackBar(message: "Error: $error", isError: true);
        },
      ),
    );
  }

  void deleteBankAccount(String bankId) {
    isDeleteLoading(true);

    ApiClient().deleteRequest(
      url: "${ApiConstant.addBankUrl}/$bankId",
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {

          String message = "";
          if (data is Map<String, dynamic> && data['message'] != null) {
            message = data['message'].toString();
          } else {
            message = "Bank account deleted successfully";
          }

          Constant().showCommonSnackBar(message: message);

          getBankAccounts();
          isDeleteLoading(false);
        },
        onErrorCallback: (error, statusCode) {
          isDeleteLoading(false);
          Constant().showCommonSnackBar(message:error, isError: true);
        },
      ),
    );
  }

  void updateBankAccount(String bankId) {
    isUpdateBankLoading(true);

    final body = {
      "bankName": selectedBank.value,
      "ifscCode": ifscController.text.trim(),
      "accountHolderName": accountHolderController.text.trim(),
      "accountNumber": accountNumberController.text.trim(),
    };

    ApiClient().putRequest(
      url: "${ApiConstant.addBankUrl}/$bankId",
      body: body,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {

          String message = "";
          if (data is Map<String, dynamic> && data['message'] != null) {
            message = data['message'].toString();
          } else {
            message = "Bank account deleted successfully";
          }

          Constant().showCommonSnackBar(message: message);
          getBankAccounts();
          isUpdateBankLoading(false);
        },
        onErrorCallback: (error, statusCode) {
          isUpdateBankLoading(false);
          Constant().showCommonSnackBar(message:error, isError: true);
        },
      ),
    );
  }

  @override
  void onClose() {
    ifscController.dispose();
    accountHolderController.dispose();
    accountNumberController.dispose();
    super.onClose();
  }
}
// void addBankAccount() {
//   String bank = selectedBank.value;
//   String ifsc = ifscController.text.trim();
//   String holderName = accountHolderController.text.trim();
//   String accountNumber = accountNumberController.text.trim();
//
//   if (bank.isEmpty || ifsc.isEmpty || holderName.isEmpty || accountNumber.isEmpty) {
//     Get.snackbar(
//       'Error', 'Please fill all fields', backgroundColor: Colors.red, colorText: Colors.white,
//     );
//     return;
//   }
//   print("Bank: $bank, IFSC: $ifsc, Holder: $holderName, Account: $accountNumber");
// }
