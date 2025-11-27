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
import 'package:permission_handler/permission_handler.dart';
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
      'onTap': () => Get.to(CustomerSettingsScreen()),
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
  /// Government ID upload state
  Rx<File?> governmentIdImage = Rx<File?>(null);
  RxBool isGovIdUploading = false.obs;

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

  final RxList<String> availableCities = <String>[].obs;
  final RxString selectedCity = ''.obs;

  final Map<String, List<String>> countryCities = {
    'India': ['Ahmedabad', 'Bengaluru','Chennai', 'Delhi', 'Hyderabad', 'Jaipur', 'Kolkata', 'Mumbai', 'Pune', 'Surat'],
    'United States': ['Austin', 'Boston', 'Chicago', 'Dallas', 'Houston', 'Los Angeles', 'Miami', 'New York', 'San Francisco', 'Seattle', 'Washington D.C.'],
    'United Kingdom': ['Birmingham', 'Bristol', 'Edinburgh', 'Glasgow', 'Leeds', 'Liverpool', 'London', 'Manchester', 'Nottingham', 'Sheffield'],
    'Canada': ['Calgary', 'Edmonton', 'Halifax', 'Montreal', 'Ottawa', 'Quebec City', 'Toronto', 'Vancouver', 'Winnipeg'],
    'Australia': ['Adelaide', 'Brisbane', 'Canberra', 'Darwin', 'Gold Coast', 'Hobart', 'Melbourne', 'Perth', 'Sydney'],
    'Germany': ['Berlin', 'Cologne', 'Dresden', 'Düsseldorf', 'Frankfurt', 'Hamburg', 'Leipzig', 'Munich', 'Stuttgart'],
    'France': ['Bordeaux', 'Lille', 'Lyon', 'Marseille', 'Montpellier', 'Nantes', 'Nice', 'Paris', 'Strasbourg', 'Toulouse'],
    'Italy': ['Bologna', 'Florence', 'Genoa', 'Milan', 'Naples', 'Palermo', 'Rome', 'Turin', 'Venice'],
    'Japan': ['Fukuoka', 'Hiroshima', 'Kyoto', 'Nagoya', 'Osaka', 'Sapporo', 'Sendai', 'Tokyo', 'Yokohama'],
    'United Arab Emirates': ['Abu Dhabi', 'Ajman', 'Dubai', 'Fujairah', 'Ras Al Khaimah', 'Sharjah', 'Umm Al Quwain'],
    'China': ['Beijing', 'Chengdu', 'Chongqing', 'Guangzhou', 'Hangzhou', 'Nanjing', 'Shanghai', 'Shenzhen', 'Tianjin', 'Wuhan'],
    'Brazil': ['Belo Horizonte', 'Brasília', 'Curitiba', 'Fortaleza', 'Manaus', 'Porto Alegre', 'Recife', 'Rio de Janeiro', 'Salvador', 'São Paulo'],
    'Mexico': ['Acapulco', 'Cancún', 'Guadalajara', 'Monterrey', 'Mexico City', 'Puebla', 'Tijuana', 'Toluca', 'Veracruz', 'Zapopan'],
    'Russia': ['Moscow', 'Saint Petersburg', 'Novosibirsk', 'Yekaterinburg', 'Nizhny Novgorod', 'Samara', 'Omsk', 'Kazan', 'Chelyabinsk', 'Rostov-on-Don'],
    'South Africa': ['Cape Town', 'Durban', 'Johannesburg', 'Pretoria', 'Port Elizabeth', 'Bloemfontein', 'East London', 'Polokwane', 'Nelspruit', 'Kimberley'],
    'Egypt': ['Alexandria', 'Cairo', 'Giza', 'Port Said', 'Suez', 'Sharm El Sheikh', 'Luxor', 'Aswan', 'Tanta', 'Ismailia'],
    'Nigeria': ['Abuja', 'Benin City', 'Ibadan', 'Kaduna', 'Kano', 'Lagos', 'Maiduguri', 'Port Harcourt', 'Zaria', 'Aba'],
    'Argentina': ['Buenos Aires', 'Córdoba', 'Rosario', 'Mendoza', 'La Plata', 'San Miguel de Tucumán', 'Mar del Plata', 'Salta', 'Santa Fe', 'San Juan'],
    'Chile': ['Antofagasta', 'Arica', 'Calama', 'Castro', 'Chillán', 'Concepción', 'Iquique', 'La Serena', 'Puerto Montt', 'Santiago'],
    'South Korea': ['Busan', 'Daegu', 'Daejeon', 'Gwangju', 'Incheon', 'Sejong', 'Seoul', 'Ulsan'],
    'Turkey': ['Ankara', 'Antalya', 'Bursa', 'Gaziantep', 'Istanbul', 'Izmir', 'Konya', 'Mersin', 'Sanliurfa', 'Adana'],
    'Saudi Arabia': ['Abha', 'Al Khobar', 'Al Madinah', 'Al Qassim', 'Dammam', 'Hail', 'Jeddah', 'Mecca', 'Riyadh', 'Tabuk'],
    'Pakistan': ['Islamabad', 'Karachi', 'Lahore', 'Multan', 'Peshawar', 'Quetta', 'Rawalpindi', 'Sialkot', 'Faisalabad', 'Gujranwala'],
    'Bangladesh': ['Chattogram', 'Dhaka', 'Khulna', 'Rajshahi', 'Sylhet', 'Barishal', 'Rangpur', 'Mymensingh', 'Comilla', 'Narayanganj'],
    'Indonesia': ['Bandung', 'Bekasi', 'Depok', 'Jakarta', 'Makassar', 'Medan', 'Palembang', 'Semarang', 'Surabaya', 'Tangerang'],
    'Thailand': ['Bangkok', 'Chiang Mai', 'Chon Buri', 'Hat Yai', 'Khon Kaen', 'Nakhon Ratchasima', 'Nonthaburi', 'Phuket', 'Samut Prakan', 'Udon Thani'],
    'Vietnam': ['Da Nang', 'Hai Phong', 'Hanoi', 'Ho Chi Minh City', 'Can Tho', 'Bien Hoa', 'Bac Ninh', 'Vinh', 'Nam Dinh', 'Thai Nguyen'],
    'Malaysia': ['George Town', 'Johor Bahru', 'Kuala Lumpur', 'Kota Kinabalu', 'Kuching', 'Melaka', 'Petaling Jaya', 'Shah Alam', 'Subang Jaya', 'Ipoh'],
    'Singapore': ['Central Singapore', 'East Singapore', 'North Singapore', 'North-East Singapore', 'West Singapore'],
    'New Zealand': ['Auckland', 'Christchurch', 'Hamilton', 'Lower Hutt', 'Napier-Hastings', 'Nelson', 'Queenstown', 'Tauranga', 'Wellington', 'Dunedin'],
    'Norway': ['Bergen', 'Drammen', 'Oslo', 'Stavanger', 'Trondheim', 'Drobak', 'Lillehammer', 'Sandefjord', 'Skien', 'Tonsberg'],
    'Sweden': ['Gothenburg', 'Helsingborg', 'Malmo', 'Norrkoping', 'Orebro', 'Stockholm', 'Sundsvall', 'Uppsala', 'Vasteras', 'Visby'],
    'Finland': ['Espoo', 'Helsinki', 'Jyvaskyla', 'Kuopio', 'Lahti', 'Oulu', 'Tampere', 'Turku', 'Vantaa', 'Rovaniemi'],
    'Denmark': ['Aarhus', 'Aalborg', 'Copenhagen', 'Odense', 'Esbjerg', 'Randers', 'Kolding', 'Horsens', 'Vejle', 'Glamsbjerg'],
    'Netherlands': ['Amsterdam', 'The Hague', 'Rotterdam', 'Utrecht', 'Eindhoven', 'Groningen', 'Haarlem', 'Leiden', 'Maastricht', 'Nijmegen'],
    'Belgium': ['Antwerp', 'Brussels', 'Charleroi', 'Ghent', 'Liege', 'Bruges', 'Leuven', 'Namur', 'Mons', 'Kortrijk'],
    'Switzerland': ['Basel', 'Geneva', 'Lausanne', 'Lucerne', 'St. Gallen', 'Zurich'],
    'Austria': ['Graz', 'Linz', 'Salzburg', 'Vienna', 'Innsbruck'],
    'Poland': ['Bydgoszcz', 'Gdansk', 'Krakow', 'Lodz', 'Lublin', 'Poznan', 'Rzeszow', 'Szczecin', 'Wroclaw', 'Zielona Gora'],
    'Czech Republic': ['Brno', 'Hradec Králové', 'Olomouc', 'Ostrava', 'Plzeň', 'Prague', 'Ústí nad Labem'],
    'Slovakia': ['Bratislava', 'Košice', 'Nitra', 'Prešov', 'Trnava', 'Žilina'],
    'Hungary': ['Budapest', 'Debrecen', 'Miskolc', 'Pécs', 'Szeged', 'Sopron'],
    'Romania': ['Bucharest', 'Cluj-Napoca', 'Constanța', 'Iași', 'Timișoara', 'Brașov'],
    'Bulgaria': ['Burgas', 'Plovdiv', 'Sofia', 'Varna', 'Ruse', 'Stara Zagora'],
  };


  String _normalizeCountryKey(String raw) {
    final target = raw.trim().toLowerCase();
    if (target.isEmpty) return '';
    for (final k in countryCities.keys) {
      if (k.toLowerCase() == target) return k;
    }
    for (final k in countryCities.keys) {
      final lk = k.toLowerCase();
      if (lk.contains(target) || target.contains(lk)) return k;
    }
    return '';
  }

  void _refreshCitiesForCountry([String? country]) {
    final input = (country ?? countryName ?? '').trim();
    String key = _normalizeCountryKey(input);
    var list = key.isNotEmpty ? (countryCities[key] ?? []) : <String>[];
    if (list.isEmpty && countryCities.containsKey('India')) {
      key = 'India';
      list = countryCities[key]!;
      countryName ??= key;
    }
    availableCities.assignAll(list);
    final currentCity = fCityController.text.trim();
    if (currentCity.isNotEmpty && list.contains(currentCity)) {
      selectedCity.value = currentCity;
    } else {
      selectedCity.value = '';
      if (currentCity.isNotEmpty && list.isNotEmpty) {
        fCityController.text = '';
      }
    }
  }

  void onCountrySelected(String newCountryName) {
    countryName = newCountryName;
    selectedCity.value = '';
    fCityController.text = '';
    _refreshCitiesForCountry(newCountryName);
  }

  /// N. 05/25
  Rx<File?> profileImageFile = Rx<File?>(null);

  Future<void> pickProfileImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      profileImageFile.value = File(picked.path);
    }
  }

  Future<void> pickGovernmentIdImage() async {
    if (isGovIdUploading.value) return;
    try {
      // Request camera permission explicitly to avoid OEM-specific crashes
      final status = await Permission.camera.request();
      if (!status.isGranted) {
        if (status.isPermanentlyDenied) {
          Constant().showCommonSnackBar(
              message: "Camera permission permanently denied. Enable it in Settings.",
              isError: true);
          await openAppSettings();
        } else {
          Constant().showCommonSnackBar(
              message: "Camera permission is required to take a photo.",
              isError: true);
        }
        return;
      }

      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: CameraDevice.rear,
        maxWidth: 2048,
        maxHeight: 2048,
        imageQuality: 85,
      );
      if (picked == null) return;
      governmentIdImage.value = File(picked.path);
      await uploadGovernmentId();
    } catch (e, st) {
      isGovIdUploading(false);
      debugPrint("pickGovernmentIdImage error: $e\n$st");
      Constant().showCommonSnackBar(message: "Camera error: $e", isError: true);
    }
  }

  Future<void> uploadGovernmentId() async {
    final file = governmentIdImage.value;
    if (file == null) {
      Constant().showCommonSnackBar(message: "Please select Government ID image", isError: true);
      return;
    }
    isGovIdUploading(true);
    try {
      final multipart = await ApiClient().createMultipartFile(file.path);
      await ApiClient().postMultipartSingleFile(
        url: ApiConstant.uploadGovernmentIdUrl,
        fieldName: 'governmentIdImage',
        file: multipart,
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) async {
            Constant().showCommonSnackBar(message: "Government ID uploaded successfully");
            governmentIdImage.value = null;
            await Future.delayed(const Duration(milliseconds: 200));
            // getProfileData();
          },
          onErrorCallback: (error, code) {
            Constant().showCommonSnackBar(message: error, isError: true);
          },
        ),
      );
    } catch (e) {
      Constant().showCommonSnackBar(message: "Failed to upload Government ID: $e", isError: true);
    } finally {
      isGovIdUploading(false);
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
            _refreshCitiesForCountry(countryName);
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
        onSuccessCallback: (data) async {
          print("✅ Profile update success: $data");
          Constant().showCommonSnackBar(message: "Profile updated successfully");
          getProfileData();

          profileImageFile.value = null;

          isProfileLoading(false);
          
          // Delay navigation to ensure UI updates are complete
          await Future.delayed(const Duration(milliseconds: 300));
          
          // Navigate back to previous screen after successful update
          if (Get.isOverlaysOpen) {
            Get.back(closeOverlays: true);
          } else {
            Get.back();
          }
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
