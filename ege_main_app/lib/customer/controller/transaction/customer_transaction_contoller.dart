import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/customer/models/transaction/payment_history_model.dart';
import 'package:ege_main_app/utils/constant.dart';

class CustomerTransactionController extends GetxController {
  RxList<PaymentData> transactions = <PaymentData>[].obs;
  RxBool isHistoryLoading = false.obs;
  RxInt currentPage = 1.obs;
  RxInt totalPages = 1.obs;
  RxInt totalCount = 0.obs;
  RxBool hasNextPage = false.obs;
  RxBool hasPrevPage = false.obs;
  RxDouble totalSuccessAmount = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    getPaymentHistory();
  }

  Map<String, List<dynamic>> getTransactionsByDate() {
    Map<String, List<dynamic>> groupedTransactions = {};
    
    for (var transaction in transactions) {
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

            totalSuccessAmount.value = data['totalSuccessAmount']?.toDouble() ?? 0.0;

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

  int getFilteredTransactionCount() {
    return transactions.length;
  }

  String getDisplayStatus(String? status) {
    if (status == null) return '-';
    if (status.toLowerCase() == ApiParams.succeeded) return ApiParams.completedCap;
    if (status.toLowerCase() == 'failed') return AppTexts.canceled;
    return status[0].toUpperCase() + status.substring(1);
  }

  Color getStatusColor(String? status) {
    final lowerStatus = status?.toLowerCase() ?? '';
    switch (lowerStatus) {
      case 'succeeded':
      case 'completed':
        return AppColors.successGreen;
      case 'failed':
      case 'cancelled':
        return AppColors.errorOrangeRed;
      case 'pending':
      case 'pending':
        return AppColors.yellowAmber;
      case 'processing':
      case 'processing':
        return AppColors.blue;
      case 'refunded':
      case 'refunded':
        return AppColors.closeColor;
      default:
        return AppColors.buttonColor;
    }
  }

}