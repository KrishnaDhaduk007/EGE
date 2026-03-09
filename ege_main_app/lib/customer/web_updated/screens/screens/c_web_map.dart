import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import '../../../../delivery/controller/delivery/delivery_controller.dart';
import '../../../../delivery/controller/home/delivery_home_controller.dart';
import '../../../../utils/app_texts.dart';
import '../../../../utils/colors.dart';
import '../../../../utils/constant.dart';
import '../../../../widgets/common_loader/common_loader.dart';
import '../../../widgets/common_button_widget.dart';
import '../../../widgets/common_text.dart';
import '../../../widgets/common_web_footer.dart';
import '../../../widgets/constant_widget.dart';
import '../../../widgets/spacing_widget.dart';


class CWebMap extends StatefulWidget {
  const CWebMap({super.key,required this.orderId});
  final String orderId;

  @override
  State<CWebMap> createState() => _CWebMapState();
}

class _CWebMapState extends State<CWebMap> with TickerProviderStateMixin {
  final DeliveryController deliveryController = Get.put(DeliveryController());
  final pickup = LatLng(48.8584, 2.2945);

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeLocationTracking();
      deliveryController.getLiveTrackingDelivery(widget.orderId);
    });


    _animationController = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _animationController.repeat(reverse: true);
        Timer(Duration(seconds: 2), () {
          if (userLocation != null) {
            calculateEstimatedTime();
          }
        });
        Timer.periodic(Duration(seconds: 30), (timer) {
          if (userLocation != null && mounted) {
            calculateEstimatedTime();
          }
        });
      }
    });
    super.initState();
  }

  LatLng? currentTruckLocation;
  LatLng? previousTruckLocation;
  Timer? locationUpdateTimer;
  Position? currentPosition;
  double currentBearing = 0.0;
  bool isTracking = false;
  late AnimationController _animationController;
  var showSwipeButton = true.obs;
  var estimatedMinutes = 0.obs;

  final LatLng defaultDeliveryLocation = const LatLng(21.229640, 72.8904008);

  LatLng get deliveryLocation {
    final liveData = deliveryController.liveTrackingDelivery.value;
    if (liveData?.deliveryPartnerLocation != null) {
      final location = liveData!.deliveryPartnerLocation!;
      if (location.latitude != null && location.longitude != null) {
        return LatLng(
          double.tryParse(location.latitude.toString()) ?? defaultDeliveryLocation.latitude,
          double.tryParse(location.longitude.toString()) ?? defaultDeliveryLocation.longitude,
        );
      }
    }
    return defaultDeliveryLocation;
  }

  double calculateDistance(LatLng point1, LatLng point2) {
    return Geolocator.distanceBetween(
      point1.latitude,
      point1.longitude,
      point2.latitude,
      point2.longitude,
    );
  }

  void calculateEstimatedTime() {
    try {
      double distanceInMeters = calculateDistance(deliveryLocation, userLocation!);
      double distanceInKm = distanceInMeters / 1000;
      double avgSpeed = 28.0; // km/h
      double baseTimeInMinutes = (distanceInKm / avgSpeed) * 60;

      DateTime now = DateTime.now();
      int hour = now.hour;
      double trafficFactor = 1.0;

      if ((hour >= 8 && hour <= 10) || (hour >= 17 && hour <= 19)) {
        trafficFactor = 1.5;
      } else if (hour >= 11 && hour <= 16) {
        trafficFactor = 1.2;
      }
      double preparationTime = 8.0;
      double totalTime = (baseTimeInMinutes * trafficFactor) + preparationTime;
      int finalMinutes = totalTime.round();
      estimatedMinutes.value = finalMinutes.clamp(5, 60);
    } catch (e) {
      estimatedMinutes.value = 10;
    }
  }

  late final DeliveryHomeController dHomeController;


  @override
  void dispose() {
    _animationController.dispose();
    _stopLocationTracking();
    super.dispose();
  }

  Future<void> _initializeLocationTracking() async {
    await _startCurrentLocationTracking();
  }

  Future<void> _startCurrentLocationTracking() async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Constant().showCommonSnackBar(message: "Location services are disabled. Please enable them.", isError: true);
      return;
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        Constant().showCommonSnackBar(message: "Location permissions are denied", isError: true);
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      Constant().showCommonSnackBar(message: "Location permissions are permanently denied, we cannot request permissions.", isError: true);
      return;
    }

    setState(() {
      isTracking = true;
    });

    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: Duration(seconds: 10),
      );

      setState(() {
        currentPosition = position;
        currentTruckLocation = LatLng(position.latitude, position.longitude);
      });

      calculateEstimatedTime();
    } catch (e) {
      print("Error getting current location: $e");
      Constant().showCommonSnackBar(message: "Unable to get current location", isError: true);
    }

    locationUpdateTimer = Timer.periodic(const Duration(seconds: 10), (timer) async {
      try {
        Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 5),
        );

        if (mounted) {
          setState(() {
            currentPosition = position;
            previousTruckLocation = currentTruckLocation;
            currentTruckLocation = LatLng(position.latitude, position.longitude);

            if (previousTruckLocation != null) {
              currentBearing = _calculateBearing(previousTruckLocation!, currentTruckLocation!);
            }
          });

          calculateEstimatedTime();
        }
      } catch (e) {
      }
    });
  }

  void _stopLocationTracking() {
    locationUpdateTimer?.cancel();
    isTracking = false;
  }

  LatLng? get userLocation {
    if (currentTruckLocation != null && isTracking) {
      return currentTruckLocation;
    }

    return currentTruckLocation;
  }

  double _calculateBearing(LatLng start, LatLng end) {
    double lat1 = start.latitude * (pi / 180);
    double lon1 = start.longitude * (pi / 180);
    double lat2 = end.latitude * (pi / 180);
    double lon2 = end.longitude * (pi / 180);

    double dLon = lon2 - lon1;
    double y = sin(dLon) * cos(lat2);
    double x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(dLon);

    double bearing = atan2(y, x);
    bearing = bearing * (180 / pi);
    bearing = (bearing + 360) % 360;

    return bearing * (pi / 180);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:  Column(
        children: [
          Expanded(flex :6,child: _mapPreview(context)),
          // Expanded(flex :4,child: _reachTime(),),
          Expanded(flex :5,child:  Padding(
          padding: EdgeInsets.only(left: Get.width * 0.05, right: Get.width * 0.05,),
      child: CommonWebFooter(padding: EdgeInsets.zero),
    ),),

        ],
      ),
    );

  }
  Widget _mapPreview(BuildContext context) {
    if(userLocation==null){
      return Center(child: CommonLoader());
    }
    print("--location${deliveryLocation.latitude}");
    print("--location${deliveryLocation.longitude}");

    return Obx(() => SizedBox(
      height: 200,
      child: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: userLocation!,
              initialZoom: 15.0,
              minZoom: 2.0,
              maxZoom: 18.0,
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.all,
              ),
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.ege_main_app',
              ),
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: [deliveryLocation, userLocation!],
                    strokeWidth: 4.0,
                    color: AppColors.buttonColor,
                  ),
                ],
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: deliveryLocation,
                    width: 160.w,
                    height: 160.h,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset("assets/images/delivery_marker.png"),
                      ),
                    ),
                  ),
                  Marker(
                    point: userLocation!,
                    width: 30.w,
                    height: 30.h,
                    child: AnimatedBuilder(
                      animation: _animationController,
                      builder: (context, child) {
                        return Transform.scale(
                          scale: 1.0 + (_animationController.value * 0.2),
                          child: Transform.rotate(
                            angle:  _calculateBearing(deliveryLocation,userLocation!),
                            child: Container(
                              width: 30.w,
                              height: 30.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.buttonColor.withOpacity(0.9),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.buttonColor.withOpacity(0.5),
                                    blurRadius: 10 * _animationController.value + 5,
                                    spreadRadius: 2 * _animationController.value,
                                  ),
                                ],
                              ),
                              child: Icon(Icons.circle_sharp, color: AppColors.backGroundColor, size: 15.r),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              RichAttributionWidget(
                attributions: [
                  TextSourceAttribution(
                    'OpenStreetMap contributors',
                    textStyle: TextStyle(fontSize: 8.sp, color: Colors.grey[600]),
                  ),
                ],
              ),
            ],
          ),
          _reachTime()
        ],
      ),
    ));
  }


  Widget _reachTime() {
    return Positioned(
      top: 110.h,
      left: 20.w,
      right: 20.w,
      child: Obx(() => Padding(
        padding: const EdgeInsets.symmetric( horizontal:600),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingMedium - 8, horizontal: AppDimensions.paddingMedium),
          decoration: BoxDecoration(
            color: AppColors.backGroundColor,
            borderRadius: BorderRadius.circular(14.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4.r,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(padding: EdgeInsets.all(14.r), decoration: BoxDecoration(color: AppColors.lightXXGray, shape: BoxShape.circle), child: getSvgImage("delivery-boy.svg")),
              Spacing.width(12),
              CommonText(
                text: AppTexts.arrivedInMinutes(estimatedMinutes.value),
                // text: 'Arrived in ${estimatedMinutes.value} minutes',
                fontSize: AppDimensions.fontSmall - 2,
                fontWeight: AppFontWeights.bold,
                color: AppColors.buttonColor,
              ),
              Spacer(),
              CommonButton(height: 40,
                  textColor: AppColors.backGroundColor,
                  borderRadiusGeometry: BorderRadius.circular(8),
                  padding: EdgeInsets.symmetric(horizontal:5,vertical: 5),
                  backgroundColor: AppColors.buttonColor,
                  fontSize: AppDimensions.fontSmall-5,
                  text: AppTexts.orderStatus,
                  onPressed:
                          () {
                      }),
            ],
          ),
        ),
      )),
    );
  }
}
