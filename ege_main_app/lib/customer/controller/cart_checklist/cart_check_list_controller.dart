import 'package:get/get.dart';

class CartCheckListController extends GetxController {
  RxMap<String, int> itemQuantities = <String, int>{}.obs;

  List<Map<String, dynamic>> items = [
    {'id': 'celery', 'name': 'Celery', 'price': 4.36, 'quantity_text': '1 kg'},
    {'id': 'tomato', 'name': 'Tomato', 'price': 3.50, 'quantity_text': '500g'},
    {'id': 'carrot', 'name': 'Carrot', 'price': 2.80, 'quantity_text': '1 kg'},
  ];

  @override
  void onInit() {
    super.onInit();
    // Initialize quantities in onInit
    for (var item in items) {
      itemQuantities[item['id']] = 0;
    }
  }

  void updateQuantity(String itemId, int newQuantity) {
    if (newQuantity >= 0) {
      itemQuantities[itemId] = newQuantity;
      // The RxMap will automatically notify listeners
    }
  }

  int get totalItems {
    return itemQuantities.values.fold(0, (sum, quantity) => sum + quantity);
  }

  double get totalPrice {
    double total = 0.0;
    for (var item in items) {
      String itemId = item['id'];
      int quantity = itemQuantities[itemId] ?? 0;
      total += (item['price'] as double) * quantity;
    }
    return total;
  }

  void addToFavorites(String itemId) {
    // Favorite logic
    print('Added to favorites: $itemId');
  }

  void removeItem(String itemId) {
    // Remove item logic
    items.removeWhere((item) => item['id'] == itemId);
    itemQuantities.remove(itemId);
  }


}
