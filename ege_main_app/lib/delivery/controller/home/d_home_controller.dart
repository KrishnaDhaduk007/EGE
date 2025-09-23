import 'package:ege_main_app/apiservice/api_client.dart';
import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/apiservice/api_listener.dart';
import 'package:ege_main_app/delivery/model/home/delivery_order_model.dart';
import 'package:ege_main_app/delivery/model/home/delivery_statistics_model.dart';
import 'package:ege_main_app/utils/constant.dart';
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

  /// Added 16/09
  var deliveryOrders = <DeliveryOrderModel>[].obs;
  var isOrdersLoading = false.obs;

  void getDeliveryOrders({required String status}) {
    isOrdersLoading(true);

    ApiClient().getRequest<Map<String, dynamic>>(
      url: "${ApiConstant.deliveryPartnerOrdersUrl}?status=$status",
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isOrdersLoading(false);

          if (data["orders"] != null && data["orders"] is List) {
            deliveryOrders.value = (data["orders"] as List).map((e) => DeliveryOrderModel.fromJson(e)).toList();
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
    final status = deliveryHeaderList[index].toLowerCase();
    getDeliveryOrders(status: status);
  }

  final List<String> deliveryHeaderList = ["Today Assigned", "Collected", "Delivered", "Pending", "Cancelled", "Returned",];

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

          /// optional: refresh orders list after decline
          if (selectStatusIndex.value < deliveryHeaderList.length) {
            final status = deliveryHeaderList[selectStatusIndex.value].toLowerCase();
            getDeliveryOrders(status: status);
          }
        },
        onErrorCallback: (message, code) {
          declineOrderLoading(false);
          Constant().showCommonSnackBar(message: "Error: $message", isError: true);
        },
      ),
    );
  }


}
