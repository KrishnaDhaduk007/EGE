// import 'dart:io';
// import 'package:get/get.dart';
//
// class DVehicleController extends GetxController {
//   var vehicleImages = <File?>[null].obs;
//   var rcBookImage = Rxn<File>();
//   var insuranceStatus = Rxn<String>();
//
//   Future<void> pickVehicleImage(Future<File?> Function() pickImageFromGallery) async {
//     if (vehicleImages.length - 1 >= 7) {
//       Get.snackbar('Limit Reached', 'You can only add up to 7 images.', snackPosition: SnackPosition.BOTTOM,
//       );
//       return;
//     }
//
//     File? pickedFile = await pickImageFromGallery();
//     if (pickedFile != null) {
//       vehicleImages.insert(1, pickedFile);
//     }
//   }
//
//   Future<void> pickRCBookImage(Future<File?> Function() pickImageFromGallery) async {
//     File? pickedFile = await pickImageFromGallery();
//     if (pickedFile != null) {
//       rcBookImage.value = pickedFile;
//     }
//   }
//
//   void updateInsuranceStatus(String? status) {
//     insuranceStatus.value = status;
//   }
// }
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:ege_main_app/apiservice/api_client.dart';
import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/apiservice/api_listener.dart';
import 'package:ege_main_app/delivery/model/vehicle/delivery_get_vehicles_detail_model.dart';
import 'package:ege_main_app/delivery/model/vehicle/delivery_vehicle_model.dart';
import 'package:ege_main_app/delivery/screen/vehicle/delivery_vehicle_screen.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide MultipartFile;

class DVehicleController extends GetxController {
  final TextEditingController vehicleNameController = TextEditingController();
  final TextEditingController registrationNumberController = TextEditingController();
  final TextEditingController ownerNameController = TextEditingController();
  var vehicleImages = <File?>[null].obs;
  var rcBookImage = Rxn<File>();
  var insuranceStatus = Rxn<String>();
  var isRegisterLoading = false.obs;

  var getAllVehiclesData = <GetVehiclesModel>[].obs;
  var isVehiclesLoading = false.obs;

  var isVehicleDetailLoading = false.obs;
  var vehicleByIdDetails = Rxn<GetVehiclesDetailModel>();


  @override
  void onInit() {
    super.onInit();
    getAllVehicles();
  }

  void getAllVehicles() {
    isVehiclesLoading(true);

    ApiClient().getRequest(
      url: ApiConstant.getVehiclePartnerUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          try {
            final List<dynamic> jsonList = data as List<dynamic>;
            final List<GetVehiclesModel> vehicles = jsonList.map((e) => GetVehiclesModel.fromJson(e)).toList();

            getAllVehiclesData.value = vehicles;

          } catch (e) {
            Constant().showCommonSnackBar(message:e.toString(), isError: true);
          } finally {
            isVehiclesLoading(false);
          }
        },
        onErrorCallback: (message, code) {
          isVehiclesLoading(false);
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  void getVehicleDetail(String vehicleId) {
    isVehicleDetailLoading(true);

    ApiClient().getRequest(
      url: "${ApiConstant.getVehiclePartnerUrl}/$vehicleId",
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          try {
            vehicleByIdDetails.value = GetVehiclesDetailModel.fromJson(data as Map<String, dynamic>);

            vehicleNameController.text = vehicleByIdDetails.value?.vehicleName ?? "";
            registrationNumberController.text = vehicleByIdDetails.value?.registrationNumber ?? "";
            ownerNameController.text = vehicleByIdDetails.value?.ownerName ?? "";
            insuranceStatus.value = normalizeInsuranceStatus(vehicleByIdDetails.value?.insuranceAndPUC);

            if ((vehicleByIdDetails.value?.rcBook ?? "").isNotEmpty) {
              rcBookImage.value = null;
            }

            vehicleImages.clear();
            vehicleImages.add(null);
            if (vehicleByIdDetails.value?.vehiclePhotos.isNotEmpty ?? false) {
              for (var url in vehicleByIdDetails.value!.vehiclePhotos) {
                vehicleImages.add(File(url));
              }
            }

          } catch (e) {
            Constant().showCommonSnackBar(message: e.toString(), isError: true);
          } finally {
            isVehicleDetailLoading(false);
          }
        },
        onErrorCallback: (message, code) {
          isVehicleDetailLoading(false);
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  void deleteVehicle(String vehicleId) {
    ApiClient().deleteRequest(
      url: "${ApiConstant.getVehiclePartnerUrl}/$vehicleId",
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          String message = "Vehicle deleted successfully!";

          if (data is Map<String, dynamic> && data['message'] != null) {
            message = data['message'].toString();
          }

          Constant().showCommonSnackBar(message: message);
          getAllVehicles();

          if (Get.isOverlaysClosed) {
            Get.back();
          }
        },
        onErrorCallback: (message, code) {
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  Future<void> registerVehicle({
    required String vehicleType, required String vehicleName,
    required String registrationNumber, required String ownerName,
  }) async {
    try {
      isRegisterLoading.value = true;

      final fields = {
        "vehicleType": vehicleType,
        "vehicleName": vehicleName,
        "registrationNumber": registrationNumber,
        "ownerName": ownerName,
        "insuranceAndPUC": insuranceStatus.value ?? "No",
      };

      List<MultipartFile> files = [];

      for (var file in vehicleImages) {
        if (file != null) {
          files.add(await ApiClient().createMultipartFile(file.path));
        }
      }

      if (rcBookImage.value != null) {
        files.add(await ApiClient().createMultipartFile(rcBookImage.value!.path));
      }

      await ApiClient().postMultipartRequest(
        url: ApiConstant.vehicleRegisterUrl,
        fields: fields, files: [],
        vehiclePhotos: [
          for (var file in vehicleImages) if (file != null) await ApiClient().createMultipartFile(file.path),
        ],
        rcBook: rcBookImage.value != null ? await ApiClient().createMultipartFile(rcBookImage.value!.path) : null,
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) async {
            isRegisterLoading.value = false;
            String message;
            
            if (data is Map<String, dynamic>) {
              message = data['message']?.toString() ?? "Vehicle registered successfully!!!";
            } else {
              message = "Vehicle registered successfully!!!";
            }
            
            getAllVehicles();
            if (Get.isOverlaysOpen) {
              Get.back(closeOverlays: true);
            } else {
              Get.back();
            }
            await Future.delayed(const Duration(milliseconds: 300), () {
              Constant().showCommonSnackBar(message: message);
            });
            },
          onErrorCallback: (message, code) {
            isRegisterLoading.value = false;
            Constant().showCommonSnackBar(message: message, isError: true);
          },
        ),
      );
    } catch (e) {
      Constant().showCommonSnackBar(message: e.toString(), isError: true);
    } finally {
      isRegisterLoading.value = false;
    }
  }

  Future<void> pickVehicleImage(
      Future<File?> Function() pickImageFromGallery) async {
    if (vehicleImages.length - 1 >= 7) {
      Get.snackbar(
        'Limit Reached',
        'You can only add up to 7 images.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    File? pickedFile = await pickImageFromGallery();
    if (pickedFile != null) {
      vehicleImages.insert(1, pickedFile);
    }
  }

  Future<void> pickRCBookImage(
      Future<File?> Function() pickImageFromGallery) async {
    File? pickedFile = await pickImageFromGallery();
    if (pickedFile != null) {
      rcBookImage.value = pickedFile;
    }
  }

  void updateInsuranceStatus(String? status) {
    insuranceStatus.value = status;
  }

  String? normalizeInsuranceStatus(String? value) {
    if (value == null) return null;
    switch (value.toLowerCase()) {
      case "yes":
        return "Yes";
      case "no":
        return "No";
      default:
        return null;
    }
  }
  
  void clearFormData() {
    vehicleNameController.clear();
    registrationNumberController.clear();
    ownerNameController.clear();
    rcBookImage.value = null;
    vehicleImages.clear();
    vehicleImages.add(null);
    insuranceStatus.value = null;
  }

// value: dVehicleController.insuranceStatus.value != null? (dVehicleController.insuranceStatus.value!.toLowerCase() == "yes"? "Yes": "No"): null,

}
