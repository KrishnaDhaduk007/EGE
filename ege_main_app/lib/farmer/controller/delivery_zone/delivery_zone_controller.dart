// import 'package:ege_main_app/api_service/api_client.dart';
// import 'package:ege_main_app/api_service/api_const.dart';
// import 'package:ege_main_app/api_service/api_listener.dart';
// import 'package:ege_main_app/api_service/api_params.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:geolocator/geolocator.dart';
//
// class DeliveryZoneController extends GetxController {
//   GoogleMapController? mapController;
//   var pinController = TextEditingController().obs;
//   final LatLng defaultCenter = const LatLng(37.7749, -122.4194);
//   var currentPosition = Rxn<LatLng>();
//   var rectanglePoints = <LatLng>[];
//   var polygons = <Polygon>{}.obs;
//   var markers = <Marker>{}.obs;
//   var isLoading = false.obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     _setDefaultPolygon();
//     getCurrentLocation();
//   }
//
//   void postDeliveryZone() async {
//     if (pinController.value.text.isEmpty) {
//       Constant().showCommonSnackBar(message: "Postal code is empty", isError: true);
//       return;
//     }
//
//     if (polygons.isEmpty) {
//       Constant().showCommonSnackBar(message: "No delivery zone selected", isError: true);
//       return;
//     }
//
//     final polygonPoints = polygons.first.points.map((p) {
//       return {"lat": p.latitude, "lng": p.longitude};
//     }).toList();
//
//     final body = {
//       "postalCode": pinController.value.text,
//       "polygon": polygonPoints,
//     };
//
//     try {
//       isLoading.value = true;
//
//       await ApiClient().postRequest(
//         url: ApiConstant.deliveryZoneUrl,
//         body: body,
//         listener: CommonApiResponseListener(
//           successMessage: "Delivery zone set successfully",
//           onSuccessCallback: (data) {
//             final response = data as Map<String, dynamic>;
//             Constant().showCommonSnackBar(message: response['message'] ?? "Success");
//             print("Delivery Zone API Response: $response");
//           },
//           onErrorCallback: (error, statusCode) {
//             Constant().showCommonSnackBar(message: "Error: $error", isError: true,
//             );
//           },
//         ),
//       );
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   void setMapController(GoogleMapController controller) {
//     mapController = controller;
//     moveToCurrentLocation();
//   }
//
//   void _setDefaultPolygon() {
//     polygons.add(
//       Polygon(
//         polygonId: const PolygonId("deliveryZone"),
//         points: [
//           const LatLng(37.7893, -122.4269),
//           const LatLng(37.7893, -122.4050),
//           const LatLng(37.7650, -122.4050),
//           const LatLng(37.7650, -122.4269),
//         ],
//         strokeColor: Colors.red,
//         strokeWidth: 2,
//         fillColor: Colors.red.withOpacity(0.25),
//       ),
//     );
//   }
//
//   void setPolygonAroundMe(LatLng center) {
//     double offset = 0.01;
//     polygons.clear();
//     polygons.add(
//       Polygon(
//         polygonId: const PolygonId("deliveryZone"),
//         points: [
//           LatLng(center.latitude + offset, center.longitude - offset),
//           LatLng(center.latitude + offset, center.longitude + offset),
//           LatLng(center.latitude - offset, center.longitude + offset),
//           LatLng(center.latitude - offset, center.longitude - offset),
//         ],
//         strokeColor: Colors.red,
//         strokeWidth: 2,
//         fillColor: Colors.red.withOpacity(0.25),
//       ),
//     );
//   }
//
//   Future<void> getCurrentLocation() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) return;
//
//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) return;
//     }
//     if (permission == LocationPermission.deniedForever) return;
//
//     Position position = await Geolocator.getCurrentPosition(
//       desiredAccuracy: LocationAccuracy.high,
//     );
//
//     currentPosition.value = LatLng(position.latitude, position.longitude);
//     setPolygonAroundMe(currentPosition.value!);
//
//     markers.add(
//       Marker(
//         markerId: const MarkerId("currentLocation"),
//         position: currentPosition.value!,
//         infoWindow: const InfoWindow(title: "You are here"),
//         icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
//       ),
//     );
//
//     moveToCurrentLocation();
//   }
//
//   void moveToCurrentLocation() {
//     if (currentPosition.value != null && mapController != null) {
//       mapController!.animateCamera(
//         CameraUpdate.newCameraPosition(
//           CameraPosition(target: currentPosition.value!, zoom: 8),
//           // CameraPosition(target: currentPosition.value!, zoom: 10),
//         ),
//       );
//     }
//   }
//
//   void onMapTapped(LatLng pos) {
//     rectanglePoints.add(pos);
//
//     markers.add(
//       Marker(
//         markerId: MarkerId(pos.toString()),
//         position: pos,
//         icon: BitmapDescriptor.defaultMarkerWithHue(
//           rectanglePoints.length == 2
//               ? BitmapDescriptor.hueBlue
//               : BitmapDescriptor.hueAzure,
//         ),
//       ),
//     );
//
//     if (rectanglePoints.length == 2) {
//       setRectangle(rectanglePoints[0], rectanglePoints[1]);
//       rectanglePoints.clear();
//     }
//   }
//
//   void setRectangle(LatLng p1, LatLng p2) {
//     polygons.add(
//       Polygon(
//         polygonId: const PolygonId("selectedZone"),
//         points: [
//           LatLng(p1.latitude, p1.longitude),
//           LatLng(p1.latitude, p2.longitude),
//           LatLng(p2.latitude, p2.longitude),
//           LatLng(p2.latitude, p1.longitude),
//         ],
//         strokeColor: AppColors.greenColor,
//         strokeWidth: 2,
//         fillColor: AppColors.greenColor.withOpacity(0.3),
//       ),
//     );
//   }
//
//   void clearSelectedArea() {
//     polygons.removeWhere((p) => p.polygonId.value == "selectedZone");
//     markers.removeWhere((m) => m.markerId.value != "currentLocation");
//     rectanglePoints.clear();
//   }
// }
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class DeliveryZoneController extends GetxController {
  GoogleMapController? mapController;
  var pinController = TextEditingController().obs;
  final LatLng defaultCenter = const LatLng(37.7749, -122.4194);
  var currentPosition = Rxn<LatLng>();
  var rectanglePoints = <LatLng>[];
  var polygons = <Polygon>{}.obs;
  var markers = <Marker>{}.obs;
  var isLoading = false.obs;
  var nearbyPincodes = <String>[].obs;
  var pincodeError = Rxn<String>();
  var selectedPincode = Rxn<String>();
  var nearbyPolygons = <Polygon>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _setDefaultPolygon();
    getCurrentLocation();
  }

  bool validatePincode() {
    String pin = pinController.value.text.trim();

    if (pin.isEmpty) {
      pincodeError.value = "Pincode is required";
      return false;
    }

    if (pin.length != 6) {
      pincodeError.value = "Pincode must be 6 digits";
      return false;
    }

    if (!RegExp(r'^[0-9]+$').hasMatch(pin)) {
      pincodeError.value = "Pincode must contain only numbers";
      return false;
    }

    pincodeError.value = null;
    return true;
  }

  void postDeliveryZone() async {
    if (!validatePincode()) {
      Constant().showCommonSnackBar(message: pincodeError.value ?? "Invalid pincode", isError: true);
      return;
    }

    if (polygons.isEmpty) {
      Constant().showCommonSnackBar(message: "No delivery zone selected", isError: true);
      return;
    }

    final polygonPoints = polygons.first.points.map((p) {
      return {"lat": p.latitude, "lng": p.longitude};
    }).toList();

    final body = {
      "postalCode": pinController.value.text,
      "polygon": polygonPoints,
    };

    try {
      isLoading.value = true;

      await ApiClient().postRequest(
        url: ApiConstant.deliveryZoneUrl,
        body: body,
        listener: CommonApiResponseListener(
          successMessage: "Delivery zone set successfully",
          onSuccessCallback: (data) {
            final response = data as Map<String, dynamic>;
            Constant().showCommonSnackBar(message: response['message'] ?? "Success");
            if (kDebugMode) {
              print("Delivery Zone API Response: $response");
            }
          },
          onErrorCallback: (error, statusCode) {
            Constant().showCommonSnackBar(message: "Error: $error", isError: true,
            );
          },
        ),
      );
    } finally {
      isLoading.value = false;
    }
  }

  void setMapController(GoogleMapController controller) {
    mapController = controller;
    moveToCurrentLocation();
  }

  void _setDefaultPolygon() {
    polygons.add(
      Polygon(
        polygonId: const PolygonId("deliveryZone"),
        points: [
          const LatLng(37.7893, -122.4269),
          const LatLng(37.7893, -122.4050),
          const LatLng(37.7650, -122.4050),
          const LatLng(37.7650, -122.4269),
        ],
        strokeColor: Colors.red,
        strokeWidth: 2,
        fillColor: Colors.red.withValues(alpha: 0.25),
        // fillColor: Colors.red.withOpacity(0.25),
      ),
    );
  }

  void setPolygonAroundMe(LatLng center) {
    double offset = 0.002;
    polygons.clear();
    polygons.add(
      Polygon(
        polygonId: const PolygonId("deliveryZone"),
        points: [
          LatLng(center.latitude + offset, center.longitude - offset),
          LatLng(center.latitude + offset, center.longitude + offset),
          LatLng(center.latitude - offset, center.longitude + offset),
          LatLng(center.latitude - offset, center.longitude - offset),
        ],
        strokeColor: Colors.red,
        strokeWidth: 2,
        fillColor: Colors.red.withValues(alpha: 0.25),
      ),
    );
  }

  Future<void> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }
    if (permission == LocationPermission.deniedForever) return;

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    currentPosition.value = LatLng(position.latitude, position.longitude);
    setPolygonAroundMe(currentPosition.value!);

    markers.add(
      Marker(
        markerId: const MarkerId("currentLocation"),
        position: currentPosition.value!,
        infoWindow: const InfoWindow(title: "You are here"),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
      ),
    );

    moveToCurrentLocation();
  }

  void moveToCurrentLocation() {
    if (currentPosition.value != null && mapController != null) {
      mapController!.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: currentPosition.value!, zoom: 8),
          // CameraPosition(target: currentPosition.value!, zoom: 10),
        ),
      );
    }
  }

  void onMapTapped(LatLng pos) {
    rectanglePoints.add(pos);

    markers.add(
      Marker(
        markerId: MarkerId(pos.toString()),
        position: pos,
        icon: BitmapDescriptor.defaultMarkerWithHue(
          rectanglePoints.length == 2
              ? BitmapDescriptor.hueBlue
              : BitmapDescriptor.hueAzure,
        ),
      ),
    );

    if (rectanglePoints.length == 2) {
      setRectangle(rectanglePoints[0], rectanglePoints[1]);
      rectanglePoints.clear();
    }
  }

  void setRectangle(LatLng p1, LatLng p2) {
    polygons.add(
      Polygon(
        polygonId: const PolygonId("selectedZone"),
        points: [
          LatLng(p1.latitude, p1.longitude),
          LatLng(p1.latitude, p2.longitude),
          LatLng(p2.latitude, p2.longitude),
          LatLng(p2.latitude, p1.longitude),
        ],
        strokeColor: AppColors.greenColor,
        strokeWidth: 2,
        fillColor: AppColors.greenColor.withValues(alpha: 0.3),
      ),
    );
  }

  void clearSelectedArea() {
    polygons.removeWhere((p) => p.polygonId.value == "selectedZone");
    markers.removeWhere((m) => m.markerId.value != "currentLocation");
    rectanglePoints.clear();
  }

  void setPolygonByPinOrLocation() async {
    String pin = pinController.value.text.trim();

    if (pin.isEmpty) {
      pincodeError.value = null;
      selectedPincode.value = null;
      clearNearbyZones();
      if (currentPosition.value != null) {
        setPolygonAroundMe(currentPosition.value!);
        mapController?.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(target: currentPosition.value!, zoom: 13),
          ),
        );
      } else {
        Constant().showCommonSnackBar(message: "Current location not available", isError: true);
      }
    } else {
      // Validate pincode when user enters it
      if (pin.length == 6) {
        if (!validatePincode()) {
          return;
        }
      } else {
        pincodeError.value = "Pincode must be 6 digits";
        return;
      }

      // Try to get location from geocoding API
      final center = await _getLocationFromPincode(pin);
      if (center == null) {
        Constant().showCommonSnackBar(
          message: "Unable to find location for pincode $pin",
          isError: true,
        );
        return;
      }
      double offset = 0.002;

      polygons.clear();
      polygons.add(
        Polygon(
          polygonId: PolygonId("zone_$pin"),
          points: [
            LatLng(center.latitude + offset, center.longitude - offset),
            LatLng(center.latitude + offset, center.longitude + offset),
            LatLng(center.latitude - offset, center.longitude + offset),
            LatLng(center.latitude - offset, center.longitude - offset),
          ],
          strokeColor: AppColors.greenColor,
          strokeWidth: 2,
          fillColor: AppColors.greenColor.withValues(alpha: 0.3),
        ),
      );

      // Store selected pincode
      selectedPincode.value = pin;
      
      // Clear any nearby zones
      clearNearbyZones();
      
      // Add marker for pincode location with larger text
      markers.removeWhere((m) => m.markerId.value == "pincodeLocation");
      markers.add(
        Marker(
          markerId: const MarkerId("pincodeLocation"),
          position: center,
          infoWindow: InfoWindow(
            title: "📍 $pin",
            snippet: "Main Delivery Zone",
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
        ),
      );

      mapController?.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: center, zoom: 13),
        ),
      );
    }
  }

  Future<LatLng?> _getLocationFromPincode(String pinCode) async {
    try {
      List<Location> locations = await locationFromAddress("$pinCode, India");
      
      if (locations.isNotEmpty) {
        return LatLng(locations.first.latitude, locations.first.longitude);
      }
    } catch (e) {
      if (kDebugMode) {
        print("Geocoding error: $e");
      }
    }
    
    return _getFallbackLocation(pinCode);
  }

  LatLng? _getFallbackLocation(String pinCode) {
    // Fallback: Use regional approximation based on pincode first digit
    final numVal = int.tryParse(pinCode) ?? 0;
    
    // Indian pincode first digit indicates region
    int firstDigit = numVal ~/ 100000;
    
    // Return approximate regional centers
    switch (firstDigit) {
      case 1: // Delhi, Punjab, Haryana
        return LatLng(28.7041, 77.1025);
      case 2: // Uttar Pradesh, Uttarakhand
        return LatLng(26.8467, 80.9462);
      case 3: // Rajasthan, Gujarat (390xxx = Vadodara, 380xxx = Ahmedabad, 395xxx = Surat)
        if (pinCode.startsWith('390')) {
          return LatLng(22.3072, 73.1812); // Vadodara
        } else if (pinCode.startsWith('395')) {
          return LatLng(21.1702, 72.8311); // Surat
        } else if (pinCode.startsWith('380')) {
          return LatLng(23.0225, 72.5714); // Ahmedabad
        }
        return LatLng(23.0225, 72.5714); // Default Gujarat
      case 4: // Maharashtra, Goa
        return LatLng(19.0760, 72.8777); // Mumbai
      case 5: // Karnataka, Andhra Pradesh, Telangana
        return LatLng(12.9716, 77.5946); // Bangalore
      case 6: // Tamil Nadu, Kerala, Puducherry
        return LatLng(13.0827, 80.2707); // Chennai
      case 7: // West Bengal, Odisha
        return LatLng(22.5726, 88.3639); // Kolkata
      case 8: // Bihar, Jharkhand
        return LatLng(25.5941, 85.1376); // Patna
      default:
        return null; // Unable to determine location
    }
  }
  
  void _showNearbyPincodes(String mainPin, LatLng center) {
    // Clear previous nearby zones first
    clearNearbyZones();
    
    // Generate nearby pincodes (approximate)
    int mainPinNum = int.tryParse(mainPin) ?? 0;
    
    // Generate 4 nearby pincodes (±1, ±2)
    List<int> offsets = [-2, -1, 1, 2];
    
    for (int offset in offsets) {
      int nearbyPinNum = mainPinNum + offset;
      if (nearbyPinNum > 100000 && nearbyPinNum < 999999) {
        String nearbyPin = nearbyPinNum.toString().padLeft(6, '0');
        nearbyPincodes.add(nearbyPin);
        
        // Create polygon for nearby pincode
        double latOffset = (offset > 0 ? 0.015 : -0.015) * offset.abs();
        double lngOffset = (offset % 2 == 0 ? 0.015 : -0.015) * offset.abs();
        
        LatLng nearbyCenter = LatLng(
          center.latitude + latOffset,
          center.longitude + lngOffset,
        );
        
        double polyOffset = 0.008;
        
        polygons.add(
          Polygon(
            polygonId: PolygonId("nearby_$nearbyPin"),
            points: [
              LatLng(nearbyCenter.latitude + polyOffset, nearbyCenter.longitude - polyOffset),
              LatLng(nearbyCenter.latitude + polyOffset, nearbyCenter.longitude + polyOffset),
              LatLng(nearbyCenter.latitude - polyOffset, nearbyCenter.longitude + polyOffset),
              LatLng(nearbyCenter.latitude - polyOffset, nearbyCenter.longitude - polyOffset),
            ],
            strokeColor: AppColors.blueLightGray,
            strokeWidth: 2,
            fillColor: AppColors.blueLightGray.withValues(alpha: 0.15),
          ),
        );
        
        // Add marker for nearby pincode
        markers.add(
          Marker(
            markerId: MarkerId("nearby_$nearbyPin"),
            position: nearbyCenter,
            infoWindow: InfoWindow(
              title: nearbyPin,
              snippet: "Nearby Zone",
            ),
            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          ),
        );
      }
    }
  }
  
  void clearNearbyZones() {
    // Clear nearby polygons and markers
    polygons.removeWhere((p) => p.polygonId.value.startsWith("nearby_"));
    markers.removeWhere((m) => m.markerId.value.startsWith("nearby_"));
    nearbyPincodes.clear();
  }
}
