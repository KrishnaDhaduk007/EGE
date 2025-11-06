import 'dart:io';

import 'package:dio/dio.dart';
import 'package:ege_main_app/apiservice/api_client.dart';
import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/apiservice/api_listener.dart';
import 'package:ege_main_app/customer/models/profile/get_profile_model.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide MultipartFile;
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class DeliveryProfileController extends GetxController {

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  Rx<GetProfileModel?> profileData = Rx<GetProfileModel?>(null);
  RxBool isProfileLoading = false.obs;
  RxBool isUpdateProfileLoading = false.obs;
  Rx<File?> governmentIdImage = Rx<File?>(null);
  RxBool isGovIdUploading = false.obs;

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

  RxString profileImageUrl = ''.obs;
  Rx<File?> profileImageFile = Rx<File?>(null);
  RxString governmentIdImageUrl = ''.obs;
  RxBool profileImageError = false.obs;

  @override
  void onInit() {
    super.onInit();
    getProfileData();
  }


  Future<void> pickProfileImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      profileImageFile.value = File(picked.path);
      profileImageError.value = false; // Reset error state when new image is picked
    }
  }

  void setProfileImageError(bool hasError) {
    profileImageError.value = hasError;
  }

  Future<void> pickGovernmentIdImage() async {
    if (isGovIdUploading.value) return;
    try {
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
            nameController.text = profile.firstName;
            emailController.text = profile.email ?? "";
            phoneController.text = profile.mobile.isNotEmpty == true ? profile.mobile : "";

            if (profile.profileImage != null && profile.profileImage!.isNotEmpty) {
              profileImageUrl.value = profile.profileImage!;
              profileImageError.value = false; // Reset error state when profile image URL is loaded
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
    required String email,
    required String mobile,
    File? profileImage,
  }) async {
    isUpdateProfileLoading(true);

    Map<String, dynamic> fields = {
      "firstName": firstName,
      "email": email,
      "mobile": mobile,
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
        onSuccessCallback: (data) {
          Constant().showCommonSnackBar(message: "Profile updated successfully");
          getProfileData();
          profileImageFile.value = null;
          isUpdateProfileLoading(false);
        },
        onErrorCallback: (error, code) {
          Constant().showCommonSnackBar(message: error, isError: true);
          isUpdateProfileLoading(false);
        },
      ),
    );
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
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
