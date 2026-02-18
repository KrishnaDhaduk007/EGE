import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/customer/models/invoice/invoice_model.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:get/get.dart';


class InvoiceController extends GetxController {
  
  RxBool isInvoiceLoading = false.obs;
  Rx<InvoiceModel?> getInvoiceList = Rx<InvoiceModel?>(null);

  void getInvoiceData({required String orderId}) {
    isInvoiceLoading(true);
    getInvoiceList.value = null;

    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.invoiceUrl(orderId),
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          if (data['success'] == true && data['invoice'] != null) {
            getInvoiceList.value = InvoiceModel.fromJson(data['invoice']);
          }
          isInvoiceLoading(false);
        },
        onErrorCallback: (error, code) {
          Constant().showCommonSnackBar(message: error, isError: true);
          isInvoiceLoading(false);
        },
      ),
    );
  }
}
