// import 'package:ege_main_app/customer/controller/settings/settings_controller.dart';
// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
//
// class PinpointScreen extends StatefulWidget {
//   const PinpointScreen({super.key});
//
//   @override
//   State<PinpointScreen> createState() => _PinpointScreenState();
// }
//
// class _PinpointScreenState extends State<PinpointScreen> {
//   final SettingsController controller = Get.put(SettingsController());
//   RxDouble currentLatitude = 0.0.obs;
//   RxDouble currentLongitude = 0.0.obs;
//   RxBool isLoadingLocation = false.obs;
//   RxBool isInitialLoading = true.obs;
//   late GoogleMapController mapController;
//
//   // Search functionality
//   final TextEditingController searchController = TextEditingController();
//   final FocusNode searchFocusNode = FocusNode();
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _getCurrentLocation(isInitialCall: true);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           Obx(() {
//             double lat = currentLatitude.value == 0.0 ? 28.6139 : currentLatitude.value;
//             double lng = currentLongitude.value == 0.0 ? 77.2090 : currentLongitude.value;
//
//             return GoogleMap(
//               initialCameraPosition: CameraPosition(
//                 target: LatLng(lat, lng),
//                 zoom: 15.0,
//               ),
//               onMapCreated: (GoogleMapController controller) {
//                 mapController = controller;
//               },
//               onTap: (LatLng position) {
//                 currentLatitude.value = position.latitude;
//                 currentLongitude.value = position.longitude;
//               },
//               markers: {
//                 Marker(
//                   markerId: MarkerId('selected_location'),
//                   position: LatLng(lat, lng),
//                   icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
//                   infoWindow: InfoWindow(title: 'Selected Location'),
//                 ),
//               },
//               myLocationEnabled: true,
//               myLocationButtonEnabled: false,
//               zoomControlsEnabled: false,
//               mapToolbarEnabled: false,
//             );
//           }),
//           Positioned(
//             top: 50.h,
//             left: 0.w,
//             right: 0.w,
//             child: Container(
//               padding: AppDimensions.paddingHorizontalXMedium,
//               child: Row(
//                 children: [
//                   InkWell(
//                     onTap: () => Get.back(),
//                     child: Container(
//                       width: 48.w,
//                       height: 48.h,
//                       decoration: BoxDecoration(color: AppColors.backGroundColor, shape: BoxShape.circle, boxShadow: [
//                         BoxShadow(
//                           color: AppColors.blackColor.withOpacity(0.1),
//                           blurRadius: 8.r,
//                           offset: Offset(0, 2),
//                         ),
//                       ]),
//                       child: Icon(
//                         Icons.arrow_back,
//                         color: AppColors.buttonColor,
//                       ),
//                     ),
//                   ),
//                   // Spacer(),
//                   // Container(
//                   //   width: 48.w,
//                   //   height: 48.h,
//                   //   decoration: BoxDecoration(
//                   //     color: AppColors.backGroundColor,
//                   //     shape: BoxShape.circle,
//                   //     boxShadow: [
//                   //       BoxShadow(
//                   //         color: AppColors.blackColor.withOpacity(0.1),
//                   //         blurRadius: 8.r,
//                   //         offset: Offset(0, 2),
//                   //       )
//                   //     ],
//                   //   ),
//                   //   child: Icon(
//                   //     Icons.more_vert,
//                   //     color: AppColors.buttonColor,
//                   //   ),
//                   // )
//                 ],
//               ),
//             ),
//           ),
//           Positioned(
//             bottom: 0.h,
//             left: 0.w,
//             right: 0.w,
//             child: Container(
//               padding: AppDimensions.paddingAllXMedium,
//               decoration: BoxDecoration(
//                 color: AppColors.backGroundColor,
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(30.r),
//                   topRight: Radius.circular(30.r),
//                 ),
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Spacing.height(5),
//                   Center(
//                     child: Container(
//                       width: 40.w,
//                       height: 6.h,
//                       decoration: BoxDecoration(
//                         color: AppColors.lightXGray,
//                         borderRadius: BorderRadius.circular(8.r),
//                       ),
//                     ),
//                   ),
//                   Spacing.height(24),
//                   CommonText(
//                     text: "Set Pinpoint Location",
//                     color: AppColors.buttonColor,
//                     fontSize: AppDimensions.fontXMedium,
//                     fontWeight: FontWeight.w700,
//                   ),
//                   Spacing.height(18),
//                   Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(color: AppColors.lightGray),
//                       borderRadius: BorderRadius.circular(30.r),
//                     ),
//                     child: TextField(
//                       controller: searchController,
//                       focusNode: searchFocusNode,
//                       decoration: InputDecoration(
//                         hintText: 'Search location...',
//                         hintStyle: TextStyle(color: AppColors.blueLightGray, fontSize: AppDimensions.fontXMedium),
//                         prefixIcon: Icon(
//                           Icons.search,
//                           color: AppColors.buttonColor,
//                         ),
//                         border: InputBorder.none,
//                         contentPadding: EdgeInsets.symmetric(
//                           horizontal: AppDimensions.paddingMedium,
//                           vertical: AppDimensions.paddingMedium - 4,
//                         ),
//                       ),
//                       textInputAction: TextInputAction.search,
//                       onSubmitted: (value) {
//                         // For now, just show a message
//                         if (value.isNotEmpty) {
//                           Constant().showCommonSnackBar(
//                             message: 'Search feature coming soon for: $value',
//                             isError: false,
//                           );
//                         }
//                       },
//                     ),
//                   ),
//                   Spacing.height(16),
//                   Obx(() => InkWell(
//                     onTap: isLoadingLocation.value ? null : _getCurrentLocation,
//                     child: Container(
//                       padding: AppDimensions.paddingAllMedium,
//                       decoration: BoxDecoration(
//                         color: AppColors.backGroundColor,
//                         borderRadius: BorderRadius.circular(16.r),
//                         border: Border.all(color: AppColors.lightXGray, width: 1.5.w),
//                       ),
//                       child: Row(
//                         children: [
//                           Container(
//                             padding: AppDimensions.paddingAllMedium,
//                             decoration: BoxDecoration(
//                               color: AppColors.buttonColor,
//                               shape: BoxShape.circle,
//                             ),
//                             child: isLoadingLocation.value
//                                 ? SizedBox(
//                                     width: 20.h,
//                                     height: 20.w,
//                                     child: CircularProgressIndicator(
//                                       strokeWidth: 2,
//                                       valueColor: AlwaysStoppedAnimation<Color>(AppColors.backGroundColor),
//                                     ),
//                                   )
//                                 : getSvgImage("map-pin.svg", color: AppColors.backGroundColor, height: 20.h, width: 20.w)
//                           ),
//                           Spacing.width(12),
//                           CommonText(text: isLoadingLocation.value ? "Getting location..." : "Use my current location", color: AppColors.buttonColor, fontSize: AppDimensions.fontMedium, fontWeight: FontWeight.w700),
//                           Spacer(),
//                           Icon(
//                             Icons.arrow_forward_ios,
//                             size: 16.r,
//                             color: AppColors.blueLightGray,
//                           ),
//                         ],
//                       ),
//                     ),
//                   )),
//                   Spacing.height(16),
//                   CommonButton(
//                     width: double.infinity,
//                     text: 'Confirm Location',
//                     onPressed: () {
//                       controller.selectedLatitude.value = currentLatitude.value;
//                       controller.selectedLongitude.value = currentLongitude.value;
//                       Get.back();
//                       Constant().showCommonSnackBar(message: 'Location selected successfully', isError: false);
//                     },
//                   ),
//                   Spacing.height(30),
//                 ],
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   Future<void> _getCurrentLocation({bool isInitialCall = false}) async {
//     try {
//       if (isInitialCall) {
//         isInitialLoading.value = true;
//       } else {
//         isLoadingLocation.value = true;
//       }
//
//       LocationPermission permission = await Geolocator.checkPermission();
//       if (permission == LocationPermission.denied) {
//         permission = await Geolocator.requestPermission();
//         if (permission == LocationPermission.denied) {
//           Constant().showCommonSnackBar(
//             message: 'Location permissions are denied',
//             isError: true,
//           );
//           return;
//         }
//       }
//
//       if (permission == LocationPermission.deniedForever) {
//         Constant().showCommonSnackBar(message: 'Location permissions are permanently denied', isError: true);
//         return;
//       }
//
//       Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
//
//       currentLatitude.value = position.latitude;
//       currentLongitude.value = position.longitude;
//
//       mapController.animateCamera(
//         CameraUpdate.newCameraPosition(
//           CameraPosition(
//             target: LatLng(position.latitude, position.longitude),
//             zoom: 15.0,
//           ),
//         ),
//       );
//
//       if (!isInitialCall) {
//         Constant().showCommonSnackBar(message: 'Location updated successfully', isError: false);
//       }
//     } catch (e) {
//       if (!isInitialCall) {
//         Constant().showCommonSnackBar(message: 'Failed to get location: $e', isError: true);
//       }
//     } finally {
//       if (isInitialCall) {
//         isInitialLoading.value = false;
//       } else {
//         isLoadingLocation.value = false;
//       }
//     }
//   }
// }
