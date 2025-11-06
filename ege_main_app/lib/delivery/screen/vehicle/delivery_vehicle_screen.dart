import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/delivery/controller/vehicle/delivery_vehicle_controller.dart';
import 'package:ege_main_app/delivery/screen/vehicle/delivery_vehicle_registration.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
/// Added 01/09
class DeliveryVehicleScreen extends StatefulWidget {
   const DeliveryVehicleScreen({super.key});

  @override
  State<DeliveryVehicleScreen> createState() => _DeliveryVehicleScreenState();
}

class _DeliveryVehicleScreenState extends State<DeliveryVehicleScreen> {
  final DVehicleController dVehicleController = Get.put(DVehicleController());

  @override
  void initState() {
    dVehicleController.getAllVehicles();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: Get.back,
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        showGradient: true,
        title: "Vehicle",
        actions: [],
      ),
      body: Padding(
        padding: AppDimensions.paddingAllMedium,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _registerVehicleButton(context),
            Spacing.height(40),
            Expanded(
              child: Obx(() {

                if (dVehicleController.isVehiclesLoading.value) {
                  return CommonLoader();
                }
                if (dVehicleController.getAllVehiclesData.isEmpty) {
                  return NoDataFound(message:"No vehicles found");
                }

                return ListView.separated(
                  itemCount: dVehicleController.getAllVehiclesData.length,
                  separatorBuilder: (_, __) => SizedBox(height: 16.h),
                  itemBuilder: (_, index) {
                    final vehicle = dVehicleController.getAllVehiclesData[index];

                    return _vehicleItemListView(
                      name: vehicle.vehicleName,
                      number: vehicle.registrationNumber,
                      status: vehicle.status,
                      vehicleType: vehicle.vehicleType,
                      statusColor: vehicle.status == "Registered" ? AppColors.primaryGreen : AppColors.pinkMagenta,
                      viewDetailsOnTap: () {
                        Get.to(() => VehicleRegistrationScreen(vehicleType: vehicle.vehicleType,isViewOnly: true,vehicleId: vehicle.id));
                      },
                    );
                  },
                );
              },),
            ),
          ],
        ),
      ),
    );
  }

  Widget _registerVehicleButton(BuildContext context) {
    return InkWell(
      onTap: () => _showSelectVehicleType(context),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: AppColors.backGroundColor,
          border: Border.all(color: AppColors.lightXGray),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          children: [
            _iconCircle("truck-delivery.svg"),
            Spacing.width(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: "Register Your Vehicle",
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.buttonColor,
                  ),
                  Spacing.height(4),
                  CommonText(
                    text:
                    "For registration need to upload Bike or Heavy Duty vehicle photo and RC book.",
                    fontSize: AppDimensions.fontSmall - 2,
                    fontWeight: AppFontWeights.medium,
                    color: AppColors.blueLightGray,
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16.sp, color: AppColors.buttonColor),
          ],
        ),
      ),
    );
  }

  Widget _vehicleItemListView({
    required String name,
    required String number,
    required String status,
    required String vehicleType,
    required Color statusColor,
    required void Function()? viewDetailsOnTap,
  }) {
    return Row(
      children: [
        _iconCircle(vehicleType == "Bike or Moped" ? "bike.svg" : "truck-delivery.svg"),
        Spacing.width(16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText(
                text: name,
                fontSize: AppDimensions.fontMedium,
                fontWeight: AppFontWeights.bold,
                color: AppColors.buttonColor,
              ),
              Spacing.height(4),
              CommonText(
                text: number,
                fontSize: AppDimensions.fontSmall,
                fontWeight: AppFontWeights.semiBold,
                color: AppColors.buttonColor,
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            GestureDetector(
              onTap: viewDetailsOnTap,
              child: CommonText(
                text: "View Details",
                fontSize: AppDimensions.fontMedium,
                fontWeight: AppFontWeights.bold,
                color: AppColors.buttonColor,
                decoration: TextDecoration.underline,
              ),
            ),
            Spacing.height(8),
            CommonText(
              text: status,
              fontSize: AppDimensions.fontSmall,
              fontWeight: AppFontWeights.medium,
              color: statusColor,
            ),
          ],
        ),
      ],
    );
  }

  Widget _iconCircle(String svgName) {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: AppColors.lightXXGray,
        shape: BoxShape.circle,
      ),
      child: getSvgImage(svgName, color: AppColors.buttonColor),
    );
  }

  void _showSelectVehicleType(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          backgroundColor: AppColors.backGroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 15.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(
                  text: "Select Vehicle Type",
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.bold,
                  color: AppColors.buttonColor,
                ),
                Spacing.height(18),
                _vehicleTypeItemCard(
                  icon: "bike.svg",
                  title: "Bike or Moped",
                  onTap: () {
                    Get.back();
                    Get.to(() => VehicleRegistrationScreen(vehicleType: "Bike or Moped"));
                    },
                ),
                Spacing.height(14),
                _vehicleTypeItemCard(
                  icon: "truck-delivery.svg",
                  title: "Heavy Duty",
                  onTap: () {
                    Get.back();
                    Get.to(() => VehicleRegistrationScreen(vehicleType: "Heavy Duty"));
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _vehicleTypeItemCard({
    required String icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.lightGray),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            _iconCircle(icon),
            Spacing.width(12),
            Expanded(
              child: CommonText(
                text: title,
                fontSize: AppDimensions.fontMedium,
                fontWeight: AppFontWeights.semiBold,
                color: AppColors.buttonColor,
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16.sp),
          ],
        ),
      ),
    );
  }
}
