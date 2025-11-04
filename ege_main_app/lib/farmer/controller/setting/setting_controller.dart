import 'package:ege_main_app/farmer/models/f_tax_and_duties_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../utils/constant.dart';
import '../../../utils/storage.dart';
import '../../models/f_account_model.dart';
import '../../models/f_general_model.dart';
import '../../models/f_logout_response_model.dart';
import '../../models/f_notification_settings_response_model.dart';
import '../../models/f_withdrawal_method_model.dart';
import '../../screen/login/login_screen.dart';
import '../login/f_login_controller .dart' show FLoginController;
import 'package:ege_main_app/apiservice/api_client.dart';
import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/apiservice/api_listener.dart';
import 'package:ege_main_app/apiservice/api_params.dart';

class FSettingController extends GetxController {
  ///Language setting data :
  // String selectedLanguage = 'English (USA)';
  // final TextEditingController searchController = TextEditingController();
  // final List<Map<String, dynamic>> languages = [
  //   {
  //     'name': 'English (USA)',
  //     'flag': '🇺🇸',
  //     'isSelected': true,
  //   },
  //   {
  //     'name': 'English (GBR)',
  //     'flag': '🇬🇧',
  //     'isSelected': false,
  //   },
  //   {
  //     'name': 'France (FR)',
  //     'flag': '🇫🇷',
  //     'isSelected': false,
  //   },
  //   {
  //     'name': 'Spain (ES)',
  //     'flag': '🇪🇸',
  //     'isSelected': false,
  //   },
  //   {
  //     'name': 'Italy (IT)',
  //     'flag': '🇮🇹',
  //     'isSelected': false,
  //   },
  //   {
  //     'name': 'Greece (GR)',
  //     'flag': '🇬🇷',
  //     'isSelected': false,
  //   },
  //   {
  //     'name': 'Singapore (SG)',
  //     'flag': '🇸🇬',
  //     'isSelected': false,
  //   },
  //   {
  //     'name': 'Netherlands (NL)',
  //     'flag': '🇳🇱',
  //     'isSelected': false,
  //   },
  //   {
  //     'name': 'India (IN)',
  //     'flag': '🇮🇳',
  //     'isSelected': false,
  //   },
  // ];

  ///password setting :
  final TextEditingController oldPasswordCtrl = TextEditingController();
  final TextEditingController newPasswordCtrl = TextEditingController();
  final TextEditingController confirmPasswordCtrl = TextEditingController();
  RxBool isSaveEnabled = false.obs;
  RxString errorMessage = "".obs;
  RxString newPasswordError = "".obs;
  RxString confirmPasswordError = "".obs;
  var isPasswordLoading = false.obs;

  void validateFields() {
    final oldPass = oldPasswordCtrl.text.trim();
    final newPass = newPasswordCtrl.text.trim();
    final confirmPass = confirmPasswordCtrl.text.trim();

    final storedPassword = GetStorageData().getStorage("userPassword");

    final isOldCorrect = storedPassword != null && storedPassword == oldPass;
    final isNewValid = newPass.isNotEmpty && newPass.length >= 6;

    final newPassError = validatePassword(newPass);
    if (newPass.isNotEmpty && newPassError != null) {
      newPasswordError.value = newPassError;
    } else {
      newPasswordError.value = "";
    }

    if (confirmPass.isNotEmpty && confirmPass != newPass) {
      confirmPasswordError.value = "Passwords do not match";
    } else {
      confirmPasswordError.value = "";
    }

    if (!isOldCorrect && oldPass.isNotEmpty) {
      errorMessage.value = "Old password is incorrect";
    } else {
      errorMessage.value = "";
    }

    isSaveEnabled.value = isOldCorrect && newPasswordError.value.isEmpty && confirmPasswordError.value.isEmpty;
  }

  void changePassword() {
    final oldPass = oldPasswordCtrl.text.trim();
    final storedPassword = GetStorageData().getStorage("userPassword");
    final newPassword = newPasswordCtrl.text.trim();
    final confirmPassword = confirmPasswordCtrl.text.trim();


    if (storedPassword != oldPass) {
      errorMessage.value = "Old password is incorrect";
      return;
    }

    if (newPassword != confirmPassword) {
      errorMessage.value = "Confirm password does not match";
      return;
    }


    if (!isSaveEnabled.value) return;

    isPasswordLoading.value = true;

    ApiClient().postRequest(
      url: ApiConstant.resetPasswordUrl,
      body: {'newPassword': newPassword},
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isPasswordLoading.value = false;
          Constant().showCommonSnackBar(message: "Password updated successfully");

          Get.offAll(() => LoginScreen());

          GetStorageData().saveStorage("userPassword", newPassword);

          oldPasswordCtrl.clear();
          newPasswordCtrl.clear();
          isSaveEnabled(false);
          errorMessage.value = "";
        },
        onErrorCallback: (message, statusCode) {
          isPasswordLoading.value = false;
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  ///notification setting :
  // Map<String, bool> toggleStates = {};
  Map<String, bool> toggleStates = {};

  final List<Map<String, String>> toggleItems = [
    {
      'section': 'Orders',
      'key': 'orderConfirmation',
      'title': 'Order Confirmation',
      'description': 'Sent automatically to the customer after they place their order.',
    },
    {
      'section': 'Orders',
      'key': 'orderEdited',
      'title': 'Order Edited',
      'description': 'Sent to the customer after their order is edited.',
    },
    {
      'section': 'Orders',
      'key': 'orderInvoice',
      'title': 'Order Invoice',
      'description': 'Sent to the customer when the order has an outstanding balance.',
    },
    {
      'section': 'Orders',
      'key': 'orderCancelled',
      'title': 'Order Cancelled',
      'description': 'Sent automatically to the customer if their order is cancelled.',
    },
    {
      'section': 'Orders',
      'key': 'orderRefund',
      'title': 'Order Refund',
      'description': 'Sent automatically to the customer if their order is refunded.',
    },
    {
      'section': 'Orders',
      'key': 'paymentError',
      'title': 'Payment Error',
      'description': 'Sent if payment can\'t be processed during checkout.',
    },
    {
      'section': 'Shipping',
      'key': 'fulfillmentRequest',
      'title': 'Fulfillment Request',
      'description': 'Sent to a third-party service when order is fulfilled.',
    },
    {
      'section': 'Shipping',
      'key': 'shippingConfirmation',
      'title': 'Shipping Confirmation',
      'description': 'Sent to the customer when their order is fulfilled.',
    },
    {
      'section': 'Shipping',
      'key': 'shippingUpdate',
      'title': 'Shipping Update',
      'description': 'Sent when tracking number is updated.',
    },
    {
      'section': 'Local Delivery',
      'key': 'localOrderOutForDelivery',
      'title': 'Local order out for delivery',
      'description': 'Sent when local order is out for delivery.',
    },
    {
      'section': 'Local Delivery',
      'key': 'localOrderDelivered',
      'title': 'Local order delivered',
      'description': 'Sent when local order is delivered.',
    },
    {
      'section': 'Local Delivery',
      'key': 'localOrderMissedDelivery',
      'title': 'Local order missed delivery',
      'description': 'Sent when a local delivery is missed.',
    },
  ];

  /// Account Section :-
  final TextEditingController aFirstNameCtrl = TextEditingController();
  final TextEditingController aLastNameController = TextEditingController(text: 'Admin');
  final TextEditingController aEmailController = TextEditingController();
  final TextEditingController aMobileNubCtrl = TextEditingController();
  var isAccountLoading = false.obs;
  final isChangedMode = false.obs;
  var isEmailEditable = false.obs;
  final Rxn<FarmerAccountModel> fAccountSettingList = Rxn<FarmerAccountModel>();

  FSettingController() {
    aFirstNameCtrl.addListener(checkIfChanged);
    aLastNameController.addListener(checkIfChanged);
    aEmailController.addListener(checkIfChanged);
    aMobileNubCtrl.addListener(checkIfChanged);
  }

  void checkIfChanged() {
    final original = fAccountSettingList.value;

    bool hasData = aFirstNameCtrl.text.trim().isNotEmpty ||
        aLastNameController.text.trim().isNotEmpty ||
        aEmailController.text.trim().isNotEmpty ||
        aMobileNubCtrl.text.trim().isNotEmpty;

    if (original == null) {
      isChangedMode.value = hasData;
    } else {
      isChangedMode.value =
          aFirstNameCtrl.text.trim() != (original.firstName) || aLastNameController.text.trim() != (original.lastName) ||
          aEmailController.text.trim() != (original.email) || aMobileNubCtrl.text.trim() != (original.phoneNumber);
    }
  }

  void getFAccountSettingData() {
    isAccountLoading.value = true;
    ApiClient().getRequest(
      url: ApiConstant.farmerAccountUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          if (data != null && data is List && data.isNotEmpty) {
            final account = FarmerAccountModel.fromJson(data[0]);
            fAccountSettingList.value = account;
            aFirstNameCtrl.text = account.firstName;
            aLastNameController.text = account.lastName;
            aEmailController.text = account.email;
            aMobileNubCtrl.text = account.phoneNumber;
            // checkIfChanged();
          } else {
            fAccountSettingList.value = null;
            aFirstNameCtrl.clear();
            aLastNameController.clear();
            aEmailController.clear();
            aMobileNubCtrl.clear();
            // checkIfChanged();
          }
          checkIfChanged();
          isAccountLoading.value = false;
        },
        onErrorCallback: (message, code) {
          isAccountLoading.value = false;
          checkIfChanged();
          Constant().showCommonSnackBar(message: "Failed to load data", isError: true);
        },
      ),
    );
  }

  void postFAccountSettingData() {
    final body = {
      "firstName": aFirstNameCtrl.text,
      "lastName": aLastNameController.text,
      "email": aEmailController.text,
      "phoneNumber": aMobileNubCtrl.text,
    };

    isAccountLoading.value = true;

    ApiClient().postRequest(
      url: ApiConstant.farmerAccountUrl,
      body: body,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isAccountLoading.value = false;

          final Map<String, dynamic> responseData = data as Map<String, dynamic>;
          final message = responseData['message'] ?? "Account created successfully";

          Constant().showCommonSnackBar(message: message);

          getFAccountSettingData();
          print("Saved successfully: $responseData");
        },
        onErrorCallback: (message, code) {
          isAccountLoading.value = false;
          Constant().showCommonSnackBar(message: message, isError: true);
          print("Error while saving: $message");
        },
      ),
    );
  }

  void putFAccountSettingData() {
    final account = fAccountSettingList.value;
    if (account == null) return;

    final body = {
      "firstName": aFirstNameCtrl.text,
      "lastName": aLastNameController.text,
      "email": aEmailController.text,
      "phoneNumber": aMobileNubCtrl.text,
    };

    isAccountLoading.value = true;

    ApiClient().putRequest(
      url: "${ApiConstant.farmerAccountUrl}/${account.id}",
      body: body,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isAccountLoading.value = false;

          final Map<String, dynamic> responseData = data as Map<String, dynamic>;
          final message = responseData['message'] ?? "Account updated successfully";

          Constant().showCommonSnackBar(message: message);
          isChangedMode.value = false;
          getFAccountSettingData();
        },
        onErrorCallback: (message, code) {
          isAccountLoading.value = false;
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  void saveAccountData() {
    if (fAccountSettingList.value == null) {
      postFAccountSettingData();
    } else {
      putFAccountSettingData();
    }
  }

  @override
  void onClose() {
    aFirstNameCtrl.dispose();
    aLastNameController.dispose();
    aEmailController.dispose();
    aMobileNubCtrl.dispose();
    super.onClose();
  }

   /// General Section :-
  final TextEditingController storeNameCtrl = TextEditingController();
  final TextEditingController companyCtrl = TextEditingController();
  final TextEditingController apartmentOrEtcCtrl = TextEditingController();
  final TextEditingController postalCodeCtrl = TextEditingController();
  final TextEditingController addressCtrl = TextEditingController();
  final TextEditingController cityCtrl = TextEditingController();

  RxList<String> industryList = <String>['Agriculture', 'Technology', 'Retail', 'Finance'].obs;
  RxList<String> currencyList = <String>['USD', 'EUR', 'GBP', 'INR'].obs;
  RxList<String> timezoneList = <String>['America/New_York', 'America/Los_Angeles', 'Europe/London', 'Asia/Kolkata'].obs;
  RxList<String> weightUnitList = <String>['kg', 'lb', 'oz'].obs;

  String countryName = 'India';
  String? selectedIndustry ;
  String?selectedCurrency ;
  String? selectedTimezone ;
  String? selectedWeightUnit;
  String selectedProvince = '';
  RxBool isGeneralFormValid = false.obs;

  final isGeneralLoading = false.obs;
  final Rx<GeneralSettingModel?> generalSettingModel = Rx<GeneralSettingModel?>(null);

  void checkFormValidity() {
    isGeneralFormValid.value = validateGeneralForm() == null;
  }

  void getGeneralSettingData() {
    isGeneralLoading.value = true;

    ApiClient().getRequest(
      url: ApiConstant.farmerGeneralSetting,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          if (data != null && data is Map<String, dynamic>) {
            final model = GeneralSettingModel.fromJson(data);

            /// Text fields
            storeNameCtrl.text = model.storeName;
            companyCtrl.text = model.legalCompanyName;
            apartmentOrEtcCtrl.text = model.storeAddress.address;
            postalCodeCtrl.text = model.storeAddress.postalCode;
            addressCtrl.text = model.storeAddress.address;
            cityCtrl.text = model.storeAddress.city;
            /// Dropdown selections
            selectedIndustry = model.industry;
            selectedCurrency = model.storeCurrency;
            selectedTimezone = model.timezone;
            selectedWeightUnit = model.weightUnit;
            countryName = model.storeAddress.country;
            selectedProvince = model.industry;
          }
          isGeneralLoading.value = false;
        },
        onErrorCallback: (message, code) {
          isGeneralLoading.value = false;
          Constant().showCommonSnackBar(message: "Failed to load general setting", isError: true);
        },
      ),
    );
  }

  void postGeneralSettingData() {
     final updatedModel = GeneralSettingModel(
        id: generalSettingModel.value?.id ?? '',
        userId: generalSettingModel.value?.userId ?? '',
        storeName: storeNameCtrl.text,
        industry: selectedIndustry ?? generalSettingModel.value?.industry ?? '',
        storeCurrency: selectedCurrency ?? generalSettingModel.value?.storeCurrency ?? 'USD',
        timezone: selectedTimezone ?? generalSettingModel.value?.timezone ?? 'America/New_York',
        weightUnit: selectedWeightUnit ?? generalSettingModel.value?.weightUnit ?? 'kg',
        legalCompanyName: companyCtrl.text,
        storeAddress: StoreAddress(
          city: cityCtrl.text,
          address: addressCtrl.text,
          country: countryName,
          postalCode: postalCodeCtrl.text,
        ),
      );

    isGeneralLoading.value = true;

    ApiClient().postRequest(
      url: ApiConstant.farmerGeneralSetting,
      body: updatedModel.toJson(),
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isGeneralLoading.value = false;

          String message = "";
          if (data is Map && data['message'] != null) {
            message = data['message'];
          } else {
            message = "Step 1 submitted successfully";
          }
          Constant().showCommonSnackBar(message: message);
          getGeneralSettingData();
        },
        onErrorCallback: (message, code) {
          isGeneralLoading.value = false;
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  String? validateGeneralForm() {
    if (storeNameCtrl.text.trim().isEmpty) {
      return "Please enter store name";
    }
    if (selectedIndustry == null || selectedIndustry!.isEmpty) {
      return "Please select industry";
    }
    if (selectedCurrency == null || selectedCurrency!.isEmpty) {
      return "Please select currency";
    }
    if (selectedTimezone == null || selectedTimezone!.isEmpty) {
      return "Please select timezone";
    }
    if (selectedWeightUnit == null || selectedWeightUnit!.isEmpty) {
      return "Please select weight unit";
    }

    if (companyCtrl.text.trim().isEmpty) {
      return "Please enter legal company name";
    }
    if (apartmentOrEtcCtrl.text.trim().isEmpty) {
      return "Please enter apartment, suite, or etc.";
    }
    if (addressCtrl.text.trim().isEmpty) {
      return "Please enter address";
    }
    if (cityCtrl.text.trim().isEmpty) {
      return "Please enter city";
    }
    if (countryName.isEmpty) {
      return "Please select country";
    }
    if (postalCodeCtrl.text.trim().isEmpty) {
      return "Please enter postal code";
    }

    return null;
  }

  /// Tax And Duties Section :-
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController permanentResidenceCtrl = TextEditingController();
  final TextEditingController mailingAddressCtrl = TextEditingController();
  final TextEditingController treatyCountryCtrl = TextEditingController();
  Rx<TaxAndDutiesModel?> taxAndDutiesData = Rx<TaxAndDutiesModel?>(null);

  var isTaxDutiesLoading = false.obs;
  var getTaxDutiesLoading = false.obs;
  RxBool isFormValidTaxDuties = false.obs;

  void getTaxAndDutiesData() {
    getTaxDutiesLoading.value = true;
    ApiClient().getRequest(
      url: ApiConstant.farmerTaxesDutiesUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          getTaxDutiesLoading.value = false;
          if (data != null && data is Map<String, dynamic>) {
            taxAndDutiesData.value = TaxAndDutiesModel.fromJson(data);
            final taxForm = taxAndDutiesData.value?.taxFormReview;

            // final taxForm = data['taxFormReview'] ?? {};
            if (taxForm != null) {
              nameCtrl.text = taxForm.name ?? '';
              permanentResidenceCtrl.text = taxForm.permanentResidence ?? '';
              mailingAddressCtrl.text = taxForm.mailingAddress ?? '';
              treatyCountryCtrl.text = taxForm.treatyCountry ?? '';
            }
          }
        },
        onErrorCallback: (message, code) {
          getTaxDutiesLoading.value = false;
          Constant().showCommonSnackBar(message: message, isError: true);
          print("object====$message");
        },
      ),
    );
  }

  void postTaxAndDutiesData() {
    final taxRegionsList = taxAndDutiesData.value?.taxRegions?.map((region) {
      return {
        "country": region.country,
        "collecting": region.collecting,
        "percentage": region.percentage,
      };
    }).toList() ?? [];

    final body = {
      "taxRegions": taxRegionsList,
      "taxFormReview": {
        "name": nameCtrl.text,
        "permanentResidence": permanentResidenceCtrl.text,
        "mailingAddress": mailingAddressCtrl.text,
        "treatyCountry": treatyCountryCtrl.text,
      }
    };

    isTaxDutiesLoading.value = true;

    ApiClient().postRequest(
      url: ApiConstant.farmerTaxesDutiesUrl,
      body: body,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isTaxDutiesLoading.value = false;

          String message = "";
          if (data is Map && data['message'] != null) {
            message = data['message'];
          } else {
            message = "Step 1 submitted successfully";
          }
          Constant().showCommonSnackBar(message: message);
          getTaxAndDutiesData();
        },
        onErrorCallback: (message, code) {
          isTaxDutiesLoading.value = false;
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  void addTaxRegion({required String country, required bool collecting, required int percentage}) {
    final newRegion = TaxRegion(
      country: country,
      collecting: collecting,
      percentage: percentage,
    );

    if (taxAndDutiesData.value != null) {
      taxAndDutiesData.value!.taxRegions?.add(newRegion);
      taxAndDutiesData.refresh();
    }
  }

  void validateForm() {
    isFormValidTaxDuties.value = nameCtrl.text.isNotEmpty &&
        permanentResidenceCtrl.text.isNotEmpty && mailingAddressCtrl.text.isNotEmpty && treatyCountryCtrl.text.isNotEmpty;
  }

  void setupListeners() {
    nameCtrl.addListener(validateForm);
    permanentResidenceCtrl.addListener(validateForm);
    mailingAddressCtrl.addListener(validateForm);
    treatyCountryCtrl.addListener(validateForm);
  }

  String? userId;

  @override
  void onInit() {
    super.onInit();
    final userId = GetStorageData().getStorage("userId");
    print("✅ UserId from storage: $userId");

  }
  /// Payment & Billing Section :-
  var isPaymentBillingLoading = false.obs;
  final RxList<WithdrawalMethodModel> withdrawalMethods = <WithdrawalMethodModel>[].obs;
  final Rxn<WithdrawalMethodModel> preferredMethod = Rxn<WithdrawalMethodModel>();
  final RxList<TaxRegionModel> taxRegionsList = <TaxRegionModel>[].obs;
  final Rxn<TaxFormReviewModel> taxFormReview = Rxn<TaxFormReviewModel>();
  final RxString availableBalance = ''.obs;
  final RxString growthRate = ''.obs;

  void getWithdrawalData() {
    isPaymentBillingLoading.value = true;

    final userId = GetStorageData().getStorage("userId");

    ApiClient().getRequest(
      url: "${ApiConstant.withdrawalUrl}/$userId",
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isPaymentBillingLoading.value = false;

          if (data != null && data is Map<String, dynamic>) {
            print('✅ Raw API Response: $data');

            if (data['preferredMethod'] != null) {
              preferredMethod.value = WithdrawalMethodModel.fromJson(data['preferredMethod']);
              print('✅ Preferred Bank: ${preferredMethod.value?.bankName}');
            }
            withdrawalMethods.clear();
            final methodsList = data['methods'] as List<dynamic>? ?? [];
            withdrawalMethods.addAll(methodsList.map((e) => WithdrawalMethodModel.fromJson(e)));
            print('✅ Methods Count: ${withdrawalMethods.length}');

            availableBalance.value = data['availableBalance']?.toString() ?? '0';
            growthRate.value = data['growthRate']?.toString() ?? '0%';
            print('✅ Balance: ₹${availableBalance.value}');
            print('✅ Growth Rate: ${growthRate.value}');

            taxRegionsList.clear();
            final taxRegionList = data['taxRegions'] as List<dynamic>? ?? [];
            taxRegionsList.addAll(taxRegionList.map((e) => TaxRegionModel.fromJson(e)));
            print('✅ Tax Regions Count: ${taxRegionsList.length}');

            if (data['taxFormReview'] != null) {
              taxFormReview.value = TaxFormReviewModel.fromJson(data['taxFormReview']);
              print('✅ Tax Form Name: ${taxFormReview.value?.name}');
              nameCtrl.text = taxFormReview.value?.name ?? '';
              permanentResidenceCtrl.text = taxFormReview.value?.permanentResidence ?? '';
              mailingAddressCtrl.text = taxFormReview.value?.mailingAddress ?? '';
              treatyCountryCtrl.text = taxFormReview.value?.treatyCountry ?? '';
            }
          }
        },
        onErrorCallback: (message, code) {
          isPaymentBillingLoading.value = false;
          Constant().showCommonSnackBar(
            message: message,
            isError: true,
          );
          print('❌ API Error: $message');
        },
      ),
    );
  }

  void postWithdrawalData(Map<String, dynamic> body) {
    // final body = {
    //   "bankName": "Lloyds Bank(UK)",
    //   "accountEnding": "3230",
    //   "isPreferred": true,
    //   "balance": 45289.00
    // };

    isPaymentBillingLoading.value = true;

    ApiClient().postRequest(
      url: ApiConstant.withdrawalUrl,
      body: body,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isPaymentBillingLoading.value = false;
          String message = "";
          if (data is Map && data['message'] != null) {
            message = data['message'];
          } else {
            message = "Withdrawal request submitted successfully.";
          }
          Constant().showCommonSnackBar(message: message);
          getWithdrawalData();

        },
        onErrorCallback: (message, code) {
          isPaymentBillingLoading.value = false;
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  // void getWithdrawalData1() {
  //   isPaymentBillingLoading.value = true;
  //
  //   ApiClient().getRequest(
  //     url: "${ApiConstant.withdrawalUrl}/688066446c92c70b0b55de7d",
  //     listener: CommonApiResponseListener(
  //       onSuccessCallback: (data) {
  //         isPaymentBillingLoading.value = false;
  //
  //         if (data != null && data is Map<String, dynamic>) {
  //           List<dynamic> taxRegions = data['taxRegions'] ?? [];
  //
  //           for (var region in taxRegions) {
  //             if (region is Map<String, dynamic>) {
  //               String country = region['country'] ?? '';
  //               bool collecting = region['collecting'] ?? false;
  //               int percentage = region['percentage'] ?? 0;
  //
  //               print('Tax Region - Country: $country, Collecting: $collecting, Percentage: $percentage');
  //             }
  //           }
  //
  //           final taxForm = data['taxFormReview'] ?? {};
  //           nameCtrl.text = taxForm['name'] ?? '';
  //           permanentResidenceCtrl.text = taxForm['permanentResidence'] ?? '';
  //           mailingAddressCtrl.text = taxForm['mailingAddress'] ?? '';
  //           treatyCountryCtrl.text = taxForm['treatyCountry'] ?? '';
  //         }
  //       },
  //       onErrorCallback: (message, code) {
  //         isPaymentBillingLoading.value = false;
  //         Constant().showCommonSnackBar(message: "Failed to load withdrawal data", isError: true);
  //       },
  //     ),
  //   );
  // }

  /// LogOut Section  :-
  var isLogOutLoading = false.obs;

  void logoutUser() {
    isLogOutLoading(true);

    ApiClient().postRequest(
      url: ApiConstant.logOutUrl,
      body: {},
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) async {
          isLogOutLoading(false);

          if (data is Map<String, dynamic>) {
            final logoutResponse = LogoutResponse.fromJson(data);
            print("Logout successful: ${logoutResponse.message}");

            // Clear all stored data
            GetStorageData().removeStorage(GetStorageData.authToken);
            GetStorageData().removeStorage(GetStorageData.userData);
            GetStorageData().removeStorage("userPassword");
            GetStorageData().removeStorage("userId");
            
            // Reset login controller state if registered
            if (Get.isRegistered<FLoginController>()) {
              final loginController = Get.find<FLoginController>();
              loginController.emailController.clear();
              loginController.passwordController.clear();
              loginController.rememberMe.value = false;
            }

            // Clear any GetX controllers or services if needed
            // if (Get.isRegistered<YourController>()) {
            //   Get.delete<YourController>();
            // }

            // Show success message
            Constant().showCommonSnackBar(message: logoutResponse.message);

            // Navigate to login and remove all previous routes
            await Get.offAll(() => LoginScreen());
            
            // Optional: Clear app state if needed
            // await Get.reset();
          } else {
            print("Unexpected response format: $data");
            Constant().showCommonSnackBar(message: "Unexpected response format", isError: true);
          }
        },
        onErrorCallback: (message, code) {
          isLogOutLoading(false);
          print("Logout failed: $message");
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  /// Push Notification Section  :-
  var isLoading = false.obs;

  void getNotificationSettings() {
    isLoading(true);

    ApiClient().getRequest(
      url: ApiConstant.notificationSettingsUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isLoading(false);

          try {
            final response = NotificationSettingsResponse.fromJson(
              data as Map<String, dynamic>,
            );

            if (response.notificationSettings != null) {
              final settings = response.notificationSettings!;

              toggleStates["orderConfirmation"] = settings.orderConfirmation?.enabled ?? false;
              toggleStates["orderEdited"] = settings.orderEdited?.enabled ?? false;
              toggleStates["orderInvoice"] = settings.orderInvoice?.enabled ?? false;
              toggleStates["orderCancelled"] = settings.orderCancelled?.enabled ?? false;
              toggleStates["orderRefund"] = settings.orderRefund?.enabled ?? false;
              toggleStates["paymentError"] = settings.paymentError?.enabled ?? false;
              toggleStates["fulfillmentRequest"] = settings.fulfillmentRequest?.enabled ?? false;
              toggleStates["shippingConfirmation"] = settings.shippingConfirmation?.enabled ?? false;
              toggleStates["shippingUpdate"] = settings.shippingUpdate?.enabled ?? false;
              toggleStates["localOrderOutForDelivery"] = settings.localOrderOutForDelivery?.enabled ?? false;
              toggleStates["localOrderDelivered"] = settings.localOrderDelivered?.enabled ?? false;
              toggleStates["localOrderMissedDelivery"] = settings.localOrderMissedDelivery?.enabled ?? false;


              // toggleStates["orderConfirmation"] = settings.orderConfirmation ?? false;
              // toggleStates["orderEdited"] = settings.orderEdited ?? false;
              // toggleStates["orderInvoice"] = settings.orderInvoice ?? false;
              // toggleStates["orderCancelled"] = settings.orderCancelled ?? false;
              // toggleStates["orderRefund"] = settings.orderRefund ?? false;
              // toggleStates["paymentError"] = settings.paymentError ?? false;
              // toggleStates["fulfillmentRequest"] = settings.fulfillmentRequest ?? false;
              // toggleStates["shippingConfirmation"] = settings.shippingConfirmation ?? false;
              // toggleStates["shippingUpdate"] = settings.shippingUpdate ?? false;
              // toggleStates["localOrderOutForDelivery"] = settings.localOrderOutForDelivery ?? false;
              // toggleStates["localOrderDelivered"] = settings.localOrderDelivered ?? false;
              // toggleStates["localOrderMissedDelivery"] = settings.localOrderMissedDelivery ?? false;

              update();
            } else {
              Constant().showCommonSnackBar(
                message: "Invalid data format",
                isError: true,
              );
            }
          } catch (e) {
            Constant().showCommonSnackBar(
              message: "Parsing error: $e",
              isError: true,
            );
          }
        },
        onErrorCallback: (message, code) {
          isLoading(false);
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  void updateNotificationSettings() {
    isLoading(true);

    final body = {
      "orderConfirmation": {
        "enabled": toggleStates["orderConfirmation"] ?? false,
        "message": "Your order has been confirmed!"
      },
      "orderEdited": {
        "enabled": toggleStates["orderEdited"] ?? false,
        "message": "Your order has been updated!"
      },
      "orderInvoice": {
        "enabled": toggleStates["orderInvoice"] ?? false,
        "message": "Your invoice is ready!"
      },
      "orderCancelled": {
        "enabled": toggleStates["orderCancelled"] ?? false,
        "message": "Your order has been cancelled."
      },
      "orderRefund": {
        "enabled": toggleStates["orderRefund"] ?? false,
        "message": "Your refund has been processed."
      },
      "paymentError": {
        "enabled": toggleStates["paymentError"] ?? false,
        "message": "There was an error with your payment."
      },
      "fulfillmentRequest": {
        "enabled": toggleStates["fulfillmentRequest"] ?? false,
        "message": "Your order is being prepared for shipment."
      },
      "shippingConfirmation": {
        "enabled": toggleStates["shippingConfirmation"] ?? false,
        "message": "Your order has been shipped!"
      },
      "shippingUpdate": {
        "enabled": toggleStates["shippingUpdate"] ?? false,
        "message": "Your shipping status has been updated."
      },
      "localOrderOutForDelivery": {
        "enabled": toggleStates["localOrderOutForDelivery"] ?? false,
        "message": "Your order is out for delivery."
      },
      "localOrderDelivered": {
        "enabled": toggleStates["localOrderDelivered"] ?? false,
        "message": "Your order has been delivered."
      },
      "localOrderMissedDelivery": {
        "enabled": toggleStates["localOrderMissedDelivery"] ?? false,
        "message": "We missed you! Please reschedule your delivery."
      },
    };

    ApiClient().putRequest(
      url: ApiConstant.notificationSettingsUrl,
      body: body,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isLoading(false);
          print("Notification update success: $data");
          if (data is Map && data["message"] != null) {
            Constant().showCommonSnackBar(message: data["message"]);
          } else {
            Constant().showCommonSnackBar(message: "Notification settings updated");
          }
        },
        onErrorCallback: (message, code) {
          isLoading(false);
          print("Notification update error: $message");
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }


  // void updateNotificationSettings() {
  //   isLoading(true);
  //
  //   final body = {
  //     "orderConfirmation": toggleStates["orderConfirmation"] ?? false,
  //     "orderEdited": toggleStates["orderEdited"] ?? false,
  //     "orderInvoice": toggleStates["orderInvoice"] ?? false,
  //     "orderCancelled": toggleStates["orderCancelled"] ?? false,
  //     "orderRefund": toggleStates["orderRefund"] ?? false,
  //     "paymentError": toggleStates["paymentError"] ?? false,
  //     "fulfillmentRequest": toggleStates["fulfillmentRequest"] ?? false,
  //     "shippingConfirmation": toggleStates["shippingConfirmation"] ?? false,
  //     "shippingUpdate": toggleStates["shippingUpdate"] ?? false,
  //     "localOrderOutForDelivery": toggleStates["localOrderOutForDelivery"] ?? false,
  //     "localOrderDelivered": toggleStates["localOrderDelivered"] ?? false,
  //     "localOrderMissedDelivery": toggleStates["localOrderMissedDelivery"] ?? false,
  //   };
  //
  //   ApiClient().putRequest(
  //     url: ApiConstant.notificationSettingsUrl,
  //     body: body,
  //     listener: CommonApiResponseListener(
  //       onSuccessCallback: (data) {
  //         isLoading(false);
  //         print("Notification update success: $data");
  //         if (data is Map && data["message"] != null) {
  //           Constant().showCommonSnackBar(message: data["message"]);
  //         } else {
  //           Constant().showCommonSnackBar(message: "Notification settings updated");
  //         }
  //
  //       },
  //       onErrorCallback: (message, code) {
  //         isLoading(false);
  //         print("Notification update error: $message");
  //         Constant().showCommonSnackBar(message: message, isError: true);
  //       },
  //     ),
  //   );
  // }

  final Map<String, String> countryIsoMap = {
    "Afghanistan": "af",
    "Albania": "al",
    "Algeria": "dz",
    "Andorra": "ad",
    "Angola": "ao",
    "Antigua and Barbuda": "ag",
    "Argentina": "ar",
    "Armenia": "am",
    "Australia": "au",
    "Austria": "at",
    "Azerbaijan": "az",
    "Bahamas": "bs",
    "Bahrain": "bh",
    "Bangladesh": "bd",
    "Barbados": "bb",
    "Belarus": "by",
    "Belgium": "be",
    "Belize": "bz",
    "Benin": "bj",
    "Bhutan": "bt",
    "Bolivia": "bo",
    "Bosnia and Herzegovina": "ba",
    "Botswana": "bw",
    "Brazil": "br",
    "Brunei Darussalam": "bn",
    "Bulgaria": "bg",
    "Burkina Faso": "bf",
    "Burundi": "bi",
    "Cabo Verde": "cv",
    "Cambodia": "kh",
    "Cameroon": "cm",
    "Canada": "ca",
    "Central African Republic": "cf",
    "Chad": "td",
    "Chile": "cl",
    "China": "cn",
    "Colombia": "co",
    "Comoros": "km",
    "Congo (Congo-Brazzaville)": "cg",
    "Congo (Democratic Republic of the Congo-Congo-Kinshasa)": "cd",
    "Costa Rica": "cr",
    "Croatia": "hr",
    "Cuba": "cu",
    "Cyprus": "cy",
    "Czech Republic": "cz",
    "Denmark": "dk",
    "Djibouti": "dj",
    "Dominica": "dm",
    "Dominican Republic": "do",
    "Ecuador": "ec",
    "Egypt": "eg",
    "El Salvador": "sv",
    "Equatorial Guinea": "gq",
    "Eritrea": "er",
    "Estonia": "ee",
    "Eswatini": "sz",
    "Ethiopia": "et",
    "Fiji": "fj",
    "Finland": "fi",
    "France": "fr",
    "Gabon": "ga",
    "Gambia": "gm",
    "Georgia": "ge",
    "Germany": "de",
    "Ghana": "gh",
    "Greece": "gr",
    "Grenada": "gd",
    "Guatemala": "gt",
    "Guinea": "gn",
    "Guinea-Bissau": "gw",
    "Guyana": "gy",
    "Haiti": "ht",
    "Honduras": "hn",
    "Hungary": "hu",
    "Iceland": "is",
    "India": "in",
    "Indonesia": "id",
    "Iran": "ir",
    "Iraq": "iq",
    "Ireland": "ie",
    "Israel": "il",
    "Italy": "it",
    "Jamaica": "jm",
    "Japan": "jp",
    "Jordan": "jo",
    "Kazakhstan": "kz",
    "Kenya": "ke",
    "Kiribati": "ki",
    "Korea (North)": "kp",
    "Korea (South)": "kr",
    "Kuwait": "kw",
    "Kyrgyzstan": "kg",
    "Laos": "la",
    "Latvia": "lv",
    "Lebanon": "lb",
    "Lesotho": "ls",
    "Liberia": "lr",
    "Libya": "ly",
    "Liechtenstein": "li",
    "Lithuania": "lt",
    "Luxembourg": "lu",
    "Madagascar": "mg",
    "Malawi": "mw",
    "Malaysia": "my",
    "Maldives": "mv",
    "Mali": "ml",
    "Malta": "mt",
    "Marshall Islands": "mh",
    "Mauritania": "mr",
    "Mauritius": "mu",
    "Mexico": "mx",
    "Micronesia": "fm",
    "Moldova": "md",
    "Monaco": "mc",
    "Mongolia": "mn",
    "Montenegro": "me",
    "Morocco": "ma",
    "Mozambique": "mz",
    "Myanmar": "mm",
    "Namibia": "na",
    "Nauru": "nr",
    "Nepal": "np",
    "Netherlands": "nl",
    "New Zealand": "nz",
    "Nicaragua": "ni",
    "Niger": "ne",
    "Nigeria": "ng",
    "North Macedonia": "mk",
    "Norway": "no",
    "Oman": "om",
    "Pakistan": "pk",
    "Palau": "pw",
    "Panama": "pa",
    "Papua New Guinea": "pg",
    "Paraguay": "py",
    "Peru": "pe",
    "Philippines": "ph",
    "Poland": "pl",
    "Portugal": "pt",
    "Qatar": "qa",
    "Romania": "ro",
    "Russia": "ru",
    "Rwanda": "rw",
    "Saint Kitts and Nevis": "kn",
    "Saint Lucia": "lc",
    "Saint Vincent and the Grenadines": "vc",
    "Samoa": "ws",
    "San Marino": "sm",
    "Sao Tome and Principe": "st",
    "Saudi Arabia": "sa",
    "Senegal": "sn",
    "Serbia": "rs",
    "Seychelles": "sc",
    "Sierra Leone": "sl",
    "Singapore": "sg",
    "Slovakia": "sk",
    "Slovenia": "si",
    "Solomon Islands": "sb",
    "Somalia": "so",
    "South Africa": "za",
    "South Sudan": "ss",
    "Spain": "es",
    "Sri Lanka": "lk",
    "Sudan": "sd",
    "Suriname": "sr",
    "Sweden": "se",
    "Switzerland": "ch",
    "Syria": "sy",
    "Taiwan": "tw",
    "Tajikistan": "tj",
    "Tanzania": "tz",
    "Thailand": "th",
    "Timor-Leste": "tl",
    "Togo": "tg",
    "Tonga": "to",
    "Trinidad and Tobago": "tt",
    "Tunisia": "tn",
    "Turkey": "tr",
    "Turkmenistan": "tm",
    "Tuvalu": "tv",
    "Uganda": "ug",
    "Ukraine": "ua",
    "United Arab Emirates": "ae",
    "United Kingdom": "gb",
    "United States": "us",
    "Uruguay": "uy",
    "Uzbekistan": "uz",
    "Vanuatu": "vu",
    "Vatican City": "va",
    "Venezuela": "ve",
    "Vietnam": "vn",
    "Yemen": "ye",
    "Zambia": "zm",
    "Zimbabwe": "zw",
  };

}
