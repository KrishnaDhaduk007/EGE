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
import 'package:ege_main_app/apiservice/api_params.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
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
            print("Delivery Zone API Response: $response");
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
        fillColor: Colors.red.withOpacity(0.25),
      ),
    );
  }

  void setPolygonAroundMe(LatLng center) {
    double offset = 0.01;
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
        fillColor: Colors.red.withOpacity(0.25),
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
        fillColor: AppColors.greenColor.withOpacity(0.3),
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
      double offset = 0.01;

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
          fillColor: AppColors.greenColor.withOpacity(0.3),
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
    final numVal = int.tryParse(pinCode) ?? 0;

    double lat = 20 + (numVal % 1000) * 0.001;
    double lng = 70 + (numVal % 1000) * 0.001;

    return LatLng(lat, lng);
  }


}
