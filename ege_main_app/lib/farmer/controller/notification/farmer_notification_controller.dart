import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/farmer/models/notification/f_notification_model.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/utils/constant.dart';

import '../../../utils/storage.dart';

class NotificationController extends GetxController {
  var notifications = <NotificationModel>[].obs;
  var isLoading = false.obs;
  var isAcceptingOrder = false.obs;
  var isApprovingRestock = false.obs;
  var approvingRestockId = ''.obs;
  var rejectingRestockId = ''.obs;
  var unreadCount = 0.obs;
  
  var currentPage = 1.obs;
  var totalPages = 1.obs;
  var totalCount = 0.obs;
  var hasNextPage = false.obs;
  var hasPrevPage = false.obs;

  @override
  void onInit() {
    super.onInit();
    final storedToken = GetStorageData().getStorage(GetStorageData.authToken);
    if(storedToken != null){
      getNotifications();
    }
  }


  void getNotifications({int page = 1}) async {
    isLoading(true);
    Map<String, dynamic> queryParams = {
      ApiParams.page: page,
      ApiParams.limit: 10,
    };

    ApiClient().getRequest(
      url: ApiConstant.notificationsUrl,
      queryParams: queryParams,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          try {
            final response = NotificationResponseModel.fromJson(data as Map<String, dynamic>);

            notifications.clear();
            notifications.value = response.notifications;

            unreadCount.value = response.unreadCount;

            if (data['pagination'] != null) {
              Map<String, dynamic> paginationData = data['pagination'] as Map<String, dynamic>;
              currentPage.value = paginationData['current'] ?? page;
              totalPages.value = paginationData['pages'] ?? 1;
              totalCount.value = paginationData['total'] ?? response.unreadCount;
              
              hasNextPage.value = currentPage.value < totalPages.value;
              hasPrevPage.value = currentPage.value > 1;
            } else {
              currentPage.value = page;
              totalCount.value = response.unreadCount;
              int itemsPerPage = 10;
              totalPages.value = (totalCount.value / itemsPerPage).ceil();
              if (totalPages.value == 0) totalPages.value = 1;
              
              hasNextPage.value = currentPage.value < totalPages.value;
              hasPrevPage.value = currentPage.value > 1;
            }

          } catch (e) {
            isLoading(false);
            Constant().showCommonSnackBar(message: "$e", isError: true);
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
