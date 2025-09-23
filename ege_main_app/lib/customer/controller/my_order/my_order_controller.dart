import 'package:ege_main_app/customer/models/tep/web_my_order_item_model.dart';
import 'package:get/get.dart';

class MyOrderController extends GetxController {
  RxInt selectedFilterIndex = 0.obs;
  final List<Map<String, dynamic>> filters = [
    {
      'label': 'Waiting Payment',
      'isHighlighted': true,
    },
    {
      'label': 'In Progress',
      'isHighlighted': false,
    },
    {
      'label': 'Completed',
      'isHighlighted': false,
    },
    {
      'label': 'Canceled',
      'isHighlighted': false,
    },
    {
      'label': 'Return',
      'isHighlighted': false,
    },
  ];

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


  RxInt selectedIndex = 0.obs;
  RxInt selectedWishListOption = 0.obs;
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
