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
    {'label': 'Pending', 'isHighlighted': false},
    {'label': 'Completed', 'isHighlighted': false},
    // {'label': 'Received', 'isHighlighted': false}, // Temporarily hidden
    // {'label': 'Confirmed', 'isHighlighted': false}, // Temporarily hidden
    {'label': 'Cancelled', 'isHighlighted': false},
  ];

  List<DeliveryHistoryModel> filterOrdersByStatus(List<DeliveryHistoryModel> allOrders) {
    List<DeliveryHistoryModel> filteredOrders = [];

    for (var deliveryHistory in allOrders) {
      String selectedStatus = '';

      switch (selectedFilterIndex.value) {
        case 0:
          selectedStatus = AppTexts.assigned;
          filterStatus = deliveryHistory.status.toLowerCase() == selectedStatus.toLowerCase();
          break;
        case 1:
          selectedStatus = AppTexts.pending;
          filterStatus = deliveryHistory.status.toLowerCase() == selectedStatus.toLowerCase();
          break;
        case 2:
          selectedStatus = AppTexts.completed;
          filterStatus = deliveryHistory.status.toLowerCase() == selectedStatus.toLowerCase();
          break;
        // case 3:
        //   selectedStatus = AppTexts.received;
        //   filterStatus = deliveryHistory.status.toLowerCase() == selectedStatus.toLowerCase();
        //   break;
        // case 4:
        //   selectedStatus = AppTexts.confirmed;
        //   filterStatus = deliveryHistory.status.toLowerCase() == selectedStatus.toLowerCase();
        //   break;
        case 3:
          selectedStatus = AppTexts.cancelled;
          filterStatus = deliveryHistory.status.toLowerCase() == selectedStatus.toLowerCase() || deliveryHistory.status.toLowerCase() == 'Canceled';
          break;
      }

      if (filterStatus) {
        filteredOrders.add(deliveryHistory);
      }
    }
    filteredOrders.sort((a, b) {
      try {
        DateTime dateTimeA;
        DateTime dateTimeB;
        try {
          dateTimeA = DateTime.parse('${a.date} ${a.time}');
        } catch (e) {
          try {
            final dateFormats = [
              'MMM dd, yyyy',
              'dd/MM/yyyy',
              'yyyy-MM-dd',
              'MM/dd/yyyy',
            ];
            
            dateTimeA = DateTime.now(); // fallback
            for (String format in dateFormats) {
              try {
                dateTimeA = DateFormat(format).parse(a.date);
                break;
              } catch (e) {
                continue;
              }
            }
            if (a.time.isNotEmpty) {
              final timeParts = a.time.split(':');
              if (timeParts.length >= 2) {
                dateTimeA = DateTime(
                  dateTimeA.year,
                  dateTimeA.month,
                  dateTimeA.day,
                  int.tryParse(timeParts[0]) ?? 0,
                  int.tryParse(timeParts[1]) ?? 0,
                );
              }
            }
          } catch (e) {
            dateTimeA = DateTime.now();
          }
        }
        try {
          dateTimeB = DateTime.parse('${b.date} ${b.time}');
        } catch (e) {
          try {
            final dateFormats = [
              'MMM dd, yyyy',
              'dd/MM/yyyy',
              'yyyy-MM-dd',
              'MM/dd/yyyy',
            ];
            
            dateTimeB = DateTime.now();
            for (String format in dateFormats) {
              try {
                dateTimeB = DateFormat(format).parse(b.date);
                break;
              } catch (e) {
                continue;
              }
            }
            
            if (b.time.isNotEmpty) {
              final timeParts = b.time.split(':');
              if (timeParts.length >= 2) {
                dateTimeB = DateTime(
                  dateTimeB.year,
                  dateTimeB.month,
                  dateTimeB.day,
                  int.tryParse(timeParts[0]) ?? 0,
                  int.tryParse(timeParts[1]) ?? 0,
                );
              }
            }
          } catch (e) {
            dateTimeB = DateTime.now();
          }
        }
        return dateTimeB.compareTo(dateTimeA);
      } catch (e) {
        String combinedA = '${a.date} ${a.time}';
        String combinedB = '${b.date} ${b.time}';
        return combinedB.compareTo(combinedA);
      }
    });
    
    return filteredOrders;
  }

  String getStatusText() {
    switch (selectedFilterIndex.value) {
      case 0:
        return AppTexts.assigned;
      case 1:
        return AppTexts.pending;
      case 2:
        return AppTexts.completed;
      // case 3:
      //   return AppTexts.received;
      // case 4:
      //   return AppTexts.confirmed;
      case 3:
        return AppTexts.canceled;
      default:
        return AppTexts.assigned;
    }
  }

  Color getStatusBgColor() {
    switch (selectedFilterIndex.value) {
      case 0:
        return AppColors.buttonColor.withOpacity(0.09);
      case 1:
        return const Color(0xffFFF5EA);
      case 2:
        return const Color(0xFFF2FDF6);
      // case 3:
      //   return AppColors.pinkMagenta.withOpacity(0.09);
      // case 4:
      //   return AppColors.alertRed.withOpacity(0.09);
      case 3:
        return AppColors.blue.withOpacity(0.09);
      default:
        return AppColors.lightXXGray;
    }
  }

  Color getStatusTextColor() {
    switch (selectedFilterIndex.value) {
      case 0:
        return AppColors.buttonColor;
      case 1:
        return AppColors.darkOrange;
      case 2:
        return AppColors.successGreen;
      // case 3:
      //   return AppColors.pinkMagenta;
      // case 4:
      //   return AppColors.alertRed;
      case 3:
        return AppColors.blue;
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
