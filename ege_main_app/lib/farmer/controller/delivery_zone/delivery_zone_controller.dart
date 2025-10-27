// import 'package:ege_main_app/apiservice/api_client.dart';
// import 'package:ege_main_app/apiservice/api_const.dart';
// import 'package:ege_main_app/apiservice/api_listener.dart';
// import 'package:ege_main_app/apiservice/api_params.dart';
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
import 'package:ege_main_app/apiservice/api_client.dart';
import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/apiservice/api_listener.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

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

  @override
  void onInit() {
    super.onInit();
    _setDefaultPolygon();
    getCurrentLocation();
  }

  void postDeliveryZone() async {
    if (pinController.value.text.isEmpty) {
      Constant().showCommonSnackBar(message: "Postal code is empty", isError: true);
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

  void setPolygonByPinOrLocation() {
    String pin = pinController.value.text;

    if (pin.isEmpty) {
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
      final center = _getCenterFromPin(pin);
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

      mapController?.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: center, zoom: 13),
        ),
      );
    }
  }

  LatLng _getCenterFromPin(String pinCode) {
    // Real Indian pincode to location mapping
    final Map<String, LatLng> pincodeMap = {
      // Delhi NCR
      '110001': LatLng(28.6448, 77.2167), // Delhi Central
      '110002': LatLng(28.6469, 77.2545), // Daryaganj
      '110003': LatLng(28.6692, 77.2299), // Civil Lines
      '110016': LatLng(28.5355, 77.2503), // South Delhi
      '110092': LatLng(28.5921, 77.0460), // Dwarka
      '201301': LatLng(28.5355, 77.3910), // Noida
      '122001': LatLng(28.4595, 77.0266), // Gurgaon
      
      // Mumbai
      '400001': LatLng(18.9388, 72.8354), // Mumbai Central
      '400051': LatLng(19.0596, 72.8295), // Bandra West
      '400070': LatLng(19.1136, 72.8697), // Andheri East
      '400101': LatLng(19.2183, 72.9781), // Borivali
      
      // Bangalore
      '560001': LatLng(12.9716, 77.5946), // Bangalore Central
      '560034': LatLng(12.9698, 77.7500), // Whitefield
      '560066': LatLng(13.0358, 77.5970), // Yelahanka
      '560103': LatLng(12.8406, 77.6595), // Electronic City
      
      // Hyderabad
      '500001': LatLng(17.3850, 78.4867), // Hyderabad Central
      '500081': LatLng(17.4400, 78.3489), // HITEC City
      '500032': LatLng(17.4239, 78.4738), // Secunderabad
      
      // Chennai
      '600001': LatLng(13.0827, 80.2707), // Chennai Central
      '600028': LatLng(13.0569, 80.2425), // T Nagar
      '600096': LatLng(12.9249, 80.1000), // Tambaram
      
      // Kolkata
      '700001': LatLng(22.5726, 88.3639), // Kolkata Central
      '700091': LatLng(22.4697, 88.3697), // Garia
      
      // Pune
      '411001': LatLng(18.5204, 73.8567), // Pune Central
      '411014': LatLng(18.5362, 73.8958), // Pune Camp
      '411045': LatLng(18.5089, 73.8055), // Kothrud
      
      // Ahmedabad
      '380001': LatLng(23.0225, 72.5714), // Ahmedabad Central
      '380015': LatLng(23.0300, 72.5800), // Navrangpura
      
      // Jaipur
      '302001': LatLng(26.9124, 75.7873), // Jaipur Central
      '302017': LatLng(26.8467, 75.8056), // Malviya Nagar
      
      // Lucknow
      '226001': LatLng(26.8467, 80.9462), // Lucknow Central
      
      // Chandigarh
      '160001': LatLng(30.7333, 76.7794), // Chandigarh
      
      // Indore
      '452001': LatLng(22.7196, 75.8577), // Indore Central
      
      // Bhopal
      '462001': LatLng(23.2599, 77.4126), // Bhopal Central
      
      // Surat
      '395001': LatLng(21.1702, 72.8311), // Surat Central
      '395002': LatLng(21.1959, 72.8302), // Athwa
      '395003': LatLng(21.1591, 72.7831), // Rander
      '395004': LatLng(21.2156, 72.8689), // Udhna
      '395005': LatLng(21.2290, 72.8397), // Parvat Patiya
      '395006': LatLng(21.1812, 72.8298), // Nanpura
      '395007': LatLng(21.1864, 72.8081), // Adajan
      '395008': LatLng(21.2051, 72.8397), // Vesu
      '395009': LatLng(21.2308, 72.8397), // Althan
      '395010': LatLng(21.1458, 72.7708), // Magdalla
      '395012': LatLng(21.2180, 72.8777), // Pal
      '395013': LatLng(21.2180, 72.8397), // Sarthana, Jakat Naka
      
      // Vadodara
      '390001': LatLng(22.3072, 73.1812), // Vadodara Central
    };

    // Check if pincode exists in map
    if (pincodeMap.containsKey(pinCode)) {
      return pincodeMap[pinCode]!;
    }

    // Fallback: Generate approximate location based on pincode pattern
    final numVal = int.tryParse(pinCode) ?? 0;
    
    // Indian pincode first digit indicates region
    int firstDigit = numVal ~/ 100000;
    
    // Approximate regional centers
    switch (firstDigit) {
      case 1: // Delhi, Punjab, Haryana
        return LatLng(28.7041 + (numVal % 1000) * 0.001, 77.1025 + (numVal % 1000) * 0.001);
      case 2: // Uttar Pradesh, Uttarakhand
        return LatLng(26.8467 + (numVal % 1000) * 0.001, 80.9462 + (numVal % 1000) * 0.001);
      case 3: // Rajasthan, Gujarat
        return LatLng(23.0225 + (numVal % 1000) * 0.001, 72.5714 + (numVal % 1000) * 0.001);
      case 4: // Maharashtra, Goa
        return LatLng(19.0760 + (numVal % 1000) * 0.001, 72.8777 + (numVal % 1000) * 0.001);
      case 5: // Karnataka, Andhra Pradesh, Telangana
        return LatLng(12.9716 + (numVal % 1000) * 0.001, 77.5946 + (numVal % 1000) * 0.001);
      case 6: // Tamil Nadu, Kerala, Puducherry
        return LatLng(13.0827 + (numVal % 1000) * 0.001, 80.2707 + (numVal % 1000) * 0.001);
      case 7: // West Bengal, Odisha
        return LatLng(22.5726 + (numVal % 1000) * 0.001, 88.3639 + (numVal % 1000) * 0.001);
      case 8: // Bihar, Jharkhand
        return LatLng(25.5941 + (numVal % 1000) * 0.001, 85.1376 + (numVal % 1000) * 0.001);
      default:
        return LatLng(20.5937 + (numVal % 1000) * 0.001, 78.9629 + (numVal % 1000) * 0.001);
    }
  }


}
