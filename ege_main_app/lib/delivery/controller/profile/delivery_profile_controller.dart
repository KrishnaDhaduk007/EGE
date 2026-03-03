import 'dart:io';

import 'package:dio/dio.dart';
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/customer/mobile/screens/login/mobile_login_screen_1.dart';
import 'package:ege_main_app/customer/models/profile/get_profile_model.dart';
import 'package:ege_main_app/delivery/controller/home/delivery_home_controller.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide MultipartFile;
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class DeliveryProfileController extends GetxController {

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();

  Rx<GetProfileModel?> profileData = Rx<GetProfileModel?>(null);
  RxBool isProfileLoading = false.obs;
  RxBool isUpdateProfileLoading = false.obs;
  Rx<File?> governmentIdImage = Rx<File?>(null);
  RxBool isGovIdUploading = false.obs;
  RxString profileImageUrl = ''.obs;
  Rx<File?> profileImageFile = Rx<File?>(null);
  RxString governmentIdImageUrl = ''.obs;
  RxBool isProfileImageUploading = false.obs;
  RxBool profileImageError = false.obs;

  @override
  void onInit() {
    super.onInit();
    getProfileData();
  }


  Future<void> pickProfileImage() async {
    if (isProfileImageUploading.value) return;
    
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 50
      );
      
      if (picked != null) {
        final file = File(picked.path);
        final fileSize = await file.length();

        if (fileSize > 2 * 1024 * 1024) {
          Constant().showCommonSnackBar(
              message: "Image size too large (${(fileSize / 1024 / 1024).toStringAsFixed(1)}MB). Please choose a smaller image.", 
              isError: true);
          return;
        }
        
        profileImageFile.value = file;
        profileImageError.value = false;
        
        await uploadProfileImage();
      }
    } catch (e) {
      // Constant().showCommonSnackBar(message: "Failed to pick image. Please try again.", isError: true);
      debugPrint("pickProfileImage error: $e");
    }
  }

  void setProfileImageError(bool hasError) {
    profileImageError.value = hasError;
  }

  Future<void> pickGovernmentIdImage() async {
    if (isGovIdUploading.value) return;
    isGovIdUploading(true);
    try {
      governmentIdImage.value = null;
      final status = await Permission.camera.request();
      if (!status.isGranted) {
        if (status.isPermanentlyDenied) {
          Constant().showCommonSnackBar(
              message: "Camera permission permanently denied. Enable it in Settings.", isError: true);
          await openAppSettings();
        } else {
          Constant().showCommonSnackBar(message: "Camera permission is required to take a photo.", isError: true);
        }
        isGovIdUploading(false);
        return;
      }

      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: CameraDevice.rear,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 50
      );
      
      if (picked == null) {
        isGovIdUploading(false);
        return;
      }
      final file = File(picked.path);
      final fileSize = await file.length();

      if (fileSize > 2 * 1024 * 1024) {
        Constant().showCommonSnackBar(
            message: "Image size too large (${(fileSize / 1024 / 1024).toStringAsFixed(1)}MB). Please try again.",
            isError: true);
        isGovIdUploading(false);
        try {
          await file.delete();
        } catch (e) {
          debugPrint("Failed to delete temp file: $e");
        }
        return;
      }
      
      governmentIdImage.value = file;
      await Future.delayed(const Duration(milliseconds: 100));
      
      await uploadGovernmentId();
      
    } catch (e, st) {
      isGovIdUploading(false);
      governmentIdImage.value = null;
      debugPrint("pickGovernmentIdImage error: $e\n$st");
      Constant().showCommonSnackBar(
          message: "Camera error. Please try again.", 
          isError: true);
    }
  }

  Future<void> uploadGovernmentId() async {
    final file = governmentIdImage.value;
    if (file == null) {
      Constant().showCommonSnackBar(message: "Please select Government ID image", isError: true);
      isGovIdUploading(false);
      return;
    }
    
    try {
      if (!await file.exists()) {
        Constant().showCommonSnackBar(
            message: "Image file not found. Please try again.", 
            isError: true);
        isGovIdUploading(false);
        governmentIdImage.value = null;
        return;
      }
      
      final fileSize = await file.length();
      if (fileSize > 2 * 1024 * 1024) {
        Constant().showCommonSnackBar(message: "Image too large for upload. Please try again.", isError: true);
        isGovIdUploading(false);
        governmentIdImage.value = null;
        return;
      }

      final multipart = await ApiClient().createMultipartFile(file.path);
      
      await ApiClient().postMultipartSingleFile(
        url: ApiConstant.uploadGovernmentIdUrl,
        fieldName: 'governmentIdImage',
        file: multipart,
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) {
            try {
              Constant().showCommonSnackBar(message: "Government ID uploaded successfully");
              
              governmentIdImage.value = null;
              getProfileData();
              
              isGovIdUploading(false);
              
            } catch (e) {
              isGovIdUploading(false);
            }
          },
          onErrorCallback: (error, code) {
            try {
              Constant().showCommonSnackBar(message: error, isError: true);
              governmentIdImage.value = null;
              isGovIdUploading(false);
            } catch (e) {
              isGovIdUploading(false);
            }
          },
        ),
      );
    } catch (e) {
      Constant().showCommonSnackBar(message: "Upload failed. Please try again.", isError: true);
      governmentIdImage.value = null;
      isGovIdUploading(false);
    }
  }

  Future<void> uploadProfileImage() async {
    final file = profileImageFile.value;
    if (file == null) {
      Constant().showCommonSnackBar(message: "Please select a profile image", isError: true);
      return;
    }
    
    isProfileImageUploading(true);
    
    try {
      if (!await file.exists()) {
        Constant().showCommonSnackBar(message: "Image file not found. Please try again.", isError: true);
        isProfileImageUploading(false);
        return;
      }
      
      final fileSize = await file.length();
      if (fileSize > 2 * 1024 * 1024) {
        Constant().showCommonSnackBar(message: "Image too large for upload. Please try again.", isError: true);
        isProfileImageUploading(false);
        return;
      }

      final multipart = await ApiClient().createMultipartFile(file.path);
      
      await ApiClient().postMultipartSingleFile(
        url: ApiConstant.uploadProfileImage,
        fieldName: 'profileImage',
        file: multipart,
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) {
            try {
              Constant().showCommonSnackBar(message: "Profile image uploaded successfully");
              
              if (data is Map && data['imageUrl'] != null) {
                profileImageUrl.value = data['imageUrl'].toString();
              }
              
              profileImageFile.value = null;
              profileImageError.value = false;
              
              getProfileData(showLoading: false);
              isProfileImageUploading(false);
              
            } catch (e) {
              isProfileImageUploading(false);
            }
          },
          onErrorCallback: (error, code) {
            try {
              Constant().showCommonSnackBar(message: error, isError: true);
              profileImageFile.value = null;
              isProfileImageUploading(false);
            } catch (e) {
              isProfileImageUploading(false);
            }
          },
        ),
      );
    } catch (e) {
      Constant().showCommonSnackBar(message: "Upload failed. Please try again.", isError: true);
      profileImageFile.value = null;
      isProfileImageUploading(false);
    }
  }

  void deleteProfileImage() {
    profileImageFile.value = null;
  }

  void clearGovernmentIdImage() {
    governmentIdImage.value = null;
    isGovIdUploading.value = false;
  }

  Future<void> pickGovernmentIdFromGallery() async {
    if (isGovIdUploading.value) return;
    
    isGovIdUploading(true);
    
    try {
      governmentIdImage.value = null;
      
      final picker = ImagePicker();
      final picked = await picker.pickImage(source: ImageSource.gallery, maxWidth: 800, maxHeight: 800, imageQuality: 50);
      
      if (picked == null) {
        isGovIdUploading(false);
        return;
      }
      
      final file = File(picked.path);
      final fileSize = await file.length();

      if (fileSize > 2 * 1024 * 1024) {
        Constant().showCommonSnackBar(message: "Image size too large (${(fileSize / 1024 / 1024).toStringAsFixed(1)}MB). Please choose a smaller image.", isError: true);
        isGovIdUploading(false);
        return;
      }
      
      governmentIdImage.value = file;
      
      await Future.delayed(const Duration(milliseconds: 100));
      
      await uploadGovernmentId();
      
    } catch (e) {
      isGovIdUploading(false);
      governmentIdImage.value = null;
      // Constant().showCommonSnackBar(message: "Gallery error. Please try again.", isError: true);
    }
  }

  void showGovernmentIdOptions() {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Select Government ID',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold
              ),
            ),
            SizedBox(height: 20),
            ListTile(
              leading: Icon(Icons.camera_alt),
              title: Text('Take Photo'),
              onTap: () {
                Get.back();
                pickGovernmentIdImage();
              },
            ),
            ListTile(
              leading: Icon(Icons.photo_library),
              title: Text('Choose from Gallery'),
              onTap: () {
                Get.back();
                pickGovernmentIdFromGallery();
              },
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  void getProfileData({bool showLoading = true}) {
    if (showLoading) {
      isProfileLoading(true);
    }

    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.profile,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          profileData.value = GetProfileModel.fromJson(data);
          final profile = profileData.value;
          if (profile != null) {
            nameController.text = profile.firstName;
            emailController.text = profile.email ?? "";
            phoneController.text = profile.mobile.isNotEmpty == true ? profile.mobile : "";
            pinCodeController.text = profile.postalCode.isNotEmpty == true ? profile.postalCode : "";

            if (profile.profileImage != null && profile.profileImage!.isNotEmpty) {
              profileImageUrl.value = profile.profileImage!;
              profileImageError.value = false;
            } else {
              profileImageUrl.value = '';
            }

            if (profile.governmentIdImage != null && profile.governmentIdImage!.isNotEmpty) {
              governmentIdImageUrl.value = profile.governmentIdImage!;
            } else {
              governmentIdImageUrl.value = '';
            }

            profileImageFile.value = null;
          }

          // Update availability in home controller if it exists
          try {
            final homeController = Get.find<DeliveryHomeController>();
            homeController.updateAvailabilityFromProfile();
          } catch (e) {
            // Home controller might not be initialized yet
            print("Home controller not found: $e");
          }

          if (showLoading) {
            isProfileLoading(false);
          }
        },
        onErrorCallback: (message, code) {
          if (showLoading) {
            isProfileLoading(false);
          }
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  void updateProfileData({
    required String firstName,
    required String email,
    required String mobile,
    required String pinCode,
    File? profileImage,
  }) async {
    isUpdateProfileLoading(true);

    Map<String, dynamic> fields = {
      "firstName": firstName,
      "email": email,
      "mobile": mobile,
      "postalCode": pinCode,
    };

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
          Constant().showCommonSnackBar(message: "Profile updated successfully");
          getProfileData();
          profileImageFile.value = null;
          isUpdateProfileLoading(false);
          
          await Future.delayed(const Duration(milliseconds: 300));
          
          if (Get.isOverlaysOpen) {
            Get.back(closeOverlays: true);
          } else {
            Get.back();
          }
        },
        onErrorCallback: (error, code) {
          Constant().showCommonSnackBar(message: error, isError: true);
          isUpdateProfileLoading(false);
        },
      ),
    );
  }

  void cleanupMemory() {
    try {
      governmentIdImage.value = null;
      profileImageFile.value = null;
      isGovIdUploading.value = false;
      isProfileImageUploading.value = false;
      isUpdateProfileLoading.value = false;
      profileImageError.value = false;
    } catch (e) {
      debugPrint("Error during memory cleanup: $e");
    }
  }

  RxBool isLogOutLoading = false.obs;

  void logoutUser() {
    isLogOutLoading(true);

    ApiClient().postRequest(
      url: ApiConstant.logOutUrl,
      body: {},
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) async {
          isLogOutLoading(false);

          GetStorageData().removeStorage(GetStorageData.authToken);
          GetStorageData().removeStorage(GetStorageData.userData);
          GetStorageData().removeStorage("userPassword");
          GetStorageData().removeStorage("userId");
          
          final message = data is Map && data['message'] != null ? data['message'] as String : "Logged out successfully";
          Constant().showCommonSnackBar(message: message);

          await Get.offAll(() => MobileLoginScreen1());
          },
        onErrorCallback: (message, code) {
          isLogOutLoading(false);
          print("Logout failed: $message");
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  @override
  void onClose() {
    cleanupMemory();
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    pinCodeController.dispose();
    super.onClose();
  }
}
