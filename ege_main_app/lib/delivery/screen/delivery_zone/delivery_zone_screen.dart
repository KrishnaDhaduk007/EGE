import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/controller/delivery_zone/delivery_zone_controller.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DeliveryZoneScreen extends StatelessWidget {
  DeliveryZoneScreen({super.key});

  final DeliveryZoneController deliveryZoneController = Get.put(DeliveryZoneController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray,
      appBar: CommonAppBar(
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: Get.back,
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        showGradient: true,
        title: AppTexts.deliveryZone,
        actions: [],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
        child: Column(
          children: [
            Spacing.height(25),
            Obx(
              () => CustomTextField(
                controller: deliveryZoneController.pinController.value,
                hintText: AppTexts.pincode,
                hintStyle: TextStyle(
                  color: AppColors.blueLightGray,
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: FontWeight.w500,
                ),
                focusedPrefixIconColor: AppColors.buttonColor,
                keyboardType: TextInputType.number,
                onChanged: (val) {
                  if (val.isEmpty || val.length == 6) {
                    deliveryZoneController.setPolygonByPinOrLocation();
                  }
                },
              ),
            ),
            Spacing.height(25),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Obx(
                    () => GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: deliveryZoneController.currentPosition.value ?? deliveryZoneController.defaultCenter,
                        zoom: 12,
                      ),

                      onMapCreated: deliveryZoneController.setMapController,
                      markers: deliveryZoneController.markers,

                      polygons: deliveryZoneController.polygons,

                      onTap: deliveryZoneController.onMapTapped,
                      zoomControlsEnabled: true,
                      myLocationButtonEnabled: true,

                      myLocationEnabled: true,
                      mapToolbarEnabled: true,
                      compassEnabled: true,


                    ),
                ),
              ),
            ),
            Spacing.height(40),
            Obx(() {
              return CommonButton(
                width: double.infinity,
                text: AppTexts.setDeliveryZone,
                backgroundColor: AppColors.pinkMagenta,
                isLoading: deliveryZoneController.isLoading.value,
                onPressed: () {
                  deliveryZoneController.postDeliveryZone();
                },
              );
            },),
            Spacing.height(25),
          ],
        ),
      ),
    );
  }
}
