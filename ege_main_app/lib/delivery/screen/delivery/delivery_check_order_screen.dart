import 'package:ege_main_app/apiservice/api_params.dart';
import 'package:ege_main_app/customer/states/cancel_order_screen.dart';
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
  final String? orderId;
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
    this.sourceScreen,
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
  var estimatedMinutes = 10.obs; // Reactive variable for estimated time

  final LatLng defaultPickup = const LatLng(21.229640, 72.8904008);
  final LatLng defaultDestination = const LatLng(21.2006491, 72.7979383);

  LatLng get pickupLocation {
    if (widget.deliveryLocation != null) return widget.deliveryLocation!;

    if (widget.deliveryLatitude != null && widget.deliveryLongitude != null) {
      return LatLng(widget.deliveryLatitude!, widget.deliveryLongitude!);
    }

    return defaultPickup;
  }

  // Calculate distance between two points in meters
  double calculateDistance(LatLng point1, LatLng point2) {
    return Geolocator.distanceBetween(
      point1.latitude,
      point1.longitude,
      point2.latitude,
      point2.longitude,
    );
  }

  // Calculate estimated delivery time based on distance and traffic
  void calculateEstimatedTime() {
    try {
      // Calculate distance from current truck location to destination
      LatLng currentLocation = currentTruckLocation ?? pickupLocation;
      double distanceInMeters = calculateDistance(currentLocation, defaultDestination);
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
      estimatedMinutes.value = finalMinutes.clamp(5, 60); // Min 5 mins, Max 60 mins

    } catch (e) {
      print("Error calculating estimated time: $e");
      estimatedMinutes.value = 10; // Fallback to 10 minutes
    }
  }

  final DeliveryController deliveryController = Get.put(DeliveryController());
  late final DHomeController dHomeController;
  final TextEditingController _writeReviewController = TextEditingController();

  @override
  void initState() {
    super.initState();
    dHomeController = Get.find<DHomeController>(tag: widget.sourceScreen == ApiParams.deliveryHomeScreen ? ApiParams.deliveryHomeScreen : ApiParams.deliverScreen);
    _animationController = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    );
    _initializeLocationTracking();
    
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
    _stopLocationTracking();
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _initializeLocationTracking() async {
    if (widget.isStartDelivery) {
      _startApiLocationTracking();
    }
  }

  void _startApiLocationTracking() {
    setState(() {
      isTracking = true;
    });

    locationUpdateTimer = Timer.periodic(const Duration(seconds: 2), (timer) async {
      try {
         dHomeController.getOrderDetails(orderId: widget.orderId ?? "");

        // Update estimated time when location changes
        calculateEstimatedTime();

        print("API Location Updated: ${truckLocation.latitude}, ${truckLocation.longitude}");
      } catch (e) {
        print("API location update error: $e");
      }
    });
  }

  void _stopLocationTracking() {
    locationUpdateTimer?.cancel();
    setState(() {
      isTracking = false;
    });
  }

  LatLng get truckLocation {
    if (currentTruckLocation != null && widget.isStartDelivery) {
      return currentTruckLocation!;
    }
    
    final orderDetail = dHomeController.orderDetail.value?.order;
    final currentLocation = orderDetail?.currentLocation;
    if (currentLocation?.latitude != null && currentLocation?.longitude != null) {
      return LatLng(currentLocation!.latitude!, currentLocation.longitude!);
    }
    
    return defaultDestination;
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
    print("object====${{"deliveryLatitude====${widget.deliveryLatitude}" "deliveryLongitude====${widget.deliveryLongitude}"
    }}");
    return Scaffold(
      body: Stack(
        children: [
          _mapPreview(context),
          _backArrowButton(),
          if (widget.isStartDelivery) _reachTime(),
          // /// Temp
          // _orderDeliveredButton(),
          widget.isStartDelivery ? _swipeToSStartDeliveryButton() : _collectAcceptDeliveryButton(),
        ],
      ),
    );
  }

  Widget _mapPreview(BuildContext context) {
    final orderDetail = dHomeController.orderDetail.value?.order;

    return FlutterMap(
      options: MapOptions(
        initialCenter: truckLocation,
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
              points: [pickupLocation, defaultDestination],
              strokeWidth: 4.0,
              color: AppColors.buttonColor,
            ),
          ],
        ),
        MarkerLayer(
          markers: [
            Marker(
              point: pickupLocation,
              width: 40.w,
              height: 40.h,
              child: Container(
                  decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.buttonColor),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(Icons.circle_sharp, color: AppColors.backGroundColor, size: 20.r),
                  )),
            ),
            Marker(
              point: truckLocation,
              width: 40.w,
              height: 40.h,
              child: AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return Transform.scale(
                    scale: 1.0 + (_animationController.value * 0.2),
                    child: Transform.rotate(
                      angle: _calculateBearing(truckLocation, widget.isStartDelivery ? defaultDestination : pickupLocation),
                      child: Container(
                        width: 40.w,
                        height: 40.h,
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
                        child: SvgPicture.asset(
                          'assets/svg_image/delivery-boy-marker.svg',
                          color: AppColors.backGroundColor,
                          width: 20.r,
                          height: 20.r,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Marker(
              point: defaultDestination,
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
            Container(padding: EdgeInsets.all(10.r), decoration: BoxDecoration(color: AppColors.buttonColor, shape: BoxShape.circle), child: getSvgImage("call.svg", color: AppColors.backGroundColor, height: 20.h)),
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
      child: CommonButton(
        width: double.infinity,
        text: 'Collect & Accept Delivery',
        backgroundColor: AppColors.pinkMagenta,
        textColor: AppColors.backGroundColor,
        onPressed: () {
          if (widget.orderId != null) {
            dHomeController.collectOrder(orderId: widget.orderId!);
          } else {
            Constant().showCommonSnackBar(message: "Order ID not available", isError: true);
          }
        },
      ),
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
        text: 'Order Delivered',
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
              return DeliveryReviewSheet(
                isReviewLoading: false,
                writeReviewController: _writeReviewController,
                reviewOnPressed: (photo, reviewText) {
                  if (reviewText.isEmpty) {
                    Constant().showCommonSnackBar(message: "Please write a review before submitting", isError: true);
                    return;
                  }

                  deliveryController.submitDeliveryReview(orderId: widget.orderId ?? "", review: reviewText, photo: photo);
                },
              );
            },
          );
        },
      ),
    );
  }
}
