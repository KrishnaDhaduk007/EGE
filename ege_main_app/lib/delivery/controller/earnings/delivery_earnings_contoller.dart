import 'package:ege_main_app/apiservice/api_client.dart';
import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/apiservice/api_listener.dart';
import 'package:ege_main_app/apiservice/api_params.dart';
import 'package:ege_main_app/delivery/model/earnings/delivery_earnings_model.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:get/get.dart';

class DEarningsController extends GetxController {
  var earningsData = Rxn<GetEarningsModel>();
  var isEarningsLoading = false.obs;

  void getEarningsData() {
    isEarningsLoading(true);

    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.deliveryEarningsUrl,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isEarningsLoading(false);

          earningsData.value = GetEarningsModel.fromJson(data);
        },
        onErrorCallback: (message, code) {
          isEarningsLoading(false);
          Constant().showCommonSnackBar(message: "Error: $message", isError: true);
        },
      ),
    );
  }
}
