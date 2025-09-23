import 'package:dotted_border/dotted_border.dart';
import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/delivery/controller/vehicle/d_vehicle_controller.dart';
import 'package:ege_main_app/delivery/screen/delivery/d_delivery_history_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class VehicleRegistrationScreen extends StatefulWidget {
  final String vehicleType;
  final bool isViewOnly;
  final String? vehicleId;
  const VehicleRegistrationScreen({super.key,required this.vehicleType,this.vehicleId,this.isViewOnly = false});

  @override
  State<VehicleRegistrationScreen> createState() => _VehicleRegistrationScreenState();
}

class _VehicleRegistrationScreenState extends State<VehicleRegistrationScreen> {
  final DVehicleController dVehicleController = Get.put(DVehicleController());

  @override
  void initState() {
   if(widget.isViewOnly){
     dVehicleController.getVehicleDetail("${widget.vehicleId}");

   }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // print("${ApiConstant.imageUrlPath}${dVehicleController.vehicleDetail.value?.rcBook}");

    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: Get.back,
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        showGradient: true,
        title: "Vehicle Registration",
        actions: [],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _customTextField(hintText: 'Search vehicle by name', prefixIconPath: "bike_grey.svg",controller: dVehicleController.vehicleNameController,readOnly: widget.isViewOnly),
              Spacing.height(16),
              _customTextField(hintText: 'Vehicle registration number', prefixIconPath: "registration.svg",controller: dVehicleController.registrationNumberController,readOnly: widget.isViewOnly),
              Spacing.height(16),
              _customTextField(hintText: 'In whose name is the vehicle registered?',controller: dVehicleController.ownerNameController,readOnly: widget.isViewOnly),
              Spacing.height(16),
              _buildDropdown(),
              Spacing.height(16),
              Obx(() => Container(
                height: 60.h,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                decoration: BoxDecoration(
                  color: AppColors.backGroundColor,
                    borderRadius: BorderRadius.circular(30.r),
                    border: Border.all(color: AppColors.lightGray, width: 1.5.w)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _rcBookWidget(),
                    InkWell(
                        onTap: () {
                          if (!widget.isViewOnly){
                            dVehicleController.pickRCBookImage(pickImageFromGallery);
                          }
                        },
                        child: getSvgImage("camera.svg")),
                  ],
                ),
              )),
              Spacing.height(20),
              CommonText(
                text: "Vehicle Photos",
                color: AppColors.buttonColor,
                fontSize: AppDimensions.fontXMedium,
                fontWeight: AppFontWeights.bold,
              ),
              Spacing.height(22),
              _buildVehiclePhotos(),
              Spacing.height(30),
              !widget.isViewOnly ? _submitForApprovalButton() : _deleteVehicleButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _submitForApprovalButton() {
    return Obx(() {
      return CommonButton(
        width: double.infinity,
        text: 'Submit for Approval',
        isLoading: dVehicleController.isRegisterLoading.value,
        backgroundColor: AppColors.pinkMagenta,
        textColor: AppColors.backGroundColor,
        onPressed: () {
          dVehicleController.registerVehicle(
            vehicleType: widget.vehicleType,
            vehicleName: dVehicleController.vehicleNameController.text.trim(),
            registrationNumber: dVehicleController.registrationNumberController.text.trim(),
            ownerName: dVehicleController.ownerNameController.text.trim(),
          );
        },
      );
    },);
  }

  Widget _deleteVehicleButton() {
      return Column(
        children: [
          CommonButton(
            width: double.infinity,
            text: 'Delivery History',
            backgroundColor: AppColors.pinkMagenta,
            textColor: AppColors.backGroundColor,
            onPressed: () {
              Get.to(() => DeliveryHistoryScreen());
            },
          ),
          Spacing.height(20),
          CommonButton(
            width: double.infinity,
            text: 'Delete Vehicle',
            backgroundColor: AppColors.errorOrangeRed,
            textColor: AppColors.backGroundColor,
            onPressed: () {
              Get.back();
              dVehicleController.deleteVehicle("${widget.vehicleId}");
            },
          ),
        ],
      );
  }

  Widget _buildDropdown() {
    return Obx(() => IgnorePointer(
      ignoring: widget.isViewOnly,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
        decoration: BoxDecoration(
            color: AppColors.backGroundColor,
            borderRadius: BorderRadius.circular(30.r),
            border: Border.all(color: AppColors.lightGray, width: 1.5.w)),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            hint:CommonText(
              text: "Do you have Insurance & PUC?",
              fontSize: AppDimensions.fontMedium,
              fontWeight: AppFontWeights.medium,
              color: AppColors.buttonColor,
            ),
            value: dVehicleController.insuranceStatus.value,
            items: ["Yes", "No"].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: dVehicleController.updateInsuranceStatus,
            isExpanded: true,
            icon: Icon(Icons.keyboard_arrow_down, color: AppColors.slateGrayDark),
          ),
        ),
      ),
    ));
  }

  Widget _rcBookWidget() {
    return Row(
      children: [
        if (dVehicleController.rcBookImage.value != null)
          Image.file(dVehicleController.rcBookImage.value!, width: 50.w, height: 35.h, fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return commonErrorIcon();
            },
          )
        else if ((dVehicleController.vehicleByIdDetails.value?.rcBook ?? "").isNotEmpty)
          Image.network("${ApiConstant.imageUrlPath}${dVehicleController.vehicleByIdDetails.value!.rcBook}", width: 50.w, height: 35.h, fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return commonErrorIcon();
            },
          )
        else SizedBox.shrink(),
        Spacing.width(8),
        CommonText(text: !widget.isViewOnly ? "Upload RC Book" : "RC Book Verified", color: AppColors.buttonColor, fontSize: AppDimensions.fontMedium, fontWeight: AppFontWeights.medium,
        ),
      ],
    );
  }

  Widget _buildVehiclePhotos() {
    return Obx(() => GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.w,
        childAspectRatio: 1,
      ),
      itemCount: dVehicleController.vehicleImages.length,
      itemBuilder: (context, index) {
        if (index == 0) {
          return GestureDetector(
            onTap: () {
              if (!widget.isViewOnly) {
                dVehicleController.pickVehicleImage(pickImageFromGallery);
              }
            },
            child: DottedBorder(
              // options: RoundedRectDottedBorderOptions(
              //   radius: Radius.circular(12.r),
              //   strokeWidth: 1.5.w,
              //   dashPattern: const [6, 3],
              //   color: Colors.grey.shade400,
              // ),
              color: AppColors.lightGray,
              strokeWidth: 1.5.w,
              borderType: BorderType.RRect,
              radius: Radius.circular(12.r),
              dashPattern: const [6, 3],
              child: Center(
                child: Icon(
                  Icons.camera_alt,
                  color: AppColors.blueLightGray,
                  size: 32.sp,
                ),
              ),
            ),
          );
        } else {

          var file = dVehicleController.vehicleImages[index];
          bool isNetwork = file != null && !file.existsSync();
          return Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: isNetwork
                    ? Image.network(
                  file.path,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ) : Image.file(
                  dVehicleController.vehicleImages[index]!,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
              if (!widget.isViewOnly)
                Positioned(
                  top: 4,
                  right: 4,
                  child: GestureDetector(
                    onTap: () {
                      dVehicleController.vehicleImages.removeAt(index);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.buttonColor,
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(4.w),
                      child: Icon(
                        Icons.close,
                        color: AppColors.backGroundColor,
                        size: 18.sp,
                      ),
                    ),
                  ),
                ),
            ],
          );
        }
      },
    ));
  }

  Widget commonErrorIcon({double? size, Color? color}) {
    return Icon(Icons.error, color: color ?? AppColors.alertRed, size: size ?? 30.sp,
    );
  }

  Widget _customTextField({
    required String hintText,
    String? prefixIconPath,
    String? suffixIconPath,
    Color? hintColor,
    TextEditingController? controller,
    bool readOnly = false,
  }) {
    return CustomTextField(
      controller: controller,
      hintText: hintText,
      readOnly: readOnly,
      hintStyle: TextStyle(
        fontSize: AppDimensions.fontMedium,
        fontWeight: AppFontWeights.medium,
        color: hintColor ?? AppColors.slateGrayDark,
      ),
      prefixIconWidget: prefixIconPath != null ? Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: getSvgImage(prefixIconPath),
      ) : null,
      suffixIconWidget: suffixIconPath != null ? Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: getSvgImage(suffixIconPath),
      ) : null,
      focusedPrefixIconColor: AppColors.buttonColor,
      keyboardType: TextInputType.emailAddress,
    );
  }
}
