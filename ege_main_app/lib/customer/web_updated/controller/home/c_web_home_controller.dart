import 'package:get/get.dart';

class CWebHomeController extends GetxController {
  var isDropdownOpen = false.obs;
  var cartCount = 2.obs;
  var notificationCount = 5.obs;
  var selectedNavItemsIndex = 0.obs;
  final products = <Map<String, String>>[].obs;
  final favorites = <String>{}.obs;
  bool isFavorite(String name) => favorites.contains(name);

  var selectRecommendationsIndex = 0.obs;

  final List<String> deliveryHeaderList = ["Product Recommendations", "Special Today", "Best Sellers in June"];

  void selectItem(int index) {
    selectRecommendationsIndex.value = index;
  }


  void toggleFavorite(String name) {
    if (favorites.contains(name)) {
      favorites.remove(name);
    } else {
      favorites.add(name);
    }
  }
  final List<String> navItems = [
    'Home',
    'Store',
    'Seasonal',
    'Subscription',
    'FAQs',
    'Contact',
  ];

  @override
  void onInit() {
    super.onInit();
    loadProducts();
  }

  void toggleDropdown() {
    isDropdownOpen.value = !isDropdownOpen.value;
  }

  void changeNavIndex(int index) {
    selectedNavItemsIndex.value = index;
  }

  void increaseCart() {
    cartCount.value++;
  }

  void increaseNotification() {
    notificationCount.value++;
  }

  void loadProducts() {
    products.value = [
      {
        "name": "Tomato",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹48",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Carrots",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹120",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Celery",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹170",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Curry leaves",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹122",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Indian Marrow",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹199",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Fennel",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹199",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Curry leaves",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹199",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Indian Marrow",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹199",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Fennel",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹199",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Ginger",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹199",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Tomato",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹199",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Carrots",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹199",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Celery",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹199",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
    ];
  }
}
