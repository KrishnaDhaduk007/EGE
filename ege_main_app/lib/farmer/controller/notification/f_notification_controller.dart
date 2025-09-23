import 'package:ege_main_app/apiservice/api_client.dart';
import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/apiservice/api_listener.dart';
import 'package:ege_main_app/apiservice/api_params.dart';
import 'package:ege_main_app/farmer/models/f_notification_model.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/utils/constant.dart';

class NotificationController extends GetxController {
  var notifications = <NotificationModel>[].obs;
  var isLoading = false.obs;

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
            final map = data as Map<String, dynamic>;
            final list = (map["notifications"] ?? []) as List;

            notifications.value = list.map((e) => NotificationModel.fromJson(e)).toList();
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
  //   required String userId,
  //   required String type,
  //   required String message,
  // }) async {
  //   ApiClient().postRequest(
  //     url: ApiConstant.notificationsUrl,
  //     body: {
  //       "userId": userId,
  //       "type": type,
  //       "message": message,
  //     },
  //     listener: CommonApiResponseListener(
  //       successMessage: "Notification created successfully",
  //       onSuccessCallback: (data) {
  //         try {
  //           final map = data as Map<String, dynamic>;
  //           final notificationJson = map["notification"];
  //           if (notificationJson != null) {
  //             var newNotification =
  //             NotificationModel.fromJson(notificationJson);
  //             notifications.insert(0, newNotification);
  //           }
  //         } catch (e) {
  //           Constant().showCommonSnackBar(
  //             message: "Parsing error: $e",
  //             isError: true,
  //           );
  //         }
  //       },
  //       onErrorCallback: (message, statusCode) {
  //         Constant().showCommonSnackBar(
  //           message: message,
  //           isError: true,
  //         );
  //       },
  //     ),
  //   );
  // }
}
