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
import 'package:ege_main_app/utils/constant.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
/// Added 01/09
class DHomeController extends GetxController {
  RxBool isAvailable = false.obs;
  RxInt dailyCapacity = 0.obs;
  var selectStatusIndex = 0.obs;
  var isCapacityLoading = false.obs;
  var getStatisticsData = Rx<GetDeliveryStatisticsModel?>(null);
  var isStatisticsLoading = false.obs;
  var declineOrderLoading = false.obs;
  var collectOrderLoading = false.obs;
  var acceptOrderLoading = false.obs;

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
            deliveryOrders.value = allOrders;
            calculateCustomerLocationsForOrders();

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
    final status = _getStatusFromIndex(index);
    getDeliveryOrders(status: status);
  }

  String _getStatusFromIndex(int index) {
    switch (index) {
      case 0:
        return "all";
      case 1:
        return "assigned";
      case 2:
        return "completed";
      case 3:
        return "collected";
      case 4:
        return "pending";
      case 5:
        return "cancelled";
      default:
        return "all";
    }
  }

  final List<String> deliveryHeaderList = ["All Order", "Today Assigned", "Completed", "Collected", "Pending", "Cancelled"];

  @override
  void onInit() {
    super.onInit();
    getDailyCapacity();
    getDeliveryStatistics();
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
          final status = _getStatusFromIndex(selectStatusIndex.value);
          getDeliveryOrders(status: status);
          Get.offAll(() => DeliveryScreen(isStartDelivery: true, orderId: orderId));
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
          final status = _getStatusFromIndex(selectStatusIndex.value);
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
      url: "${ApiConstant.ordersUrl}/$orderId",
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
  Future<void> getCustomerLocationFromAddress(String address, String orderId) async {
    if (address.isEmpty) return;

    try {
      List<Location> locations = await locationFromAddress(address);
      print("Customer location from address: $address -> ${locations}");

      if (locations.isNotEmpty) {
        // Find the order and update its customer location
        final orderIndex = deliveryOrders.indexWhere((order) => order.id == orderId);
        if (orderIndex != -1) {
          deliveryOrders[orderIndex].customerLatitude = locations.first.latitude;
          deliveryOrders[orderIndex].customerLongitude = locations.first.longitude;
          deliveryOrders.refresh(); // Refresh the observable list
          print("Updated customer location for order $orderId: ${locations.first.latitude}, ${locations.first.longitude}");
        }
      }
    } catch (e) {
      print("Geocoding error for order $orderId: $e");
    }
  }

  /// Calculate customer locations for all orders
  void calculateCustomerLocationsForOrders() {
    for (var order in deliveryOrders) {
      if (order.deliveryAddress != null &&
          order.deliveryAddress!.isNotEmpty &&
          order.customerLatitude == null &&
          order.customerLongitude == null) {
        getCustomerLocationFromAddress(order.deliveryAddress!, order.id);
      }
    }
  }

}
