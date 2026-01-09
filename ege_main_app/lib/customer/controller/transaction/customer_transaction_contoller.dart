import 'package:ege_main_app/utils/app_texts.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/customer/models/transaction/payment_history_model.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:intl/intl.dart';

class CustomerTransactionController extends GetxController {
  RxList<PaymentData> transactions = <PaymentData>[].obs;
  RxBool isHistoryLoading = false.obs;
  RxInt currentPage = 1.obs;
  RxInt totalPages = 1.obs;
  RxInt totalCount = 0.obs;
  RxBool hasNextPage = false.obs;
  RxBool hasPrevPage = false.obs;

  @override
  void onInit() {
    super.onInit();
    getPaymentHistory();
  }

  Map<String, List<dynamic>> getTransactionsByDate() {
    Map<String, List<dynamic>> groupedTransactions = {};
    
    // Filter only succeeded and failed transactions
    List<dynamic> filteredTransactions = transactions.where((transaction) => 
      transaction.paymentStatus == AppTexts.succeeded || 
      transaction.paymentStatus == 'failed' ||
      transaction.paymentStatus == 'Failed'
    ).toList();

    for (var transaction in filteredTransactions) {
      String createdAt = getDateFormatting(transaction.createdAt);
      if (!groupedTransactions.containsKey(createdAt)) {
        groupedTransactions[createdAt] = [];
      }
      groupedTransactions[createdAt]!.add(transaction);
    }

    return groupedTransactions;
  }


  void getPaymentHistory({int page = 1}) {
    isHistoryLoading(true);

    Map<String, dynamic> queryParams = {
      'page': page,
      'limit': 10,
    };

    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.paymentHistoryUrl,
      queryParams: queryParams,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          transactions.clear();

          if (data['success'] == true && data['data'] != null) {
            List<dynamic> dataList = data['data'] as List<dynamic>;
            List<PaymentData> paymentDataList = dataList
                .map((item) => PaymentData.fromJson(item as Map<String, dynamic>))
                .toList();
            
            transactions.addAll(paymentDataList);

            Map<String, dynamic>? paginationData = data['pagination'] as Map<String, dynamic>?;
            currentPage.value = paginationData?['currentPage'] ?? 1;
            totalPages.value = paginationData?['totalPages'] ?? 1;
            totalCount.value = paginationData?['totalCount'] ?? 0;
            hasNextPage.value = paginationData?['hasNextPage'] ?? false;
            hasPrevPage.value = paginationData?['hasPrevPage'] ?? false;

          }
          isHistoryLoading(false);
        },
        onErrorCallback: (error, code) {
          isHistoryLoading(false);
          Constant().showCommonSnackBar(message: error, isError: true);
        },
      ),
    );
  }

  double getTotalSpend() {
    double total = 0.0;
    for (var transaction in transactions) {
      if (transaction.paymentStatus == AppTexts.succeeded && transaction.amount != null) {
        total += transaction.amount!.toDouble();
      }
    }
    return total;
  }

  // Get count of only succeeded and failed transactions
  int getFilteredTransactionCount() {
    return transactions.where((transaction) => 
      transaction.paymentStatus == AppTexts.succeeded || 
      transaction.paymentStatus == 'failed' ||
      transaction.paymentStatus == 'Failed'
    ).length;
  }

}