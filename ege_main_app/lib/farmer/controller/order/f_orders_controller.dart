import 'package:ege_main_app/apiservice/api_client.dart';
import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/apiservice/api_listener.dart';
import 'package:ege_main_app/apiservice/api_params.dart';
import 'package:ege_main_app/farmer/models/order/f_get_orders_response.dart';
import 'package:ege_main_app/farmer/models/order/f_order_stats_model.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class FOrdersController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  var selectedPage = 2.obs;
  var showResultCount = 4.obs;

  var orderResponse = Rxn<Map<String, dynamic>>();
  var getOrdersList = RxList<Order>();

  @override
  void onInit() {
    super.onInit();
    getFarmerOrderStats();
  }

  /// Added 16/09
  var farmerOrderStats = Rxn<FarmerOrderStatsModel>();

  void getFarmerOrderStats({int page = 1, int limit = 5}) {
    ApiClient().getRequest(
      url: "${ApiConstant.farmerOrderStatsUrl}?page=$page&limit=$limit",
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final response = FarmerOrderStatsModel.fromJson(data as Map<String, dynamic>);
          farmerOrderStats.value = response;

          print("=============?page=$page&limit=$limit");

          Constant().showCommonSnackBar(message: response.message, isError: false,);

        },
        onErrorCallback: (message, code) {
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  // void getOrders() {
  //   ApiClient().getRequest(
  //     url: ApiConstant.ordersUrl,
  //     listener: CommonApiResponseListener(
  //       onSuccessCallback: (data) {
  //         final response = GetOrdersModel.fromJson(data as Map<String, dynamic>);
  //         getOrdersList.value = response.orders;
  //         print("Orders fetched: ${getOrdersList.length}");
  //       },
  //       onErrorCallback: (message, code) {
  //         Constant().showCommonSnackBar(message: message, isError: true);
  //       },
  //     ),
  //   );
  // }

  // void postOrder({
  //   required String userId,
  //   required List<Map<String, dynamic>> products,
  //   required double totalAmount,
  //   required double latitude,
  //   required double longitude,
  //   required String pincode,
  //   required String deliveryAddress,
  //   required String paymentType,
  // }) {
  //   ApiClient().postRequest(
  //     url: ApiConstant.ordersUrl,
  //     body: {
  //       "user": userId,
  //       "products": products,
  //       "totalAmount": totalAmount,
  //       "latitude": latitude,
  //       "longitude": longitude,
  //       "pincode": pincode,
  //       "deliveryAddress": deliveryAddress,
  //       "paymentType": paymentType,
  //     },
  //     listener: CommonApiResponseListener(
  //       onSuccessCallback: (data) {
  //         final response = data as Map<String, dynamic>;
  //         Constant().showCommonSnackBar(message: "${response['message']}", isError: false);
  //         orderResponse.value = response['data'];
  //
  //         print("Order Created: ${orderResponse.value}");
  //       },
  //       onErrorCallback: (message, code) {
  //         Constant().showCommonSnackBar( message: message,isError: true);
  //       },
  //     ),
  //   );
  // }
  //
  // void cancelOrder({required String orderId, String reason = ""}) {
  //   ApiClient().putRequest(
  //     url: "${ApiConstant.ordersUrl}/$orderId/cancel",
  //     body: {
  //       "reason": reason,
  //     },
  //     listener: CommonApiResponseListener(
  //       onSuccessCallback: (data) {
  //         final response = data as Map<String, dynamic>;
  //         Constant().showCommonSnackBar(message: "${response['message'] ?? 'Order cancelled successfully'}",);
  //         print("Order cancelled: $response");
  //       },
  //       onErrorCallback: (message, code) {
  //         Constant().showCommonSnackBar(message: message, isError: true);
  //         print("Error cancelling order: $message");
  //       },
  //     ),
  //   );
  // }
  //
  // void deleteOrder({required String orderId}) {
  //   ApiClient().deleteRequest(
  //     url: "${ApiConstant.ordersUrl}/$orderId",
  //     listener: CommonApiResponseListener(
  //       onSuccessCallback: (data) {
  //         Constant().showCommonSnackBar(message: "Order deleted successfully");
  //         print("Order deleted: $data");
  //         getOrdersList.removeWhere((order) => order.id == orderId);
  //       },
  //       onErrorCallback: (message, code) {
  //         Constant().showCommonSnackBar(message: message, isError: true);
  //         print("Error deleting order: $message");
  //       },
  //     ),
  //   );
  // }
  //
  // void clearOrder({required String orderId}) {
  //   ApiClient().putRequest(
  //     url: "${ApiConstant.ordersUrl}/$orderId",
  //     body: {
  //       "status": "pending",
  //     },
  //     listener: CommonApiResponseListener(
  //       onSuccessCallback: (data) {
  //         final response = data as Map<String, dynamic>;
  //         Constant().showCommonSnackBar(
  //           message: "${response['message'] ?? 'Order cleared successfully'}",
  //           isError: false,
  //         );
  //         print("Order cleared: $response");
  //
  //         int index = getOrdersList.indexWhere((order) => order.id == orderId);
  //         if (index != -1) {
  //           getOrdersList[index].status = "pending";
  //           getOrdersList.refresh();
  //         }
  //       },
  //       onErrorCallback: (message, code) {
  //         Constant().showCommonSnackBar(message: message, isError: true);
  //         print("Error clearing order: $message");
  //       },
  //     ),
  //   );
  // }

}

/// post order
// final products = [
//   {"product": "686a846ec82725ff90d442c7", "quantity": 2, "price": 15.50},
//   {"product": "686a846ec82725ff90d442c7", "quantity": 2, "price": 15.50},
// ];
//
// controller.postOrder(
// userId: "686a799dd3a7acf75b28996d",
// products: products,
// totalAmount: 75.48,
// latitude: 19.0760,
// longitude: 72.8777,
// pincode: "400001",
// deliveryAddress: "123 Main Street, Colaba, Mumbai, 400001",
// paymentType: "card",
// );

/// cancel order
// cancelOrder(orderId: "684065c68cd93b4942998e01", reason: "Customer requested cancellation");


/// delete order
// ordersController.deleteOrder(orderId: orderId);
