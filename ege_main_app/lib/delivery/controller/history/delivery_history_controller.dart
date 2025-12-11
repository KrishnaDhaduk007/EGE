import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/delivery/model/history/delivery_history_model.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:get/get.dart';

class HistoryController extends GetxController {
  var deliveryHistory = <DeliveryHistoryModel>[].obs;
  var isHistoryLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getDeliveryHistory();
  }

  void getDeliveryHistory() {
    isHistoryLoading(true);

    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.deliveryHistoryUrl,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isHistoryLoading(false);

          if (data["deliveryHistory"] != null && data["deliveryHistory"] is List) {
            GetDeliveryHistoryModel historyModel = GetDeliveryHistoryModel.fromJson(data);
            deliveryHistory.value = historyModel.deliveryHistory;
          } else {
            deliveryHistory.clear();
          }
        },
        onErrorCallback: (message, code) {
          isHistoryLoading(false);
          Constant().showCommonSnackBar(message: "Error: $message", isError: true);
        },
      ),
    );
  }
}
