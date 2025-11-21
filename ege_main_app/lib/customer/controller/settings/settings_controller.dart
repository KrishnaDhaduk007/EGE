/// add new N. 01/06
import 'package:ege_main_app/apiservice/api_client.dart';
import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/apiservice/api_listener.dart';
import 'package:ege_main_app/customer/models/settings/address/address_model.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();
  RxBool showClearButton = false.obs;
  RxBool isSearchFocused = false.obs;

  final RxInt selectedAddIndex = 0.obs;
  final RxBool isLoadingAddresses = false.obs;
  final RxList<GetAddressModel> addressList = <GetAddressModel>[].obs;
  final RxList<GetAddressModel> allAddressList = <GetAddressModel>[].obs;
  final RxList<GetAddressModel> filteredAddressList = <GetAddressModel>[].obs;

  void clearSearch() {
    searchController.clear();
    filteredAddressList.value = allAddressList;
    searchFocusNode.requestFocus();
  }

  /// Filter addresses based on search query
  void filterAddresses(String query) {
    if (query.isEmpty) {
      filteredAddressList.value = allAddressList;
    } else {
      filteredAddressList.value = allAddressList.where((address) {
        final searchLower = query.toLowerCase();
        return address.label.toLowerCase().contains(searchLower) ||
            address.address.toLowerCase().contains(searchLower) ||
            address.city.toLowerCase().contains(searchLower) ||
            address.province.toLowerCase().contains(searchLower) ||
            address.country.toLowerCase().contains(searchLower) ||
            address.phone.toLowerCase().contains(searchLower);
      }).toList();
    }
  }

  /// Fetch addresses from API
  void getAddresses() {
    isLoadingAddresses.value = true;
    ApiClient().getRequest(
      url: ApiConstant.getAddresses,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isLoadingAddresses.value = false;
          final response = AddressListResponse.fromJson(data);
          allAddressList.value = response.addresses;
          filteredAddressList.value = response.addresses;
          addressList.value = response.addresses;
        },
        onErrorCallback: (message, statusCode) {
          isLoadingAddresses.value = false;
        },
      ),
    );
  }

  /// Add new address
  void addAddress() {
    if (fullNameController.text.isEmpty ||
        addressController.text.isEmpty ||
        cityController.text.isEmpty ||
        stateNAController.text.isEmpty ||
        phoneController.text.isEmpty) {
      Constant().showCommonSnackBar(message: 'Please fill all required fields', isError: true,);
      return;
    }

    isAddingAddress.value = true;
    ApiClient().postRequest(
      url: ApiConstant.addAddress,
      body: {
        "label": fullNameController.text.trim(),
        "address": addressController.text.trim(),
        "city": cityController.text.trim(),
        "province": stateNAController.text.trim(),
        "postalCode": "",
        "country": selectedCountry.value,
        "type": "shipping",
        "phone": phoneController.text.trim(),
      },
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isAddingAddress.value = false;
          Constant().showCommonSnackBar(message: 'Address added successfully', isError: false,);
          clearAddressForm();
          getAddresses();
          Get.back();
        },
        onErrorCallback: (message, statusCode) {
          Constant().showCommonSnackBar(message: message, isError: false);
          isAddingAddress.value = false;
        },
        successMessage: '',
      ),
    );
  }

  /// Update existing address
  void updateAddress() {
    if (selectedAddressForEdit.value == null) {
      Constant().showCommonSnackBar(message: 'No address selected for editing', isError: true);
      return;
    }

    if (fullNameController.text.isEmpty ||
        addressController.text.isEmpty ||
        cityController.text.isEmpty ||
        stateNAController.text.isEmpty ||
        phoneController.text.isEmpty) {
      Constant().showCommonSnackBar(message: 'Please fill all required fields', isError: true);
      return;
    }

    isAddingAddress.value = true;
    ApiClient().putRequest(
      url: ApiConstant.updateAddress(selectedAddressForEdit.value!.id),
      body: {
        "label": fullNameController.text.trim(),
        "address": addressController.text.trim(),
        "city": cityController.text.trim(),
        "province": stateNAController.text.trim(),
        "postalCode": selectedAddressForEdit.value!.postalCode,
        "country": selectedAddressForEdit.value!.country,
        "phone": phoneController.text.trim(),
      },
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isAddingAddress.value = false;
          Constant().showCommonSnackBar(message: 'Address updated successfully', isError: false);
          clearAddressForm();
          selectedAddressForEdit.value = null;
          getAddresses();
          Get.back();
        },
        onErrorCallback: (message, statusCode) {
          Constant().showCommonSnackBar(message: message, isError: true);
          isAddingAddress.value = false;
        },
        successMessage: '',
      ),
    );
  }

  /// Delete address
  void deleteAddress({required String addressId}) {
    isDeletingAddress.value = true;
    
    ApiClient().deleteRequest<Map<String, dynamic>>(
      url: ApiConstant.deleteAddress(addressId),
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isDeletingAddress.value = false;
          final responseMessage = data["message"] ?? "Address deleted successfully";
          Constant().showCommonSnackBar(message: responseMessage);
          print("Delete Address API Success: $data");
          
          getAddresses();
        },
        onErrorCallback: (error, code) {
          isDeletingAddress.value = false;
          Constant().showCommonSnackBar(message: error, isError: true);
          print("Delete Address API Error: $error");
        },
      ),
    );
  }

  /// Populate form for editing
  void populateFormForEdit(GetAddressModel address) {
    selectedAddressForEdit.value = address;
    fullNameController.text = address.label;
    addressController.text = address.address;
    cityController.text = address.city;
    stateNAController.text = address.province;
    phoneController.text = address.phone;
    selectedCountry.value = address.country;
  }

  /// Clear address form
  void clearAddressForm() {
    fullNameController.clear();
    addressController.clear();
    cityController.clear();
    stateNAController.clear();
    phoneController.clear();
    selectedAddressForEdit.value = null;
  }

  /// Add New Address Section
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateNAController = TextEditingController();

  RxString selectedCountry = 'India'.obs;
  RxBool isAddingAddress = false.obs;
  RxBool isDeletingAddress = false.obs;
  Rx<GetAddressModel?> selectedAddressForEdit = Rx<GetAddressModel?>(null);

  /// Pin Point Section
  final TextEditingController searchLocationController = TextEditingController();
  final FocusNode searchLocationFocusNode = FocusNode();

  /// Push Notification Section
  var orderStatus = true.obs;
  var offers = true.obs;
  var newUpdates = false.obs;
  var subscriptions = false.obs;
  var loginAlerts = true.obs;
  var promos = false.obs;
  var recommendations = true.obs;

   /// Notification Section
  final List<Map<String, dynamic>> generalNotificationList = [
    {
      'icon': Icons.local_offer_outlined,
      'title': 'Promotion',
      'subtitle': 'Hi Jackson, Vouchers for free ship...',
      'badgeCount': 10,
    },
    {
      'icon': Icons.account_balance_wallet_outlined,
      'title': 'EGE Payment',
      'subtitle': 'Hi Jackson, Vouchers for free ship...',
      'badgeCount': 2,
    },
    {
      'icon': Icons.payments_outlined,
      'title': 'Payment',
      'subtitle': 'Hi Jackson, Vouchers for free ship...',
      'badgeCount': 0,
    },
    {
      'icon': Icons.info_outline,
      'title': 'Info',
      'subtitle': 'Hi Jackson, Vouchers for free ship...',
      'badgeCount': 5,
    },
  ];

  final List<Map<String, String>> transactionsList = [
    {
      'title': 'Order Completed',
      'subtitle': 'Thank you, stay safe at home, take care...',
      'time': '3h ago',
    },
    {
      'title': 'Order Completed',
      'subtitle': 'Thank you, stay safe at home, take care...',
      'time': 'Jul 23, 2022',
    },
    {
      'title': 'Order Completed',
      'subtitle': 'Thank you, stay safe at home, take care...',
      'time': 'Jul 10, 2022',
    },
    // New entries added below
    {
      'title': 'Payment Received',
      'subtitle': 'We have received your payment successfully.',
      'time': '1d ago',
    },
    {
      'title': 'Refund Processed',
      'subtitle': 'Your refund has been initiated.',
      'time': 'Jun 2, 2025',
    },
    {
      'title': 'Order Shipped',
      'subtitle': 'Your order has been shipped via Express Delivery.',
      'time': 'May 30, 2025',
    },
    {
      'title': 'Order Delivered',
      'subtitle': 'Your package was delivered successfully.',
      'time': 'May 28, 2025',
    },
    {
      'title': 'Order Canceled',
      'subtitle': 'Your recent order was canceled by the seller.',
      'time': 'May 25, 2025',
    },
  ];


  /// Language Section
  /// Language Section hide
  // TextEditingController searchLanguageController = TextEditingController();
  // FocusNode searchLanguageFocusNode = FocusNode();
  // RxString selectedLanguage = 'English (US)'.obs;
  // RxBool showClearLanguageButton = false.obs;
  // RxList<Map<String, dynamic>> filteredLanguages = <Map<String, dynamic>>[].obs;
  // final List<Map<String, dynamic>> allLanguages = [
  //   {'name': 'English (US)', 'flag': '🇺🇸', 'code': 'en_US'},
  //   {'name': 'English (UK)', 'flag': '🇬🇧', 'code': 'en_UK'},
  //   {'name': 'Indonesian', 'flag': '🇮🇩', 'code': 'id'},
  //   {'name': 'Russia', 'flag': '🇷🇺', 'code': 'ru'},
  //   {'name': 'French', 'flag': '🇫🇷', 'code': 'fr'},
  //   {'name': 'Chinese', 'flag': '🇨🇳', 'code': 'zh'},
  //   {'name': 'Hindi', 'flag': '🇮🇳', 'code': 'hi'},
  //   {'name': 'Arabic', 'flag': '🇸🇦', 'code': 'ar'},
  //   {'name': 'Spanish', 'flag': '🇪🇸', 'code': 'es'},
  //   {'name': 'Portuguese (Brazil)', 'flag': '🇧🇷', 'code': 'pt_BR'},
  //   {'name': 'German', 'flag': '🇩🇪', 'code': 'de'},
  //   {'name': 'Japanese', 'flag': '🇯🇵', 'code': 'ja'},
  //   {'name': 'Korean', 'flag': '🇰🇷', 'code': 'ko'},
  //   {'name': 'Turkish', 'flag': '🇹🇷', 'code': 'tr'},
  //   {'name': 'Italian', 'flag': '🇮🇹', 'code': 'it'},
  // ];

  @override
  void onInit() {
    super.onInit();
    /// Language Section hide
    // filteredLanguages.assignAll(allLanguages);

    searchController.addListener(() {
      showClearButton.value = searchController.text.isNotEmpty;
      filterAddresses(searchController.text);
    });
    getAddresses();
  }

  /// Language Section hide
  // void filterLanguages(String query) {
  //   if (query.isEmpty) {
  //     filteredLanguages.assignAll(allLanguages);
  //   } else {
  //     filteredLanguages.assignAll(
  //       allLanguages.where((lang) =>
  //           lang['name'].toLowerCase().contains(query.toLowerCase())),
  //     );
  //   }
  // }

  // void clearLanguageSearch() {
  //   searchController.clear();
  //   filterLanguages('');
  //   showClearButton.value = false;
  //   FocusScope.of(Get.context!).unfocus();
  // }

  // void selectLanguage(String language) {
  //   print("Selected Language: $language");
  //   selectedLanguage.value = language;
  //   update();
  // }

  @override
  void onClose() {
    searchController.dispose();
    searchFocusNode.dispose();
    super.onClose();
  }

}
