import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/farmer/models/notification/f_notification_model.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/utils/constant.dart';

class NotificationController extends GetxController {
  var notifications = <NotificationModel>[].obs;
  var isLoading = false.obs;
  var isAcceptingOrder = false.obs;
  var isApprovingRestock = false.obs;
  var approvingRestockId = ''.obs; // Track which specific restock is being approved
  var rejectingRestockId = ''.obs; // Track which specific restock is being rejected
  var unreadCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    getNotifications();
  }

  void getNotifications() async {
    isLoading(true);

    ApiClient().getRequest(
      url: ApiConstant.notificationsUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          try {
            final response = NotificationResponseModel.fromJson(data as Map<String, dynamic>);
            notifications.value = response.notifications;
            unreadCount.value = response.unreadCount;
          } catch (e) {
            isLoading(false);
            Constant().showCommonSnackBar(message: "Parsing error: $e", isError: true,
            );
          }
          isLoading(false);
        },
        onErrorCallback: (message, statusCode) {
          Constant().showCommonSnackBar(
            message: message,
            isError: true,
          );
          isLoading(false);
        },
      ),
    );
  }

  // void createNotification({

  void acceptOrder(String orderId) async {
    isAcceptingOrder(true);
    ApiClient().patchRequest(
      url: "${ApiConstant.ordersUrl}/$orderId/${ApiParams.accept}",
      listener: CommonApiResponseListener(
        successMessage: "Order accepted successfully",
        onSuccessCallback: (data) {
          isAcceptingOrder(false);
          final responseMessage = data is Map<String, dynamic> ? data['message'] ?? "Order accepted successfully" : "Order accepted successfully";
          Constant().showCommonSnackBar(message: responseMessage);
          getNotifications();
        },
        onErrorCallback: (message, statusCode) {
          isAcceptingOrder(false);
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  void approveRestockRequest(String requestId, {String farmerMessage = "Restock accepted, will deliver soon."}) async {
    approvingRestockId.value = requestId;
    ApiClient().patchRequest(
      url: "${ApiConstant.restockRequestsUrl}/$requestId",
      body: {
        ApiParams.status: ApiParams.approved,
        ApiParams.farmerMessage: farmerMessage,
      },
      listener: CommonApiResponseListener(
        // successMessage: AppTexts.restockRequestApprovedSuccessfully,
        onSuccessCallback: (data) {
          approvingRestockId.value = '';
          final responseMessage = data is Map<String, dynamic> ? data['message'] ?? AppTexts.restockRequestApprovedSuccessfully : AppTexts.restockRequestApprovedSuccessfully;
          Constant().showCommonSnackBar(message: responseMessage);
          getNotifications();
        },
        onErrorCallback: (message, statusCode) {
          approvingRestockId.value = '';
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  void rejectRestockRequest(String requestId, {String farmerMessage = "Restock request rejected"}) async {
    rejectingRestockId.value = requestId;
    ApiClient().patchRequest(
      url: "${ApiConstant.restockRequestsUrl}/$requestId",
      body: {
        ApiParams.status: "rejected",
        ApiParams.farmerMessage: farmerMessage,
      },
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          rejectingRestockId.value = '';
          final responseMessage = data is Map<String, dynamic> ? data['message'] ?? "Restock request rejected successfully" : "Restock request rejected successfully";
          Constant().showCommonSnackBar(message: responseMessage);
          getNotifications();
        },
        onErrorCallback: (message, statusCode) {
          rejectingRestockId.value = '';
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }
}
