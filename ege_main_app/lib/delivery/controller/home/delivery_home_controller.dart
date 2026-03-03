import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/delivery/model/delivery_order/order_detail_model.dart';
import 'package:ege_main_app/delivery/model/home/delivery_order_model.dart';
import 'package:ege_main_app/delivery/model/home/delivery_statistics_model.dart';
import 'package:ege_main_app/delivery/screen/delivery/delivery_check_order_screen.dart';
import 'package:ege_main_app/delivery/screen/delivery/delivery_screen.dart';
import 'package:ege_main_app/delivery/screen/home/delivery_home_screen.dart';
import 'package:ege_main_app/delivery/controller/profile/delivery_profile_controller.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

/// Added 01/09
class DeliveryHomeController extends GetxController {
  RxBool isAvailable = false.obs;
  RxInt dailyCapacity = 0.obs;
  var selectStatusIndex = 0.obs;
  var isCapacityLoading = false.obs;
  var getStatisticsData = Rx<GetDeliveryStatisticsModel?>(null);
  var isStatisticsLoading = false.obs;
  var declineOrderLoading = false.obs;
  var collectOrderLoading = false.obs;
  var acceptOrderLoading = false.obs;
  LatLng? currentLocation;

  var orderDetail = Rx<OrderDetailModel?>(null);
  var isOrderDetailLoading = false.obs;
  /// Added 16/09
  var deliveryOrders = <DeliveryOrderModel>[].obs;
  var isOrdersLoading = false.obs;

  void getDeliveryOrders({required String status}) {
    isOrdersLoading(true);

    final url = status.toLowerCase() == "all" ? ApiConstant.deliveryPartnerOrdersUrl : "${ApiConstant.deliveryPartnerOrdersUrl}?status=$status";

    ApiClient().getRequest<Map<String, dynamic>>(
      url: url,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isOrdersLoading(false);

          if (data["orders"] != null && data["orders"] is List) {
            List<DeliveryOrderModel> allOrders = (data["orders"] as List).map((e) => DeliveryOrderModel.fromJson(e)).toList();
            allOrders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
            deliveryOrders.value = allOrders;

          allOrders.forEach((element) async {
            await calculateDistanceForOrder(element);
          });

          calculateCustomerLocationsForOrders();
          deliveryOrders.refresh();

          } else {
            deliveryOrders.clear();
          }
        },
        onErrorCallback: (message, code) {
          isOrdersLoading(false);
          Constant().showCommonSnackBar(message: "Error: $message", isError: true);
        },
      ),
    );
  }

  void toggleAvailability(bool value) {
    isAvailable.value = value;
    updateAvailabilityApi(value);
  }


  /// Added 15/09
  void updateAvailabilityApi(bool value) {
    final status = value ? "Available" : "Offline";

    ApiClient().patchRequest<Map<String, dynamic>>(
      url: ApiConstant.deliveryPartnerAvailabilityUrl,
      body: {"availability": status},
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {

          String message = "";
          if (data['message'] != null) {
            message = data['message'].toString();
          } else {
            message = "Availability updated to $status";
          }

          Constant().showCommonSnackBar(message: message);
          Get.find<DeliveryProfileController>().getProfileData();
        },
        onErrorCallback: (message, code) {
          Constant().showCommonSnackBar(message: message, isError: true);
          isAvailable.value = !value;
        },
      ),
    );
  }

  void incrementCapacity() {
    dailyCapacity.value++;
    updateDailyCapacity(dailyCapacity.value);
  }

  void decrementCapacity() {
    if (dailyCapacity.value > 0) {
      dailyCapacity.value--;
      updateDailyCapacity(dailyCapacity.value);
    }
  }

  void selectItem(int index) {
    selectStatusIndex.value = index;
    final status = getStatusFromIndex(index);
    // deliveryOrders.clear();
    getDeliveryOrders(status: status);
  }

  String getStatusFromIndex(int index) {
    switch (index) {
      case 0:
        return "all";
      case 1:
        return "completed";
      case 2:
        return "cancelled";
      // Commented out cases for hidden status items
      // case 1:
      //   return "assigned";
      // case 2:
      //   return "completed";
      // case 3:
      //   return "collected";
      // case 4:
      //   return "pending";
      // case 5:
      //   return "cancelled";
      default:
        return "all";
    }
  }

  final List<String> deliveryHeaderList = [
    "All Order", 
    // "Today Assigned", 
    "Completed", 
    // "Collected", 
    // "Pending", 
    "Cancelled"
  ];

  @override
  void onInit() {
    super.onInit();
    getCurrentLocation();
    getDailyCapacity();
    getDeliveryStatistics();
  }

  getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        currentLocation = LatLng(28.6139, 77.2090); // New Delhi as default
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          currentLocation = LatLng(28.6139, 77.2090); // New Delhi as default
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        currentLocation = LatLng(28.6139, 77.2090); // New Delhi as default
        return;
      }

      try {
        Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.medium, // Changed from high to medium
          timeLimit: Duration(seconds: 5), // Reduced from 10 to 5 seconds
        );
        currentLocation = LatLng(position.latitude, position.longitude);
      } catch (e) {
        // If timeout occurs, try with lower accuracy and no timeout
        try {
          Position position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.low,
          );
          currentLocation = LatLng(position.latitude, position.longitude);
        } catch (e2) {
          // Final fallback to default location
          currentLocation = LatLng(28.6139, 77.2090); // New Delhi as default
        }
      }
    } catch (e) {
      // Handle any other exceptions with default location
      currentLocation = LatLng(28.6139, 77.2090); // New Delhi as default
    }
  }

  void getDailyCapacity() {
    isCapacityLoading(true);

    ApiClient().getRequest<Map<String, dynamic>>(
      url:ApiConstant.dailyDeliveryCapacityUrl,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isCapacityLoading(false);
          if (data['dailyDeliveryCapacity'] != null) { dailyCapacity.value = data['dailyDeliveryCapacity']; }

          },
        onErrorCallback: (message, code) {
          isCapacityLoading(false);
          Constant().showCommonSnackBar(message: "Error: $message", isError: true);
        },
      ),
    );
  }

  void updateDailyCapacity(int capacity) {
    isCapacityLoading(true);

    ApiClient().putRequest<Map<String, dynamic>>(
      url:ApiConstant.dailyDeliveryCapacityUrl,
      body: {
        "dailyDeliveryCapacity": capacity,
      },
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isCapacityLoading(false);
          dailyCapacity.value = capacity;

          final message = data['message']?.toString() ?? "Capacity updated successfully";

          Constant().showCommonSnackBar(message: message);
        },
        onErrorCallback: (message, code) {
          isCapacityLoading(false);
          Constant().showCommonSnackBar(message: "Error: $message", isError: true);
        },
      ),
    );
  }

  void getDeliveryStatistics() {
    isStatisticsLoading(true);

    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.deliveryStatisticsUrl,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isStatisticsLoading(false);
          getStatisticsData.value = GetDeliveryStatisticsModel.fromJson(data);
          },
        onErrorCallback: (message, code) {
          isStatisticsLoading(false);
          Constant().showCommonSnackBar(message: "Error: $message", isError: true,
          );
        },
      ),
    );
  }

  /// Added 16/09
  void declineOrder({
    required String orderId,
    required String reason,
    String? sourceScreen,
  }) {
    declineOrderLoading(true);

    ApiClient().putRequest<Map<String, dynamic>>(
      url: "${ApiConstant.ordersUrl}/$orderId/decline",
      body: {
        "reason": reason,
      },
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          declineOrderLoading(false);

          final message = data['message']?.toString() ?? "Order declined successfully";
          Constant().showCommonSnackBar(message: message);

          if (selectStatusIndex.value < deliveryHeaderList.length) {
            final status = deliveryHeaderList[selectStatusIndex.value].toLowerCase();
            getDeliveryOrders(status: status);
          }

          if (sourceScreen == ApiParams.deliveryHomeScreen) {
          // if (sourceScreen == "delivery_home_screen") {
            Get.off(() => DeliveryHomeScreen());
          } else if (sourceScreen == ApiParams.deliverScreen) {
            Get.off(() => DeliveryScreen());
          } else {
            Get.off(() => DeliveryHomeScreen());
          }
        },
        onErrorCallback: (message, code) {
          declineOrderLoading(false);
          Constant().showCommonSnackBar(message: "Error: $message", isError: true);
        },
      ),
    );
  }

  /// Collect Order API
  void collectOrder({required String orderId}) {
    collectOrderLoading(true);

    ApiClient().patchRequest<Map<String, dynamic>>(
      url: "${ApiConstant.ordersUrl}/$orderId/collect",
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          collectOrderLoading(false);

          final message = data['message']?.toString() ?? "Order collected successfully";
          Constant().showCommonSnackBar(message: message);

          /// Refresh orders list after collect
          final status = getStatusFromIndex(selectStatusIndex.value);
          getDeliveryOrders(status: status);
          Get.offAll(() => DeliveryScreen(showCollectedTab: true));
        },
        onErrorCallback: (message, code) {
          collectOrderLoading(false);
          Constant().showCommonSnackBar(message: "Error: $message", isError: true);
        },
      ),
    );
  }

  /// Accept Order API
  void acceptOrder({required String orderId}) {
    acceptOrderLoading(true);

    ApiClient().patchRequest<Map<String, dynamic>>(
      url: "${ApiConstant.ordersUrl}/$orderId/accept",
      body: {
        "orderIds": [orderId]
      },
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          acceptOrderLoading(false);

          final message = data['message']?.toString() ?? "Order accepted successfully";
          Constant().showCommonSnackBar(message: message);

          /// Refresh orders list after accept
          final status = getStatusFromIndex(selectStatusIndex.value);
          getDeliveryOrders(status: status);
        },
        onErrorCallback: (message, code) {
          acceptOrderLoading(false);
          Constant().showCommonSnackBar(message: "Error: $message", isError: true);
        },
      ),
    );
  }

  /// Get Order Details API
  void getOrderDetails({required String orderId}) {
    isOrderDetailLoading(true);
    orderDetail.value = null;

    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.getOrderByIdUrl(orderId),
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isOrderDetailLoading(false);
          orderDetail.value = OrderDetailModel.fromJson(data);
        },
        onErrorCallback: (message, code) {
          isOrderDetailLoading(false);
          Constant().showCommonSnackBar(message: "Error: $message", isError: true);
        },
      ),
    );
  }

  /// Get customer location from address
  getCustomerLocationFromAddress(String address, String orderId) async {
    if (address.isEmpty) return;

    try {
      List<Location> locations = await locationFromAddress(address);
      print("Customer location from address: $address -> $locations");

      if (locations.isNotEmpty) {
        // Find the order and update its customer location
        final orderIndex = deliveryOrders.indexWhere((order) => order.id == orderId);
        if (orderIndex != -1) {
          deliveryOrders[orderIndex].customerLatitude = locations.first.latitude;
          deliveryOrders[orderIndex].customerLongitude = locations.first.longitude;
          deliveryOrders.refresh(); // Refresh UI immediately
          print("Updated customer location for order $orderId: ${locations.first.latitude}, ${locations.first.longitude}");

          // Calculate distance after updating location
          await calculateDistanceForOrder(deliveryOrders[orderIndex]);
        }
      } else {
        // Set default coordinates if geocoding fails
        final orderIndex = deliveryOrders.indexWhere((order) => order.id == orderId);
        if (orderIndex != -1) {
          deliveryOrders[orderIndex].deliveryDistance = 0.0;
          deliveryOrders.refresh();
        }
      }
    } catch (e) {
      print("Geocoding error for order $orderId: $e");
      // Set default distance on geocoding error
      final orderIndex = deliveryOrders.indexWhere((order) => order.id == orderId);
      if (orderIndex != -1) {
        deliveryOrders[orderIndex].deliveryDistance = 0.0;
        deliveryOrders.refresh();
      }
    }
  }

  /// Calculate distance between current location and customer location for an order
  Future<void> calculateDistanceForOrder(DeliveryOrderModel order) async {
    if (currentLocation == null) {
      print("Current location is null, cannot calculate distance");
      return;
    }

    int attempts = 0;
    while (attempts < 5) { // Reduced attempts from 10 to 5
      if (order.customerLatitude != null && order.customerLongitude != null) {
        break;
      }
      await Future.delayed(Duration(milliseconds: 500)); // Reduced delay from 1s to 500ms
      attempts++;
    }

    if (order.customerLatitude == null || order.customerLongitude == null) {
      print("Customer location not available for order ${order.id} after 5 attempts");
      // Set default distance to prevent null issues
      order.deliveryDistance = 0.0;
      final orderIndex = deliveryOrders.indexWhere((o) => o.id == order.id);
      if (orderIndex != -1) {
        deliveryOrders[orderIndex].deliveryDistance = 0.0;
      }
      deliveryOrders.refresh();
      return;
    }

    try {
      double distanceInMeters = Geolocator.distanceBetween(
        currentLocation!.latitude,
        currentLocation!.longitude,
        order.customerLatitude!,
        order.customerLongitude!,
      );

      double distanceInKm = distanceInMeters / 1000;

      order.deliveryDistance = distanceInKm;

      final orderIndex = deliveryOrders.indexWhere((o) => o.id == order.id);
      if (orderIndex != -1) {
        deliveryOrders[orderIndex].deliveryDistance = distanceInKm;
        deliveryOrders.refresh(); // Refresh UI immediately
      }

      print("Distance calculated for order ${order.id}: ${distanceInKm.toStringAsFixed(2)} km");
    } catch (e) {
      print("Error calculating distance for order ${order.id}: $e");
      // Set default distance on error
      order.deliveryDistance = 0.0;
      final orderIndex = deliveryOrders.indexWhere((o) => o.id == order.id);
      if (orderIndex != -1) {
        deliveryOrders[orderIndex].deliveryDistance = 0.0;
      }
      deliveryOrders.refresh();
    }
  }

  void updateAvailabilityFromProfile() {
      final profileController = Get.find<DeliveryProfileController>();
      final availability = profileController.profileData.value?.availability;
      if (availability != null) {
        isAvailable.value = availability == AppTexts.available;
      }
  }

  /// Calculate customer locations for all orders
  void calculateCustomerLocationsForOrders() {
    for (var order in deliveryOrders) {
      if (order.deliveryAddress != null &&
          order.deliveryAddress!.isNotEmpty &&
          order.customerLatitude == null &&
          order.customerLongitude == null) {
        // Initialize with default distance
        order.deliveryDistance = 0.0;

        getCustomerLocationFromAddress(order.deliveryAddress!, order.id).then((_) {
          calculateDistanceForOrder(order);
        });
      } else if (order.deliveryDistance == null) {
        // If coordinates exist but distance is null, calculate it
        order.deliveryDistance = 0.0; // Default value
        calculateDistanceForOrder(order);
      }
    }
    // Initial refresh to show default distances
    deliveryOrders.refresh();
  }

}
