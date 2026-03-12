import 'dart:io';

import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/models/profile/get_profile_model.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:geolocator/geolocator.dart';

class Constant {
  static String assetImagePath = "assets/images/";
  static String svgAssetImagePath = "assets/svg_image/";

  /// ✅ Common SnackBar
  showCommonSnackBar({required String message, bool isError = false}) {
    Get.snackbar(
      "",
      message,
      titleText: SizedBox(),
      backgroundColor: isError ? Colors.redAccent : AppColors.pinkMagenta,
      // backgroundColor:isError?Colors.redAccent: Colors.green,
      colorText: AppColors.backGroundColor,
      snackPosition: SnackPosition.TOP, // or SnackPosition.TOP
      margin: const EdgeInsets.only(bottom: 30, left: 16, right: 16),
      duration: Duration(seconds: 2),
    );
  }
    Future<Position?> getCurrentLocation1() async {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        debugPrint('Location services are disabled.');
        return null;
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          debugPrint('Location permission denied.');
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        debugPrint('Location permission permanently denied.');
        return null;
      }

      try {
        return await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
          timeLimit: const Duration(seconds: 10),
        );
      } catch (e) {
        debugPrint('Location error: $e');
        return null;
      }
    }

  Future<Position?> handleLocationPermission({
    bool showSettingsDialog = true,
    String permissionDeniedMessage = AppTexts.locationPermissionIsRequiredToUseThisFeature,
    String locationDisabledMessage = AppTexts.pleaseEnableLocationServicesToContinue,
  }) async {
    try {

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();

        if (permission == LocationPermission.denied) {
          showCommonSnackBar(message: permissionDeniedMessage, isError: true);
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        showCommonSnackBar(message: AppTexts.locationPermissionPermanentlyDeniedPleaseEnable, isError: true);
        return null;
      }

      if (permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always) {
        print("Getting current position...");

        var pos = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
          timeLimit: const Duration(seconds: 5),
        );


        return pos;
      }

      return null;
    } catch (e) {
      return null;
    }
  }

  /// ✅ Show Location Settings Dialog
  /// Shows dialog to open device location settings
  // void _showLocationSettingsDialog(String message) {
  //   Get.dialog(
  //     AlertDialog(
  //       title: Text("Location Services Disabled"),
  //       content: Text(message),
  //       actions: [
  //         TextButton(
  //           onPressed: () => Get.back(),
  //           child: Text("Cancel"),
  //         ),
  //         TextButton(
  //           onPressed: () {
  //             Get.back();
  //             Geolocator.openLocationSettings();
  //           },
  //           child: Text("Settings"),
  //         ),
  //       ],
  //     ),
  //     barrierDismissible: false,
  //   );
  // }

  /// ✅ Show Permission Settings Dialog
  /// Shows dialog to open app settings for permission
  // void _showPermissionSettingsDialog(String message) {
  //   Get.dialog(
  //     AlertDialog(
  //       title: Text("Permission Required"),
  //       content: Text(message),
  //       actions: [
  //         TextButton(
  //           onPressed: () => Get.back(),
  //           child: Text("Cancel"),
  //         ),
  //         TextButton(
  //           onPressed: () {
  //             Get.back();
  //             openAppSettings();
  //           },
  //           child: Text("Settings"),
  //         ),
  //       ],
  //     ),
  //     barrierDismissible: false,
  //   );
  // }

  /// ✅ Check Location Permission Status
  /// Returns current permission status without requesting
  Future<LocationPermission> checkLocationPermissionStatus() async {
    return await Geolocator.checkPermission();
  }

  /// ✅ Request Single Location Update
  /// Gets one-time location update with permission handling
  Future<Position?> getCurrentLocation({
    LocationAccuracy accuracy = LocationAccuracy.high,
    Duration timeLimit = const Duration(seconds: 10),
  }) async {
    Position? position = await handleLocationPermission();
    if (position != null) {
      return position;
    }
    return null;
  }

  /// Added 08/09
  static String? activeUserId(Rx<GetProfileModel?> profileData) {
    final profileId = profileData.value?.id;
    if (profileId != null && profileId.isNotEmpty) {
      return profileId;
    }
    return GetStorageData().getStorage("userId");
  }

  String formatDate(String isoDate) {
    try {
      final dateTime = DateTime.parse(isoDate);
      return DateFormat('MMM dd, yyyy').format(dateTime);
    } catch (e) {
      return "";
    }
  }

  String formatTime(String isoDate) {
    try {
      final dateTime = DateTime.parse(isoDate);
      return DateFormat('h:mm a').format(dateTime);
    } catch (e) {
      return "";
    }
  }

  String formatDateTime(String isoDate) {
    try {
      final dateTime = DateTime.parse(isoDate);
      final dateStr = DateFormat('dd MMMM yyyy').format(dateTime);
      final timeStr = DateFormat('h:mm a').format(dateTime);
      return "$dateStr, $timeStr";
    } catch (e) {
      return "";
    }
  }

  Future<String> getCurrentLocationAddress() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return 'Location services disabled';
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return 'Location permission denied';
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return 'Location permission permanently denied';
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );

      List<Placemark> placeMarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placeMarks.isNotEmpty) {
        Placemark place = placeMarks.first;

        List<String> addressParts = [];

        if (place.street?.isNotEmpty == true) {
          addressParts.add(place.street!);
        }
        if (place.subLocality?.isNotEmpty == true) {
          addressParts.add(place.subLocality!);
        }
        if (place.locality?.isNotEmpty == true) {
          addressParts.add(place.locality!);
        }
        if (place.administrativeArea?.isNotEmpty == true) {
          addressParts.add(place.administrativeArea!);
        }

        if (addressParts.isEmpty) {
          return 'Current Location';
        }

        return addressParts.join(', ');
      } else {
        return 'Current Location';
      }
    } catch (e) {
      print('Error getting location address: $e');
      return 'Unable to get location';
    }
  }

  /// ✅ Calculate Product Price based on Customer Type
  /// For B2B: returns base price (pricePerKg)
  /// For B2C: returns pricePerKg + (pricePerKg * retailMarkupPercent / 100)
  static double calculatePriceByCustomerType({
    required String customerType, required num pricePerKg,
    required num retailMarkupPercent
  }) {
    if (customerType == ApiParams.b2b) {
      return pricePerKg.toDouble();
    } else {
      return pricePerKg.toDouble() + (pricePerKg.toDouble() * retailMarkupPercent.toDouble() / 100);
    }
  }
}

/// ✅ App Dimensions (Padding, Margin, Fonts, Icons)
class AppDimensions {
  // Padding
  static double paddingSmall = 8.0;
  static double paddingMedium = 16.0;
  static double paddingXMedium = 20.0;
  static double paddingLarge = 24.0;
  static double paddingXLarge = 32.0;
  static double paddingXLarge40 = 40.0;
  static double paddingXLarge60 = 60.0;

  static double webPaddingLarge = 80;

  // Margin
  static const double marginSmall = 8.0;
  static const double marginMedium = 16.0;
  static const double marginLarge = 24.0;
  static const double marginXLarge = 32.0;

  // Font Sizes
  static double fontSmall = 12.0.sp;
  static double fontMedium = 14.0.sp;
  static double fontXMedium = 16.0.sp;
  static double fontLarge = 20.0.sp;
  static double fontXLarge = 24.0.sp;
  static double fontXLarge26 = 26.0.sp;
  static double fontXLarge32 = 32.0.sp;
  static double fontXLarge36 = 36.0.sp;
  static double fontNenoSmall = 10.0.sp;

  // Icon Sizes
  static double iconSmall = 16.0.r;
  static double iconMedium = 24.0.r;
  static double iconLarge = 32.0.r;
  static double iconXLarge = 48.0.r;
  // static const double iconSmall = 16.0;
  // static const double iconMedium = 24.0;
  // static const double iconLarge = 32.0;
  // static const double iconXLarge = 48.0;

  static EdgeInsets paddingAllSmall = EdgeInsets.all(paddingSmall.r);
  static EdgeInsets paddingAllMedium = EdgeInsets.all(paddingMedium.r);
  static EdgeInsets paddingAllXMedium = EdgeInsets.all(paddingXMedium.r);
  static EdgeInsets paddingAllLarge = EdgeInsets.all(paddingLarge.r);
  static EdgeInsets paddingAllXLarge = EdgeInsets.all(paddingXLarge.r);

  static EdgeInsets paddingHorizontalSmall = EdgeInsets.symmetric(horizontal: paddingSmall.w);
  static EdgeInsets paddingHorizontalMedium = EdgeInsets.symmetric(horizontal: paddingMedium.w);
  static EdgeInsets paddingHorizontalXMedium = EdgeInsets.symmetric(horizontal: paddingXMedium.w);
  static EdgeInsets paddingHorizontalLarge = EdgeInsets.symmetric(horizontal: paddingLarge.w);
  static EdgeInsets paddingHorizontalXLarge = EdgeInsets.symmetric(horizontal: paddingXLarge.w);

  // web padding
  static EdgeInsets webPaddingHorizontalXLarge = EdgeInsets.symmetric(horizontal: webPaddingLarge.w);
  static EdgeInsets paddingVerticalSmall = EdgeInsets.symmetric(vertical: paddingSmall.h);
  static EdgeInsets paddingVerticalMedium = EdgeInsets.symmetric(vertical: paddingMedium.h);
  static EdgeInsets paddingVerticalLarge = EdgeInsets.symmetric(vertical: paddingLarge.h);
  static EdgeInsets paddingVerticalXLarge = EdgeInsets.symmetric(vertical: paddingXLarge.h);

  static EdgeInsets paddingTopSmall = EdgeInsets.only(top: paddingSmall.h);
  static EdgeInsets paddingTopMedium = EdgeInsets.only(top: paddingMedium.h);
  static EdgeInsets paddingTopLarge = EdgeInsets.only(top: paddingLarge.h);

  static EdgeInsets paddingBottomSmall = EdgeInsets.only(bottom: paddingSmall.h);
  static EdgeInsets paddingBottomMedium = EdgeInsets.only(bottom: paddingMedium.h);
  static EdgeInsets paddingBottomLarge = EdgeInsets.only(bottom: paddingLarge.h);

  static EdgeInsets paddingLeftSmall = EdgeInsets.only(left: paddingSmall.w);
  static EdgeInsets paddingLeftMedium = EdgeInsets.only(left: paddingMedium.w);
  static EdgeInsets paddingLeftXMedium = EdgeInsets.only(left: paddingXMedium.w);
  static EdgeInsets paddingLeftLarge = EdgeInsets.only(left: paddingLarge.w);

  static EdgeInsets paddingRightSmall = EdgeInsets.only(right: paddingSmall.w);
  static EdgeInsets paddingRightMedium = EdgeInsets.only(right: paddingMedium.w);
  static EdgeInsets paddingRightLarge = EdgeInsets.only(right: paddingLarge.w);

  static EdgeInsets marginAllSmall = EdgeInsets.all(marginSmall.r);
  static EdgeInsets marginAllMedium = EdgeInsets.all(marginMedium.r);
  static EdgeInsets marginAllLarge = EdgeInsets.all(marginLarge.r);
  static EdgeInsets marginAllXLarge = EdgeInsets.all(marginXLarge.r);

  static EdgeInsets paddingHorizontalMediumVerticalSmall = EdgeInsets.symmetric(
      horizontal: paddingMedium.w, vertical: paddingSmall.h);
  static EdgeInsets paddingHorizontalLargeVerticalMedium = EdgeInsets.symmetric(
      horizontal: paddingLarge.w, vertical: paddingMedium.h);
}

/// ✅ Font Weights
class AppFontWeights {
  // Common Font Weights
  static const FontWeight thin = FontWeight.w100;
  static const FontWeight extraLight = FontWeight.w200;
  static const FontWeight light = FontWeight.w300;
  static const FontWeight normal = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight extraBold = FontWeight.w800;
  static const FontWeight black = FontWeight.w900;
  static const FontWeight originalBold = FontWeight.bold;
  // Alternative Names (Same Values)
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight heavy = FontWeight.w900;
}

/// ✅ Status Color Holder
class StatusColor {
  final Color textColor;
  final Color bgColor;

  const StatusColor({required this.textColor, required this.bgColor});
}

/// ✅ Email Validator
bool isValidEmail(
  String? inputString, {
  bool isRequired = false,
}) {
  bool isInputStringValid = false;

  if (!isRequired && (inputString == null ? true : inputString.isEmpty)) {
    isInputStringValid = true;
  }

  if (inputString != null && inputString.isNotEmpty) {
    const pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';

    final regExp = RegExp(pattern);

    isInputStringValid = regExp.hasMatch(inputString);
  }

  return isInputStringValid;
}

/// ✅ Mobile Validator
String? validateMobile(String? phone) {
  if (phone == null || phone.isEmpty) {
    return 'Please enter mobile number';
  }
  if (phone.length != 10) {
    return 'Mobile number must be exactly 10 digits';
  }
  if (!RegExp(r'^[0-9]+$').hasMatch(phone)) {
    return 'Only digits are allowed';
  }
  return null;
}

/// ✅ Name Validator (only alphabets)
String? validateName(String? name, {String fieldName = "Name"}) {
  if (name == null || name.isEmpty) {
    return 'Please enter $fieldName';
  }
  if (!RegExp(r'^[a-zA-Z]+$').hasMatch(name)) {
    return '$fieldName should only contain alphabets';
  }
  return null;
}

/// ✅ Password Validator (Strong Password)
String? validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'Please enter your password';
  }
  if (value.length < 8) {
    return 'Password must be at least 8 characters';
  }
  if (!RegExp(r'[A-Z]').hasMatch(value)) {
    return 'Must contain at least one uppercase letter';
  }
  if (!RegExp(r'[a-z]').hasMatch(value)) {
    return 'Must contain at least one lowercase letter';
  }
  if (!RegExp(r'\d').hasMatch(value)) {
    return 'Must contain at least one number';
  }
  if (!RegExp(r'[!@#\$&*~]').hasMatch(value)) {
    return 'Must contain at least one special character (!@#\$&*~)';
  }
  return null;
}

/// ✅ Confirm Password Validator
String? validateConfirmPassword(String? value, String password) {
  if (value == null || value.isEmpty) {
    return 'Please confirm your password';
  }
  if (value != password) {
    return 'Passwords do not match';
  }
  return null;
}

/// ✅ Pincode Validator (6-digit Indian PIN code)
String? validatePinCode(String? pinCode) {
  if (pinCode == null || pinCode.trim().isEmpty) {
    return AppTexts.pinCodeIsRequired;
  }
  
  String trimmedPinCode = pinCode.trim();
  
  if (trimmedPinCode.length != 6) {
    return AppTexts.pleaseEnterAValidDigitPINCode;
  }
  
  if (!RegExp(r'^[0-9]{6}$').hasMatch(trimmedPinCode)) {
    return AppTexts.pinCodeShouldOnlyContainDigits;
  }
  
  return null;
}

/// ✅ Launch URL (External)
Future<void> launchURL(String url) async {
  final Uri uri = Uri.parse(url);
  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    throw Exception('Could not launch $url');
  }
}

/// Added 01/09
String obscureEmail(String email) {
  int atIndex = email.indexOf('@');

  if (atIndex == -1) {
    return email;
  }

  if (atIndex <= 2) {
    return '*' * atIndex + email.substring(atIndex);
  }

  String visible = email.substring(0, 2);
  String hidden = '*' * (atIndex - 2);
  return visible + hidden + email.substring(atIndex);
}

String getCreateAtDate(String dateKey) {
  if (dateKey.isEmpty) return '';

  try {
    DateTime date = DateFormat('yyyy-MM-dd').parse(dateKey);
    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime transactionDate = DateTime(date.year, date.month, date.day);

    if (transactionDate.isAtSameMomentAs(today)) {
      return "Today, ${DateFormat('MMM d, yyyy').format(date)}";
    } else {
      return DateFormat('MMM d, yyyy').format(date);
    }
  } catch (e) {
    return dateKey;
  }
}

String getDateFormatting(String? dateString) {
  if (dateString == null || dateString.isEmpty) return '';

  try {
    DateTime date = DateTime.parse(dateString);
    return DateFormat('yyyy-MM-dd').format(date);
  } catch (e) {
    return dateString;
  }
}

String obscureMobile(String mobile) {
  if (mobile.length == 10) {
    return "******${mobile.substring(6)}"; // ex: ******1234
  }
  return mobile;
}

String? validateIfsc(String? value) {
  if (value == null || value.trim().isEmpty) {
    return "Please enter IFSC Code";
  }
  RegExp ifscRegex = RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$');
  if (!ifscRegex.hasMatch(value.toUpperCase())) {
    return "Enter a valid IFSC Code";
  }
  return null;
}

/// ✅ Account Number Validator (9–18 digits only)
String? validateAccountNumber(String? value) {
  if (value == null || value.trim().isEmpty) {
    return "Please enter Account Number";
  }

  String trimmed = value.trim();

  if (!RegExp(r'^[0-9]+$').hasMatch(trimmed)) {
    return "Account number should only contain digits";
  }

  if (trimmed.length < 9 || trimmed.length > 18) {
    return "Account number must be between 9–18 digits";
  }

  return null;
}

/// ✅ Pick Image from Gallery
Future<File?> pickImageFromGallery() async {
  final ImagePicker picker = ImagePicker();
  final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);

  if (pickedFile != null) {
    return File(pickedFile.path);
  }
  return null;
}

/// Email or Mobile Validator
String? validateEmailOrMobile(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Please enter email or mobile number';
  }

  final input = value.trim();

  if (RegExp(r'^[0-9]+$').hasMatch(input)) {
    if (input.length != 10) {
      return 'Mobile number must be exactly 10 digits';
    }
    return null;
  }

  if (!isValidEmail(input, isRequired: true)) {
    return 'Please enter a valid email address';
  }

  return null;
}

String formatTimestamp(String timestamp) {
  try {
    final dateTime = DateTime.parse(timestamp);
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  } catch (e) {
    return timestamp;
  }
}


/// Common function to share via apps
/// Enum for share type
enum ShareType { whatsapp, sms, email, copy }

/// Common function to open apps or copy message
Future<void> openAppWithMessage({
  required ShareType type,
  String? message,
  String? phoneNumber,
  String? subject, // for email
}) async {
  String url = "";

  switch (type) {
    case ShareType.whatsapp:
      if (phoneNumber != null && phoneNumber.isNotEmpty) {
        url = "https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message ?? "-")}";
      } else {
        url = "https://wa.me/?text=${Uri.encodeComponent(message ?? "-")}";
      }
      print("WhatsApp URL: $url");
      break;

    case ShareType.sms:
      if (phoneNumber != null && phoneNumber.isNotEmpty) {
        url = "sms:$phoneNumber?body=${Uri.encodeComponent(message ?? "-")}";
      } else {
        url = "sms:?body=${Uri.encodeComponent(message ?? "-")}";
      }
      print("SMS URL: $url");
      break;

    case ShareType.email:
      url = "mailto:?subject=${Uri.encodeComponent(subject ?? "Referral Code")}&body=${Uri.encodeComponent(message ?? "-")}";
      print("Email URL: $url");
      break;

    case ShareType.copy:
      Clipboard.setData(ClipboardData(text: message ?? "-"));
      Get.snackbar("Copied", "Invite code copied to clipboard", snackPosition: SnackPosition.BOTTOM,);
      print("Copied Text: ${message ?? "-"}");
      return;
  }

  final uri = Uri.parse(url);
  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    throw Exception("Could not launch $url");
  }
}


