import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/delivery/controller/delivery/delivery_controller.dart';
import 'package:ege_main_app/delivery/controller/home/delivery_home_controller.dart';
import 'package:ege_main_app/delivery/widgets/delivery_review_sheet.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/common_swipe/common_swipe_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:async';
import 'dart:math';

class OrderCheckScreen extends StatefulWidget {
  final bool isStartDelivery;
  final String? trackingStatus;
  final String? orderId;
  final String? deliveryMobileNumber;
  final double? deliveryLatitude;
  final double? deliveryLongitude;
  final LatLng? deliveryLocation;
  final String? sourceScreen;

  const OrderCheckScreen({
    super.key,
    this.isStartDelivery = false,
    this.orderId,
    this.deliveryLatitude,
    this.deliveryLongitude,
    this.deliveryLocation,
    this.sourceScreen, this.deliveryMobileNumber, required this.trackingStatus,
  });

  @override
  State<OrderCheckScreen> createState() => _OrderCheckScreenState();
}

class _OrderCheckScreenState extends State<OrderCheckScreen> with TickerProviderStateMixin {
  LatLng? currentTruckLocation;
  LatLng? previousTruckLocation;
  Timer? locationUpdateTimer;
  Position? currentPosition;
  double currentBearing = 0.0;
  bool isTracking = false;
  late AnimationController _animationController;
  var showSwipeButton = true.obs;
  var estimatedMinutes = 10.obs;

  final LatLng defaultDeliveryLocation = const LatLng(21.229640, 72.8904008);

  LatLng get deliveryLocation {
    print("widget.deliveryLatitude==${widget.deliveryLatitude}");
    print("widget.deliveryLongitude==${widget.deliveryLongitude}");
    if (widget.deliveryLatitude != null && widget.deliveryLongitude != null) {
      return LatLng(widget.deliveryLatitude!, widget.deliveryLongitude!);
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
      LatLng? currentLocation = currentTruckLocation ;
      double distanceInMeters = calculateDistance(currentLocation!, deliveryLocation);
      double distanceInKm = distanceInMeters / 1000;

      // Average delivery speed (25-30 km/h for city delivery)
      double avgSpeed = 28.0; // km/h
      double baseTimeInMinutes = (distanceInKm / avgSpeed) * 60;

      // Add traffic factor based on current time
      DateTime now = DateTime.now();
      int hour = now.hour;
      double trafficFactor = 1.0;

      // Rush hour timing: 8-10 AM and 5-7 PM
      if ((hour >= 8 && hour <= 10) || (hour >= 17 && hour <= 19)) {
        trafficFactor = 1.5; // 50% more time during rush hour
      } else if (hour >= 11 && hour <= 16) {
        trafficFactor = 1.2; // 20% more time during midday
      }
      // Evening (8 PM - 10 PM) is normal traffic
      // Late night (10 PM - 6 AM) is light traffic

      // Add preparation time (5-10 minutes for order readiness)
      double preparationTime = 8.0;

      // Calculate final estimated time
      double totalTime = (baseTimeInMinutes * trafficFactor) + preparationTime;
      int finalMinutes = totalTime.round();

      // Update reactive variable
      estimatedMinutes.value = finalMinutes.clamp(5, 60);

    } catch (e) {
      estimatedMinutes.value = 10;
    }
  }

  final DeliveryController deliveryController = Get.put(DeliveryController());
  late final DeliveryHomeController dHomeController;
  final TextEditingController _writeReviewController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeLocationTracking();
    });
    dHomeController = Get.find<DeliveryHomeController>(tag: widget.sourceScreen == ApiParams.deliveryHomeScreen ? ApiParams.deliveryHomeScreen : ApiParams.deliverScreen);
    _animationController = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    );

    
    // Calculate initial estimated time
    calculateEstimatedTime();
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _animationController.repeat(reverse: true);
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _stopLocationTracking();
    super.dispose();
  }

  Future<void> _initializeLocationTracking() async {
    // if (widget.isStartDelivery) {
      await _startCurrentLocationTracking();
    // }
  }

  Future<void> _startCurrentLocationTracking() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are disabled. Don't continue
      // accessing the position and request users of the 
      // App to enable the location services.
      Constant().showCommonSnackBar(message: "Location services are disabled. Please enable them.", isError: true);
      return;
    }

    // Check for location permissions
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Permissions are denied, next time you could try
        // requesting permissions again (this is also where
        // Android's shouldShowRequestPermissionRationale
        // returned true. According to Android guidelines
        // your App should show an explanatory UI now.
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
      print("fffffffiiiiiiii");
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
            
            // Calculate bearing if we have previous location
            if (previousTruckLocation != null) {
              currentBearing = _calculateBearing(previousTruckLocation!, currentTruckLocation!);
            }
          });
          
          calculateEstimatedTime();
        }
      } catch (e) {
        print("Location update error: $e");
      }
    });
  }

  void _stopLocationTracking() {
    locationUpdateTimer?.cancel();
      isTracking = false;
  }

  LatLng? get truckLocation {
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
      body: Stack(
        children: [
          _mapPreview(context),
          _backArrowButton(),
          if (widget.isStartDelivery) _reachTime(),
         widget.trackingStatus == ApiParams.delivered ? _orderDeliveredButton() : SizedBox.shrink(),
          widget.isStartDelivery ? SizedBox.shrink() : _collectAcceptDeliveryButton(),
        ],
      ),
    );
  }

  Widget _mapPreview(BuildContext context) {
    if(truckLocation==null){
      return Center(child: CommonLoader());
    }

    return FlutterMap(
      options: MapOptions(
        initialCenter: truckLocation!,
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
              points: [deliveryLocation, truckLocation!],
              strokeWidth: 4.0,
              color: AppColors.buttonColor,
            ),
          ],
        ),
        MarkerLayer(
          markers: [
            // Marker(
            //   point: deliveryLocation,
            //   width: 40.w,
            //   height: 40.h,
            //   child: Container(
            //       decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.buttonColor),
            //       child: Padding(
            //         padding: const EdgeInsets.all(8.0),
            //         child: Icon(Icons.circle_sharp, color: AppColors.backGroundColor, size: 20.r),
            //       )),
            // ),
            Marker(
              point: deliveryLocation,
              width: 30.w,
              height: 30.h,
              child: AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return Transform.scale(
                    scale: 1.0 + (_animationController.value * 0.2),
                    child: Transform.rotate(
                      angle: widget.isStartDelivery && isTracking ? currentBearing : _calculateBearing(deliveryLocation,truckLocation!),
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
            Marker(
              point: truckLocation!,
              width: 160.w,
              height: 160.h,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  // color: AppColors.pinkMagenta,
                  // border: Border.all(color: AppColors.backGroundColor, width: 2),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset("assets/images/delivery_marker.png"),
                  // child: Icon(Icons.location_on, color: AppColors.backGroundColor, size: 20.r),
                ),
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
    );
  }

  Widget _backArrowButton() {
    return Positioned(
      top: 50.h,
      left: 16.w,
      child: CircleAvatar(
        backgroundColor: AppColors.pinkMagenta,
        child: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.backGroundColor),
          onPressed: () {
            Get.back();
          },
        ),
      ),
    );
  }

  Widget _reachTime() {
    return Obx(() => Positioned(
      top: 110.h,
      left: 20.w,
      right: 20.w,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingMedium - 4, horizontal: AppDimensions.paddingMedium),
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
              text: '${AppTexts.reachIn} ${estimatedMinutes.value} ${AppTexts.minutes}',
              fontSize: AppDimensions.fontSmall,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
            ),
            Spacer(),
            InkResponse(
              onTap: () {
                final phoneNumber = widget.deliveryMobileNumber;
                if (phoneNumber != null && phoneNumber.isNotEmpty) {
                  launchURL('tel:$phoneNumber');
                }
              },
                child: Container(padding: EdgeInsets.all(10.r), decoration: BoxDecoration(color: AppColors.buttonColor, shape: BoxShape.circle), child: getSvgImage("call.svg", color: AppColors.backGroundColor, height: 20.h))),
          ],
        ),
      ),
    ));
  }

  Widget _collectAcceptDeliveryButton() {
    return Positioned(
      bottom: 25.h,
      left: 20.w,
      right: 20.w,
      child: Obx(() => CommonButton(
        width: double.infinity,
        text: 'Collect & Accept Delivery',
        backgroundColor: AppColors.pinkMagenta,
        textColor: AppColors.backGroundColor,
        isLoading: dHomeController.collectOrderLoading.value,
        onPressed: () {
          if (widget.orderId != null) {
            dHomeController.collectOrder(orderId: widget.orderId!);
          } else {
            Constant().showCommonSnackBar(message: "Order ID not available", isError: true);
          }
        },
      ))
    );
  }

  Widget _swipeToSStartDeliveryButton() {
    return Obx(() => showSwipeButton.value ? Positioned(
      bottom: 25.h,
      left: 20.w,
      right: 20.w,
      child: SwipeToStartButton(
        onSwipe: () {
          showSwipeButton.value = false;
        },
      ),
    ) : SizedBox.shrink());
  }

  Widget _orderDeliveredButton() {
    return Positioned(
      bottom: 100.h,
      left: 20.w,
      right: 20.w,
      child: CommonButton(
        width: double.infinity,
        text: AppTexts.orderDelivered,
        backgroundColor: AppColors.pinkMagenta,
        textColor: AppColors.backGroundColor,
        onPressed: () {
          _writeReviewController.clear();
          showModalBottomSheet(
            context: Get.context!,
            isScrollControlled: true,
            backgroundColor: AppColors.backGroundColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
            ),
            builder: (context) {
              return Obx(() {
                return DeliveryReviewSheet(
                  isReviewLoading: deliveryController.isReviewLoading.value,
                  writeReviewController: _writeReviewController,
                  reviewOnPressed: (photo, reviewText) {
                    if (reviewText.isEmpty) {
                      Constant().showCommonSnackBar(message: AppTexts.pleaseWriteAReviewBeforeSubmitting, isError: true);
                      return;
                    }

                    deliveryController.submitDeliveryReview(orderId: widget.orderId ?? "", review: reviewText, photo: photo, sourceScreen: widget.sourceScreen);
                  },
                );
              },);
            },
          );
        },
      ),
    );
  }
}
