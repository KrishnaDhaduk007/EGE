/// add new N. 01/06
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();
  RxBool showClearButton = false.obs;
  RxBool isSearchFocused = false.obs;

  final RxInt selectedAddIndex = 0.obs;

  final RxList addressList = [
    {
      'title': 'Home',
      'address': '3891 Ranchview Dr. Richardson, California, United States',
      'phone': '(405) 555-0128',
    },
    {
      'title': 'Office',
      'address': 'Gilman Avenue, San Francisco, California, United States',
      'phone': '(219) 555-0114',
    },
    {
      'title': 'Office 2',
      'address': 'Gilman, San Francisco, California, United States',
      'phone': '(219) 555-0114',
    },
  ].obs;

  void clearSearch() {
    searchController.clear();
    searchFocusNode.requestFocus();
  }

  /// Add New Address Section
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateNAController = TextEditingController();

  RxString selectedCountry = 'United States'.obs;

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
      /// Language Section hide
      // filterLanguages(searchController.text);
    });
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
