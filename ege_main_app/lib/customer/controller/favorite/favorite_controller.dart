import 'package:ege_main_app/utils/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavoriteController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();

  RxInt selectedFilterIndex = 0.obs;
  RxBool productListCheck = false.obs;

  final List<Map<String, dynamic>> filters = [
    {
      'label': 'All Wishlist',
      'icon': null,
      'isHighlighted': true,
    },
    {
      'label': 'Sort by',
      'icon': Icons.keyboard_arrow_down,
      'isHighlighted': false,
    },
    // {
    //   'label': 'Categories',
    //   'icon': Icons.keyboard_arrow_down,
    //   'isHighlighted': false,
    // },
    // {
    //   'label': 'Discount',
    //   'icon': Icons.keyboard_arrow_down,
    //   'isHighlighted': false,
    // },
  ];

  String selectedSortOption = AppTexts.ecoFriendly;

  // final List<String> sortOptions = ['Eco-Friendly', 'Organic', 'Highest Price', 'Lowest price', 'Most Purchases',];
  final List<String> sortOptions = [AppTexts.ecoFriendly, AppTexts.organic, AppTexts.highestPrice, AppTexts.lowestPrice, AppTexts.mostPurchases];
}
