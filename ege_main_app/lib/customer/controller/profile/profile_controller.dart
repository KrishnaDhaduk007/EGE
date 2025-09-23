// /// add new N.
// import 'dart:io';
//
// import 'package:dio/dio.dart';
// import 'package:ege_main_app/customer/apiservice/api_client.dart';
// import 'package:ege_main_app/customer/apiservice/api_const.dart';
// import 'package:ege_main_app/customer/apiservice/api_listener.dart';
// import 'package:ege_main_app/customer/models/profile/get_profile_model.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/utils/storage.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart' hide MultipartFile;
// import 'package:image_picker/image_picker.dart';
// import '../../../farmer/screen/transaction/transaction_screen.dart';
// import '../../screens/profile/carbon_Impact_screen.dart';
// import '../../screens/settings/settings_screen.dart';
//
// class ProfileController extends GetxController {
//
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//
//   /// Transactions section
//   final List<Map<String, dynamic>> transactions = [
//     {
//       'date': 'Today, Jul 20, 2025',
//       'orders': [
//         {
//           'id': '#220615V6EDR4FS',
//           'method': 'Credit Card',
//           'amount': '+\$79.97',
//           'status': 'Completed',
//         },
//         {
//           'id': '#220615V5E8758F',
//           'method': 'UPI',
//           'amount': '-\$164.00',
//           'status': 'Canceled',
//         },
//       ]
//     },
//     {
//       'date': 'Jul 15, 2025',
//       'orders': [
//         {
//           'id': '#220615V5D96D7',
//           'method': 'UPI',
//           'amount': '+\$150.00',
//           'status': 'Completed',
//         },
//         {
//           'id': '#220615V5D88DA',
//           'method': 'UPI',
//           'amount': '+\$90.00',
//           'status': 'Completed',
//         },{
//           'id': '#220615V5UTVXJ',
//           'method': 'Debit Card',
//           'amount': '+\$50.00',
//           'status': 'Completed',
//         },
//       ]
//     },
//     {
//       'date': 'Jul 10, 2025',
//       'orders': [
//         {
//           'id': '#220615V5XZ123',
//           'method': 'Credit Card',
//           'amount': '-\$45.00',
//           'status': 'Refunded',
//         },
//         {
//           'id': '#220615V5XZ124',
//           'method': 'Wallet',
//           'amount': '+\$20.00',
//           'status': 'Completed',
//         },
//       ]
//     },
//     {
//       'date': 'Jun 25, 2025',
//       'orders': [
//         {
//           'id': '#220615V5YT567',
//           'method': 'UPI',
//           'amount': '-\$100.00',
//           'status': 'Canceled',
//         },
//         {
//           'id': '#220615V5YT568',
//           'method': 'Debit Card',
//           'amount': '+\$200.00',
//           'status': 'Completed',
//         },
//         {
//           'id': '#220615V5YT569',
//           'method': 'Credit Card',
//           'amount': '+\$75.00',
//           'status': 'Completed',
//         },
//       ]
//     },
//   ];
//
//   /// Carbon Impact Section
//   final List<Map<String, dynamic>> items = [
//     {
//       'icon': "ticket-discount.svg",
//       'title': 'Get Discount',
//       'subtitle': 'Discounts up to 80% on eligible products',
//     },
//     {
//       'icon': "tag.svg",
//       'title': 'Special Voucher',
//       'subtitle': 'Get a special voucher from the store',
//     },
//     {
//       'icon': "medal-star.svg",
//       'title': 'Subscription Benefits',
//       'subtitle': 'Benefits on subscribed item',
//     },
//   ];
//
//   /// web profile
//   final List<Map<String, String>> quickActions = [
//     {'icon': 'wallet.svg', 'label': 'Payment'},
//     {'icon': 'box.svg', 'label': 'Last Order'},
//     {'icon': 'truck-delivery.svg', 'label': 'Track Order'},
//     {'icon': 'star.svg', 'label': 'Review'},
//   ];
//   final List<Map<String, dynamic>> profileMenuItems = [
//     {
//       'icon': 'wallet_gray.svg',
//       'title': 'Transaction',
//       'onTap': () => Get.to(TransactionScreen()),
//     },
//     {
//       'icon': 'low_carbon.svg',
//       'title': 'Carbon Impact',
//       'onTap': () => Get.to(CarbonImpactScreen()),
//     },
//     {
//       'icon': 'setting.svg',
//       'title': 'Settings',
//       'onTap': () => Get.to(SettingsScreen()),
//     },
//     {
//       'icon': 'question-circle-outlined.svg',
//       'title': 'Get Help',
//       'onTap': () {},
//     },
//   ];
//   final reviewList = <Map<String, dynamic>>[].obs;
//   int quantity = 1;
//   int selectedImageIndex = 0;
//   RxDouble rating2 = 0.0.obs;
//   var isStarred = false.obs;
//   var isFavorite = false.obs;
//   final selectedReviewTab = 'product'.obs;
//   RxString profileImageUrl = ''.obs;
//
//
//   void toggleStar() {
//     isStarred.value = !isStarred.value;
//   }
//
//   void toggleFavorite() {
//     isFavorite.value = !isFavorite.value;
//   }
//
//   @override
//   void onInit() {
//     super.onInit();
//     reviewList.value = [
//       {
//         'name': 'Emily Carter',
//         'review': 'The quality of these Product for simple and cooking',
//         'rating': 4.0,
//       },
//       {
//         'name': 'Ben Muller',
//         'review': 'Good value, great size and taste. The food choice us all.',
//         'rating': 3.5,
//       },
//       {
//         'name': 'Sophia Nguyen',
//         'review': 'High quality and fresh storage—just the way. Best choice for cooking and even better than in season. Quality is really impressive love this product!',
//         'rating': 5.0,
//       },
//     ];
//
//     getProfileData();
//
//   }
//
//   Rx<GetProfileModel?> profileData = Rx<GetProfileModel?>(null);
//   RxBool isProfileLoading = false.obs;
//
//   /// N. 04/07
//   TextEditingController fFirstNameController = TextEditingController();
//   TextEditingController fLastNameController = TextEditingController();
//   TextEditingController fEmailController = TextEditingController();
//   TextEditingController fAddressController = TextEditingController();
//   TextEditingController fCityController = TextEditingController();
//   TextEditingController fNumberController = TextEditingController();
//   TextEditingController fPostalController = TextEditingController();
//   String? countryName;
//   RxBool isEditMode = false.obs;
//
//   /// N. 05/25
//   Rx<File?> profileImageFile = Rx<File?>(null);
//
//   Future<void> pickProfileImage() async {
//     final picker = ImagePicker();
//     final picked = await picker.pickImage(source: ImageSource.gallery);
//     if (picked != null) {
//       profileImageFile.value = File(picked.path);
//     }
//   }
//
//   void setProfileRating(double rating) {
//     // final userId = profileData.value?.id;
//     final userId = Constant.activeUserId(profileData);
//
//     if (userId == null) {
//       Constant().showCommonSnackBar(message: "User ID not found", isError: true);
//       return;
//     }
//
//     Map<String, dynamic> body = {"userId": userId, "rating": rating};
//
//     ApiClient().postRequest<Map<String, dynamic>>(
//       url: ApiConstant.setProfileRatingUrl,
//       body: body,
//       listener: CommonApiResponseListener<Map<String, dynamic>>(
//         onSuccessCallback: (data) {
//           Constant().showCommonSnackBar(message: "Rating submitted successfully");
//           print("✅ Rating API Success: $data");
//
//           getProfileData();
//         },
//         onErrorCallback: (error, code) {
//           Constant().showCommonSnackBar(message: error, isError: true);
//           print("❌ Rating API Error: $error");
//         },
//       ),
//     );
//   }
//
//   void deleteProfileImage() {
//     profileImageFile.value = null;
//   }
//
//   void getProfileData() {
//     isProfileLoading(true);
//
//     ApiClient().getRequest<Map<String, dynamic>>(
//       url: ApiConstant.profile,
//       listener: CommonApiResponseListener<Map<String, dynamic>>(
//         onSuccessCallback: (data) {
//           profileData.value = GetProfileModel.fromJson(data);
//           final profile = profileData.value;
//           if (profile != null) {
//             fFirstNameController.text = profile.firstName;
//             fLastNameController.text = profile.lastName;
//             fEmailController.text = "";
//             fNumberController.text = profile.mobile.isNotEmpty == true ? profile.mobile : "";
//             countryName = profile.country.isNotEmpty ? profile.country : 'India';
//             fCityController.text = profile.city.isNotEmpty ? profile.city : '';
//             fAddressController.text = (profile.address != null && profile.address!.isNotEmpty)? profile.address! : '';
//             fPostalController.text = profile.postalCode.isNotEmpty ? profile.postalCode : '';
//             countryName = profile.country.isNotEmpty ? profile.country : 'Surat';
//             rating2.value = profile.profileRating;
//
//             if (profile.profileImage != null && profile.profileImage!.isNotEmpty) {
//               profileImageUrl.value = profile.profileImage!;
//             } else {
//               profileImageUrl.value = '';
//             }
//
//             profileImageFile.value = null;
//
//           }
//
//
//           isProfileLoading(false);
//         },
//         onErrorCallback: (message, code) {
//           isProfileLoading(false);
//           Constant().showCommonSnackBar(message: message, isError: true);
//         },
//       ),
//     );
//   }
//
//   // Future<void> updateProfileData({
//   //   required String firstName,
//   //   required String lastName,
//   //   required String email,
//   //   required String mobile,
//   //   required String address,
//   //   required String city,
//   //   required String province,
//   //   required String postalCode,
//   //   required String country,
//   //   required String industry,
//   //   File? profileImage,
//   // }) async {
//   //   isProfileLoading(true);
//   //
//   //   Map<String, dynamic> fields = {
//   //     "firstName": firstName,
//   //     "lastName": lastName,
//   //     "email": email,
//   //     "mobile": mobile,
//   //     "industry": industry,
//   //     "address": address,
//   //     "city": city,
//   //     "province": province,
//   //     "postalCode": postalCode,
//   //     "country": country,
//   //   };
//   //
//   //   List<MultipartFile> files = [];
//   //   if (profileImage != null) {
//   //     MultipartFile file = await ApiClient().createMultipartFile(profileImage.path);
//   //     files.add(file);
//   //   }
//   //
//   //   ApiClient().postMultipartRequest(
//   //     url: ApiConstant.updateProfile,
//   //     fields: fields,
//   //     files: files,
//   //     listener: CommonApiResponseListener(
//   //       onSuccessCallback: (data) {
//   //         print("✅ Profile update success: $data");
//   //         Constant().showCommonSnackBar(message: "Profile updated successfully");
//   //         getProfileData();
//   //         profileImageFile.value = null;
//   //         isProfileLoading(false);
//   //       },
//   //       onErrorCallback: (error, code) {
//   //         print("❌ Profile update failed: $error");
//   //         Constant().showCommonSnackBar(message: error, isError: true);
//   //         isProfileLoading(false);
//   //       },
//   //     ),
//   //   );
//   // }
//
//
//   void updateProfileData({
//     required String firstName,
//     required String lastName,
//     required String email,
//     required String mobile,
//     required String address,
//     required String city,
//     required String province,
//     required String postalCode,
//     required String country,
//     required String industry,
//     File? profileImage,
//   }) async {
//     isProfileLoading(true);
//
//     Map<String, dynamic> fields = {
//       "firstName": firstName,
//       "lastName": lastName,
//       "email": email,
//       "mobile": mobile,
//       "industry": industry,
//       "address": address,
//       "city": city,
//       "province": province,
//       "postalCode": postalCode,
//       "country": country,
//       // "addresses[0][address]": address,
//       // "addresses[0][city]": city,
//       // "addresses[0][province]": province,
//       // "addresses[0][postalCode]": postalCode,
//       // "addresses[0][country]": country,
//     };
//
//     if (profileImage != null) {
//       MultipartFile file = await ApiClient().createMultipartFile(profileImage.path);
//       fields["profileImage"] = file;
//     }
//
//     ApiClient().postMultipartRequest(
//       url: ApiConstant.updateProfile,
//       fields: fields,
//       files: [],
//       listener: CommonApiResponseListener(
//         onSuccessCallback: (data) {
//           print("✅ Profile update success: $data");
//           Constant().showCommonSnackBar(message: "Profile updated successfully");
//           getProfileData();
//
//           profileImageFile.value = null;
//
//           isProfileLoading(false);
//         },
//         onErrorCallback: (error, code) {
//           print("❌ Profile update failed: $error");
//           Constant().showCommonSnackBar(message: error, isError: true);
//           isProfileLoading(false);
//         },
//       ),
//     );
//   }
//
//   @override
//   void onClose() {
//     fFirstNameController.dispose();
//     fLastNameController.dispose();
//     fEmailController.dispose();
//     fNumberController.dispose();
//     fAddressController.dispose();
//     fCityController.dispose();
//     fPostalController.dispose();
//     super.onClose();
//   }
// }
/// add new N.
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:ege_main_app/apiservice/api_client.dart';
import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/apiservice/api_listener.dart';
import 'package:ege_main_app/customer/mobile/screens/profile/carbon_Impact_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/settings/settings_screen.dart';
import 'package:ege_main_app/customer/models/profile/get_profile_model.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide MultipartFile;
import 'package:image_picker/image_picker.dart';
import '../../../farmer/screen/transaction/transaction_screen.dart';

class ProfileController extends GetxController {

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  /// Transactions section
  final List<Map<String, dynamic>> transactions = [
    {
      'date': 'Today, Jul 20, 2025',
      'orders': [
        {
          'id': '#220615V6EDR4FS',
          'method': 'Credit Card',
          'amount': '+\$79.97',
          'status': 'Completed',
        },
        {
          'id': '#220615V5E8758F',
          'method': 'UPI',
          'amount': '-\$164.00',
          'status': 'Canceled',
        },
      ]
    },
    {
      'date': 'Jul 15, 2025',
      'orders': [
        {
          'id': '#220615V5D96D7',
          'method': 'UPI',
          'amount': '+\$150.00',
          'status': 'Completed',
        },
        {
          'id': '#220615V5D88DA',
          'method': 'UPI',
          'amount': '+\$90.00',
          'status': 'Completed',
        },{
          'id': '#220615V5UTVXJ',
          'method': 'Debit Card',
          'amount': '+\$50.00',
          'status': 'Completed',
        },
      ]
    },
    {
      'date': 'Jul 10, 2025',
      'orders': [
        {
          'id': '#220615V5XZ123',
          'method': 'Credit Card',
          'amount': '-\$45.00',
          'status': 'Refunded',
        },
        {
          'id': '#220615V5XZ124',
          'method': 'Wallet',
          'amount': '+\$20.00',
          'status': 'Completed',
        },
      ]
    },
    {
      'date': 'Jun 25, 2025',
      'orders': [
        {
          'id': '#220615V5YT567',
          'method': 'UPI',
          'amount': '-\$100.00',
          'status': 'Canceled',
        },
        {
          'id': '#220615V5YT568',
          'method': 'Debit Card',
          'amount': '+\$200.00',
          'status': 'Completed',
        },
        {
          'id': '#220615V5YT569',
          'method': 'Credit Card',
          'amount': '+\$75.00',
          'status': 'Completed',
        },
      ]
    },
  ];

  /// Carbon Impact Section
  final List<Map<String, dynamic>> items = [
    {
      'icon': "ticket-discount.svg",
      'title': 'Get Discount',
      'subtitle': 'Discounts up to 80% on eligible products',
    },
    {
      'icon': "tag.svg",
      'title': 'Special Voucher',
      'subtitle': 'Get a special voucher from the store',
    },
    {
      'icon': "medal-star.svg",
      'title': 'Subscription Benefits',
      'subtitle': 'Benefits on subscribed item',
    },
  ];

  /// web profile
  final List<Map<String, String>> quickActions = [
    {'icon': 'wallet.svg', 'label': 'Payment'},
    {'icon': 'box.svg', 'label': 'Last Order'},
    {'icon': 'truck-delivery.svg', 'label': 'Track Order'},
    {'icon': 'star.svg', 'label': 'Review'},
  ];
  final List<Map<String, dynamic>> profileMenuItems = [
    {
      'icon': 'wallet_gray.svg',
      'title': 'Transaction',
      'onTap': () => Get.to(TransactionScreen()),
    },
    {
      'icon': 'low_carbon.svg',
      'title': 'Carbon Impact',
      'onTap': () => Get.to(CarbonImpactScreen()),
    },
    {
      'icon': 'setting.svg',
      'title': 'Settings',
      'onTap': () => Get.to(CSettingsScreen()),
    },
    {
      'icon': 'question-circle-outlined.svg',
      'title': 'Get Help',
      'onTap': () {},
    },
  ];

  final List<Map<String, dynamic>> generalMenuItems = [
    {
      'icon': 'person.svg',
      'title': 'Account Setting',
      'onTap': () {},
    },
    {
      'icon': 'location.svg',
      'title': 'Address List',
      'onTap': () {},
    },
    {
      'icon': 'card_new.svg',
      'title': 'Manage Payment',
      'onTap': () {},
    },
    {
      'icon': 'frame.svg',
      'title': 'Manage Subscription',
      'onTap': () {},
    },
  ];

  final List<Map<String, dynamic>> settingMenuItems = [
    {
      'icon': 'location.svg',
      'title': 'Notifications',
      'onTap': () {},
    },
    {
      'icon': 'language.svg',
      'title': 'Language',
      'onTap': () {},
    },
  ];

  final List<Map<String, dynamic>> othersMenuItems = [
    {
      'icon': 'question-circle-outlined.svg',
      'title': 'Get Help',
      'onTap': () {},
    },
    {
      'icon': 'lock.svg',
      'title': 'Privacy & Policy',
      'onTap': () {},
    },
    {
      'icon': 'star.svg',
      'title': 'Rate Us',
      'onTap': () {},
    },
  ];

  final reviewList = <Map<String, dynamic>>[].obs;
  int quantity = 1;
  int selectedImageIndex = 0;
  RxDouble rating2 = 0.0.obs;
  var isStarred = false.obs;
  var isFavorite = false.obs;
  final selectedReviewTab = 'product'.obs;
  RxString profileImageUrl = ''.obs;

  void toggleStar() {
    isStarred.value = !isStarred.value;
  }

  void toggleFavorite() {
    isFavorite.value = !isFavorite.value;
  }

  @override
  void onInit() {
    super.onInit();
    reviewList.value = [
      {
        'name': 'Emily Carter',
        'review': 'The quality of these Product for simple and cooking',
        'rating': 4.0,
      },
      {
        'name': 'Ben Muller',
        'review': 'Good value, great size and taste. The food choice us all.',
        'rating': 3.5,
      },
      {
        'name': 'Sophia Nguyen',
        'review': 'High quality and fresh storage—just the way. Best choice for cooking and even better than in season. Quality is really impressive love this product!',
        'rating': 5.0,
      },
    ];

    getProfileData();

  }

  Rx<GetProfileModel?> profileData = Rx<GetProfileModel?>(null);
  RxBool isProfileLoading = false.obs;

  /// N. 04/07
  TextEditingController fFirstNameController = TextEditingController();
  TextEditingController fLastNameController = TextEditingController();
  TextEditingController fEmailController = TextEditingController();
  TextEditingController fAddressController = TextEditingController();
  TextEditingController fCityController = TextEditingController();
  TextEditingController fNumberController = TextEditingController();
  TextEditingController fPostalController = TextEditingController();
  String? countryName;
  RxBool isEditMode = false.obs;

  /// N. 05/25
  Rx<File?> profileImageFile = Rx<File?>(null);

  Future<void> pickProfileImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      profileImageFile.value = File(picked.path);
    }
  }

  void setProfileRating(double rating) {
    // final userId = profileData.value?.id;
    final userId = profileData.value!.id.isNotEmpty ? profileData.value?.id : Constant.activeUserId(profileData);

    if (userId == null) {
      Constant().showCommonSnackBar(message: "User ID not found", isError: true);
      return;
    }

    Map<String, dynamic> body = {"userId": userId, "rating": rating};

    ApiClient().postRequest<Map<String, dynamic>>(
      url: ApiConstant.setProfileRatingUrl,
      body: body,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          Constant().showCommonSnackBar(message: "Rating submitted successfully");
          print("✅ Rating API Success: $data");

          getProfileData();
        },
        onErrorCallback: (error, code) {
          Constant().showCommonSnackBar(message: error, isError: true);
          print("❌ Rating API Error: $error");
        },
      ),
    );
  }

  void deleteProfileImage() {
    profileImageFile.value = null;
  }

  void getProfileData() {
    isProfileLoading(true);

    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.profile,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          profileData.value = GetProfileModel.fromJson(data);
          final profile = profileData.value;
          if (profile != null) {
            fFirstNameController.text = profile.firstName;
            fLastNameController.text = profile.lastName;
            fEmailController.text = "";
            fNumberController.text = profile.mobile.isNotEmpty == true ? profile.mobile : "";
            countryName = profile.country.isNotEmpty ? profile.country : 'India';
            fCityController.text = profile.city.isNotEmpty ? profile.city : '';
            fAddressController.text = (profile.address != null && profile.address!.isNotEmpty)? profile.address! : '';
            fPostalController.text = profile.postalCode.isNotEmpty ? profile.postalCode : '';
            countryName = profile.country.isNotEmpty ? profile.country : 'Surat';
            rating2.value = profile.profileRating;

            if (profile.profileImage != null && profile.profileImage!.isNotEmpty) {
              profileImageUrl.value = profile.profileImage!;
            } else {
              profileImageUrl.value = '';
            }

            profileImageFile.value = null;

          }


          isProfileLoading(false);
        },
        onErrorCallback: (message, code) {
          isProfileLoading(false);
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  void updateProfileData({
    required String firstName,
    required String lastName,
    required String email,
    required String mobile,
    required String address,
    required String city,
    required String province,
    required String postalCode,
    required String country,
    required String industry,
    File? profileImage,
  }) async {
    isProfileLoading(true);

    Map<String, dynamic> fields = {
      "firstName": firstName,
      "lastName": lastName,
      "email": email,
      "mobile": mobile,
      "industry": industry,
      "address": address,
      "city": city,
      "province": province,
      "postalCode": postalCode,
      "country": country,
    };

    // if (profileImage != null) {
    //   MultipartFile file = await ApiClient().createMultipartFile(profileImage.path);
    //   fields["profileImage"] = file;
    // }

    List<MultipartFile> files = [];

    if (profileImage != null) {
      MultipartFile file = await ApiClient().createMultipartFile(profileImage.path);
      files.add(file);
    }

    ApiClient().postMultipartRequest(
      url: ApiConstant.updateProfile,
      fields: fields,
      files: files,
      isProfileUrl: true,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          print("✅ Profile update success: $data");
          Constant().showCommonSnackBar(message: "Profile updated successfully");
          getProfileData();

          profileImageFile.value = null;

          isProfileLoading(false);
        },
        onErrorCallback: (error, code) {
          print("❌ Profile update failed: $error");
          Constant().showCommonSnackBar(message: error, isError: true);
          isProfileLoading(false);
        },
      ),
    );
  }

  @override
  void onClose() {
    fFirstNameController.dispose();
    fLastNameController.dispose();
    fEmailController.dispose();
    fNumberController.dispose();
    fAddressController.dispose();
    fCityController.dispose();
    fPostalController.dispose();
    super.onClose();
  }
}
