import 'package:ege_main_app/customer/models/filter_option_model.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class WishListController extends GetxController {

  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();

  RxInt selectedSortIndex = 0.obs;

  final List<String> sortOptions = [
    "Eco-Friendly",
    "Organic",
    "Highest Price",
    "Lowest price",
    "Most Purchases"
  ];

  void updateSelectedSortIndex(int index) {
    selectedSortIndex.value = index;
  }

  final LayerLink layerLink = LayerLink();
  final GlobalKey filterKey = GlobalKey();
  OverlayEntry? overlayEntry;


  RxInt selectedIndex = 0.obs;
  RxBool isSortMenuVisible = false.obs;
  RxString selectedSortOption = 'Latest Saved'.obs;
  RxInt selectedWishListOption = 0.obs;

  RxList<Map<String, String>> products = <Map<String, String>>[
    {
      'image': 'assets/images/celery.png',
      'netWorkImage': 'https://media.istockphoto.com/id/450035867/photo/celery.jpg?s=612x612&w=0&k=20&c=98YJaCPO9vpVFg0dAzE5zHkbCTFHmKcyEP65xf4wzXg=',
      'name': 'Celery',
      'quantity': 'Quantity: 4 kg',
      'price': '\$72.40',
    },
    {
      'image': 'assets/images/broad_beans.png',
      'netWorkImage': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT9M1wLc4YpK-NZORC1lOksFIQeQZcEs6DUWw&s',
      'name': 'Broad Beans',
      'quantity': 'Quantity: 1 kg',
      'price': '\$4.36',
    },
    {
      'image': 'assets/images/courgettes.png',
      'netWorkImage': 'https://media.istockphoto.com/id/450035867/photo/celery.jpg?s=612x612&w=0&k=20&c=98YJaCPO9vpVFg0dAzE5zHkbCTFHmKcyEP65xf4wzXg=',
      'name': 'Courgettes',
      'quantity': 'Quantity: 2 kg',
      'price': '\$20.21',
    },
  ].obs;
  var isCheckoutTapped = false.obs;

  final TextEditingController promoCodeController = TextEditingController();


  final List<String> filters = [
    "All Wishlist",
    "Sort by",
    "Categories",
    "Discount",
  ];

  RxList<String> filterOptions = [
    "Latest Saved",
    "Most Reviews",
    "Highest Price",
    "Lowest Price",
    "Most Purchases",
  ].obs;

  RxList<int> quantities = <int>[1, 1, 1].obs;

  void increment(int index) {
    quantities[index]++;
  }

  void decrement(int index) {
    if (quantities[index] > 1) {
      quantities[index]--;
    }
  }

  RxList<bool> favorites = <bool>[false, false, false].obs;

  void toggleFavorite(int index) {
    favorites[index] = !favorites[index];
  }

  RxString selectedSort = 'Latest Saved'.obs;
  RxString selectedCategory = 'Cashback'.obs;
  RxString selectedDiscount = 'Free Shipping'.obs;
  RxString selectedFilter = ''.obs;

  List<String> discountOptions = [
    'Cashback',
    'Free Shipping',
    'Discounts',
    'Wholesale Price',
  ];

  List<FilterOption> categoryOptions = [
    FilterOption(
      title: 'Cashback',
      subtitle: 'Get change to pay for shopping.',
      image: "receipt_tax.svg",
    ),
    FilterOption(
      title: 'Free Shipping',
      subtitle: 'Enjoy special marked shop shipping discounts.',
      image: "delivered.svg",
    ),
    FilterOption(
      title: 'Discounts',
      subtitle: 'Anything can be cheaper with a discount.',
      image: "ticket-discount.svg",
    ),
    FilterOption(
      title: 'Wholesale Price',
      subtitle: 'Buy a lot cheaper, various shipping available.',
      image: "promotion.svg",
    ),
  ];
}
