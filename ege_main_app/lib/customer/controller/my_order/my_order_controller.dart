import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/customer/models/tep/web_my_order_item_model.dart';
import 'package:ege_main_app/delivery/model/delivery_order/order_detail_model.dart';
import 'package:ege_main_app/delivery/model/history/delivery_history_model.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class MyOrderController extends GetxController {
  RxInt selectedFilterIndex = 0.obs;
  bool filterStatus = false;

  var orderDetailList = Rx<OrderDetailModel?>(null);
  var isOrderDetailLoading = false.obs;

  void getOrderByIdDetails({required String orderId}) {
    isOrderDetailLoading(true);
    orderDetailList.value = null;

    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.getOrderByIdUrl(orderId),
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isOrderDetailLoading(false);
          orderDetailList.value = OrderDetailModel.fromJson(data);
        },
        onErrorCallback: (message, code) {
          isOrderDetailLoading(false);
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  final List<Map<String, dynamic>> filters = [
    {'label': 'Assigned ', 'isHighlighted': true},
    // {'label': 'Pending', 'isHighlighted': false},
    {'label': 'Completed', 'isHighlighted': false},
    // {'label': 'Received', 'isHighlighted': false}, // Temporarily hidden
    // {'label': 'Confirmed', 'isHighlighted': false}, // Temporarily hidden
    {'label': 'Cancelled', 'isHighlighted': false},
  ];

  List<DeliveryHistoryModel> filterOrdersByStatus(List<DeliveryHistoryModel> allOrders) {
    List<DeliveryHistoryModel> filteredOrders = [];

    for (var deliveryHistory in allOrders) {
      switch (selectedFilterIndex.value) {
        case 0:
          filterStatus = deliveryHistory.status.toLowerCase() == AppTexts.assigned.toLowerCase();
          break;
        // case 1:
        //   filterStatus = deliveryHistory.status.toLowerCase() == AppTexts.pending.toLowerCase();
        //   break;
        case 1:
          filterStatus = deliveryHistory.status.toLowerCase() == AppTexts.completed.toLowerCase();
          break;
        case 2:
          filterStatus = deliveryHistory.status.toLowerCase() == AppTexts.cancelled.toLowerCase() ||
              deliveryHistory.status.toLowerCase() == 'canceled';
          break;
        default:
          filterStatus = false;
      }

      if (filterStatus) {
        filteredOrders.add(deliveryHistory);
      }
    }
    filteredOrders.sort((a, b) {
      DateTime parseDateTime(String date, String time) {
        DateTime? parsedDate;

        final dateFormats = [
          'd MMM yyyy',
          'dd MMM yyyy',
          'MMM dd, yyyy',
          'dd/MM/yyyy',
          'yyyy-MM-dd',
          'MM/dd/yyyy',
        ];

        for (String format in dateFormats) {
          try {
            parsedDate = DateFormat(format).parse(date.trim());
            break;
          } catch (_) {}
        }

        if (parsedDate == null) return DateTime(0);

        if (time.isNotEmpty) {
          try {
            final parsedTime = DateFormat('hh:mm a').parse(time.trim().toUpperCase());
            return DateTime(
              parsedDate.year,
              parsedDate.month,
              parsedDate.day,
              parsedTime.hour,
              parsedTime.minute,
            );
          } catch (_) {
            try {
              final isPm = time.toLowerCase().contains('pm');
              final isAm = time.toLowerCase().contains('am');
              final cleanTime = time.toLowerCase().replaceAll('pm', '').replaceAll('am', '').trim();
              final timeParts = cleanTime.split(':');
              if (timeParts.length >= 2) {
                int hour = int.tryParse(timeParts[0]) ?? 0;
                int minute = int.tryParse(timeParts[1]) ?? 0;
                if (isPm && hour != 12) hour += 12;
                if (isAm && hour == 12) hour = 0;
                return DateTime(
                  parsedDate.year,
                  parsedDate.month,
                  parsedDate.day,
                  hour,
                  minute,
                );
              }
            } catch (_) {}
          }
        }

        return parsedDate;
      }

      final dateTimeA = parseDateTime(a.date, a.time);
      final dateTimeB = parseDateTime(b.date, b.time);
      final dateOnlyA = DateTime(dateTimeA.year, dateTimeA.month, dateTimeA.day);
      final dateOnlyB = DateTime(dateTimeB.year, dateTimeB.month, dateTimeB.day);

      int dateCompare = dateOnlyB.compareTo(dateOnlyA);

      if (dateCompare != 0) {
        return dateCompare;
      }
      return dateTimeB.compareTo(dateTimeA);
    });
    return filteredOrders;
  }

  String getStatusText() {
    switch (selectedFilterIndex.value) {
      case 0:
        return AppTexts.assigned;
      case 1:
        return AppTexts.completed;
      case 2:
        return AppTexts.canceled;
      // case 3:
      //   return AppTexts.received;
      // case 4:
      //   return AppTexts.confirmed;
      // case 3:
      //   return AppTexts.canceled;
      default:
        return AppTexts.assigned;
    }
  }

  Color getStatusBgColor() {
    switch (selectedFilterIndex.value) {
      case 0:
        return AppColors.buttonColor.withOpacity(0.09);
      case 1:
        return const Color(0xFFF2FDF6);
      case 2:
        return  AppColors.alertRed.withOpacity(0.09);
      // case 3:
      //   return AppColors.pinkMagenta.withOpacity(0.09);
      // case 4:
      //   return AppColors.alertRed.withOpacity(0.09);
      // case 3:
      //   return AppColors.blue.withOpacity(0.09);
      default:
        return AppColors.lightXXGray;
    }
  }

  Color getStatusTextColor() {
    switch (selectedFilterIndex.value) {
      case 0:
        return AppColors.buttonColor;
      case 1:
        return AppColors.successGreen;
      case 2:
        return AppColors.alertRed;
      // case 3:
      //   return AppColors.pinkMagenta;
      // case 4:
      //   return AppColors.alertRed;
      // case 3:
      //   return AppColors.blue;
      default:
        return Colors.green;
    }
  }

  final List<OrderItem> orders = [
    OrderItem(
      id: '1',
      storeName: 'EGE Warehouse',
      productName: 'Mushrooms',
      quantity: '1 kg',
      price: 48.56,
      imageUrl: 'assets/mushrooms.jpg',
      status: 'Add Review',
    ),
    OrderItem(
      id: '2',
      storeName: 'EGE Warehouse',
      productName: 'Sweet corn',
      quantity: '2 kg',
      price: 12.89,
      imageUrl: 'assets/corn.jpg',
      status: 'Buy Again',
    ),
    OrderItem(
      id: '1',
      storeName: 'EGE Warehouse',
      productName: 'Mushrooms',
      quantity: '1 kg',
      price: 48.56,
      imageUrl: 'assets/mushrooms.jpg',
      status: 'Add Review',
    ),
    OrderItem(
      id: '2',
      storeName: 'EGE Warehouse',
      productName: 'Sweet corn',
      quantity: '2 kg',
      price: 12.89,
      imageUrl: 'assets/corn.jpg',
      status: 'Buy Again',
    ),
    OrderItem(
      id: '1',
      storeName: 'EGE Warehouse',
      productName: 'Mushrooms',
      quantity: '1 kg',
      price: 48.56,
      imageUrl: 'assets/mushrooms.jpg',
      status: 'Add Review',
    ),
    OrderItem(
      id: '2',
      storeName: 'EGE Warehouse',
      productName: 'Sweet corn',
      quantity: '2 kg',
      price: 12.89,
      imageUrl: 'assets/corn.jpg',
      status: 'Buy Again',
    ),
  ];

  final List<WebMyOrderItemModel> webMyOrdersList = [
    WebMyOrderItemModel(
      productName: 'Mushrooms',
      quantity: '1 kg',
      price: 48.56,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-K2Qe5N26HdG0jQWBEHxZYETyuxdBDUfhzA&s',
      status: 'In Progress',
      orderName: 'EGE Warehouse',
    ),
    WebMyOrderItemModel(
      productName: 'Spinach',
      quantity: '500 gm',
      price: 8.50,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-K2Qe5N26HdG0jQWBEHxZYETyuxdBDUfhzA&s',
      status: 'In Progress',
      orderName: 'Green Veggies Co.',
    ),
    WebMyOrderItemModel(
      productName: 'Bell Peppers',
      quantity: '2 kg',
      price: 35.00,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-K2Qe5N26HdG0jQWBEHxZYETyuxdBDUfhzA&s',
      status: 'In Progress',
      orderName: 'Organic Cart',
    ),

    // Completed
    WebMyOrderItemModel(
      productName: 'Sweet corn',
      quantity: '2 kg',
      price: 12.89,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-K2Qe5N26HdG0jQWBEHxZYETyuxdBDUfhzA&s',
      status: 'Completed',
      orderName: 'EGE Warehouse',
    ),
    WebMyOrderItemModel(
      productName: 'Broccoli',
      quantity: '1 kg',
      price: 30.00,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-K2Qe5N26HdG0jQWBEHxZYETyuxdBDUfhzA&s',
      status: 'Completed',
      orderName: 'EGE Warehouse',
    ),
    WebMyOrderItemModel(
      productName: 'Cucumber',
      quantity: '1.5 kg',
      price: 10.25,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-K2Qe5N26HdG0jQWBEHxZYETyuxdBDUfhzA&s',
      status: 'Completed',
      orderName: 'Farm Basket',
    ),

    // Waiting Payment
    WebMyOrderItemModel(
      productName: 'Carrots',
      quantity: '1.5 kg',
      price: 22.75,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-K2Qe5N26HdG0jQWBEHxZYETyuxdBDUfhzA&s',
      status: 'Waiting Payment',
      orderName: 'Organic Cart',
    ),
    WebMyOrderItemModel(
      productName: 'Pumpkin',
      quantity: '1 piece',
      price: 15.00,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-K2Qe5N26HdG0jQWBEHxZYETyuxdBDUfhzA&s',
      status: 'Waiting Payment',
      orderName: 'EGE Warehouse',
    ),

    // Canceled
    WebMyOrderItemModel(
      productName: 'Tomatoes',
      quantity: '3 kg',
      price: 18.20,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-K2Qe5N26HdG0jQWBEHxZYETyuxdBDUfhzA&s',
      status: 'Canceled',
      orderName: 'Fresh Farm',
    ),
    WebMyOrderItemModel(
      productName: 'Zucchini',
      quantity: '2 kg',
      price: 27.90,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-K2Qe5N26HdG0jQWBEHxZYETyuxdBDUfhzA&s',
      status: 'Canceled',
      orderName: 'Green Basket',
    ),
  ];
}

class OrderItem {
  final String id;
  final String storeName;
  final String productName;
  final String quantity;
  final double price;
  final String imageUrl;
  final String status;

  OrderItem({
    required this.id,
    required this.storeName,
    required this.productName,
    required this.quantity,
    required this.price,
    required this.imageUrl,
    required this.status,
  });
}
