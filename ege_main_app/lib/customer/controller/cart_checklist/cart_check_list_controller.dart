import 'package:get/get.dart';

class CartCheckListController extends GetxController {
  RxMap<String, int> itemQuantities = <String, int>{}.obs;
  RxBool rxValue = false.obs;

  List<Map<String, dynamic>> items = [
    {'id': 'celery', 'name': 'Celery', 'price': 4.36, 'quantity_text': '1 kg'},
    {'id': 'tomato', 'name': 'Tomato', 'price': 3.50, 'quantity_text': '500g'},
    {'id': 'carrot', 'name': 'Carrot', 'price': 2.80, 'quantity_text': '1 kg'},
  ];

  @override
  void onInit() {
    super.onInit();
  }

}
