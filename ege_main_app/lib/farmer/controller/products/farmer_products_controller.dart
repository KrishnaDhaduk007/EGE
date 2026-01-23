// import 'dart:io';
//
// import 'package:ege_main_app/farmer/screen/products/farmer_products_screen.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:get/get.dart';
//
// import '../../../customer/api_service/api_client.dart';
// import '../../../customer/api_service/api_const.dart';
// import '../../../customer/api_service/api_listener.dart';
// import '../../../customer/models/home/get_all_product_model.dart';
// // final List<ProductModelTemp> products = [
// //   ProductModelTemp(
// //     name: 'Sweet Corn',
// //     sku: 'S-32',
// //     image: 'assets/corn.jpg',
// //   ),
// //   ProductModelTemp(
// //       name: 'Turnips',
// //       sku: 'T-76',
// //       image: 'assets/turnips.jpg',
// //       isBestSelling: true),
// //   ProductModelTemp(
// //       name: 'Tomatoes',
// //       sku: 'T-23',
// //       image: 'assets/tomatoes.jpg',
// //       isCollectedToday: true),
// //   ProductModelTemp(
// //       name: 'Watercress', sku: 'W-89', image: 'assets/watercress.jpg'),
// //   ProductModelTemp(
// //       name: 'Pumpkins',
// //       sku: 'P-11',
// //       image: 'assets/pumpkins.jpg',
// //       isBestSelling: true),
// //   ProductModelTemp(
// //       name: 'Capsicums',
// //       sku: 'C-76',
// //       image: 'assets/capsicum.jpg',
// //       isCollectedToday: true),
// //   ProductModelTemp(
// //       name: 'Mushrooms',
// //       sku: 'M-69',
// //       image: 'assets/mushrooms.jpg',
// //       isBestSelling: true),
// //   ProductModelTemp(
// //       name: 'Potatoes', sku: 'P-15', image: 'assets/potatoes.jpg'),
// // ];
// class ProductsController extends GetxController {
//   final List<String> productsItems = ['All products', 'Fruits', 'Vegetables',];
//   RxString selectedValue = 'All products'.obs;
//
//   final List<String> defaultItem = ['Apple', 'Banana', 'Mango', 'Orange',];
//   String? selectedDefaultItem;
//   final TextEditingController searchController = TextEditingController();
//
//   RxMap<String, int> itemQuantities = <String, int>{}.obs;
//
//   void updateQuantity(String itemId, int newQuantity) {
//     if (newQuantity >= 0) {
//       itemQuantities[itemId] = newQuantity;
//     }
//   }
//
//   RxBool isSaveEnabled = false.obs;
//
//   void validateForm({
//     required String categoryId,
//     required File? image,
//   }) {
//     final isValid = productNameCtrl.text.trim().isNotEmpty &&
//         kgCtrl.text.trim().isNotEmpty &&
//         seasonalCapacityCtrl.text.trim().isNotEmpty &&
//         carrotsCtrl.text.trim().isNotEmpty &&
//         descriptionController.text.trim().isNotEmpty &&
//         categoryId.isNotEmpty &&
//         image != null;
//
//     isSaveEnabled.value = isValid;
//   }
//
//
//   final TextEditingController productNameCtrl = TextEditingController();
//   final TextEditingController kgCtrl = TextEditingController();
//   final TextEditingController seasonalCapacityCtrl = TextEditingController();
//   final TextEditingController carrotsCtrl = TextEditingController();
//
//   final TextEditingController descriptionController = TextEditingController();
//   final int maxLength = 2000;
//
//   /// N. 05/25
//   RxBool isProductLoading = false.obs;
//   RxList<ProductModel> productList = <ProductModel>[].obs;
//   RxList<ProductModel> allProductList = <ProductModel>[].obs;
//   Rxn<ProductModel> getIdByProductData = Rxn<ProductModel>();
//   RxString searchText = ''.obs;
//
//   void filterProductsByCategory(String? categoryName) {
//     if (categoryName == null || categoryName == 'All products') {
//       productList.value = allProductList;
//     } else {
//       productList.value = allProductList.where((product) {
//         final category = product.category?.name?.toLowerCase() ?? '';
//         return category.contains(categoryName.toLowerCase());
//       }).toList();
//     }
//   }
//
//   @override
//   void onInit() {
//     super.onInit();
//     getALLProductList();
//   }
//
//   void onSearchChanged(String query) {
//     query = query.toLowerCase();
//
//     if (query.isEmpty) {
//       productList.value = allProductList;
//     } else {
//       productList.value = allProductList.where((product) {
//         final name = product.name?.toLowerCase() ?? '';
//         // final variant = product.variant?.toLowerCase() ?? '';
//         return name.contains(query);
//         // return name.contains(query) || variant.contains(query);
//       }).toList();
//     }
//   }
//
//   void getALLProductList() {
//     isProductLoading(true);
//     ApiClient().getRequest(
//       url: ApiConstant.productsUrl,
//       listener: CommonApiResponseListener(
//         onSuccessCallback: (data) {
//           allProductList.value = (data as List)
//               .map((element) => ProductModel.fromJson(element))
//               .toList();
//
//           productList.value = allProductList;
//           isProductLoading(false);
//         },
//         onErrorCallback: (code, message) {
//           isProductLoading(false);
//         },
//       ),
//     );
//   }
//
//   void getProductById(String productId) {
//     isProductLoading(true);
//     ApiClient().getRequest(
//       url: '${ApiConstant.productsUrl}/$productId',
//       listener: CommonApiResponseListener(
//         onSuccessCallback: (data) {
//           if (data is Map<String, dynamic>) {
//             getIdByProductData.value = ProductModel.fromJson(data);
//           } else {
//             print('Unexpected data format');
//           }
//           isProductLoading(false);
//         },
//         onErrorCallback: (code, message) {
//           isProductLoading(false);
//         },
//       ),
//     );
//   }
//
//   void addProductData({
//     required String imagePath,
//     required Map<String, dynamic> fields,
//   }) async {
//     isProductLoading(true);
//
//     final multipartFile = await ApiClient().createMultipartFile(imagePath);
//
//     ApiClient().postMultipartRequest(
//       url: ApiConstant.productsUrl,
//       fields: fields,
//       files: [multipartFile],
//       listener: CommonApiResponseListener(
//         onSuccessCallback: (data) {
//           print("Product created successfully: $data");
//           getALLProductList();
//           isProductLoading(false);
//           Get.to(() => ProductsScreen());
//         },
//         successMessage: "Product created successfully",
//         onErrorCallback: (code, message) {
//           print("Failed to create product: $message");
//           isProductLoading(false);
//         },
//       ),
//     );
//   }
//
//   /// add product api call
//   // productsController.createProduct(
//   // imagePath: '/path/to/images.jpg', // Example: from FilePicker
//   // fields: {
//   // 'name': 'Organic Red Onion',
//   // 'total_stock_kg': '500',
//   // 'reserved_kg': '80',
//   // 'price_per_kg': '15',
//   // 'description': 'Fresh, organically grown red onions with intense flavor',
//   // 'category': '684ebb1be348055f616dcdf7',
//   // 'status': 'Available',
//   // 'source_location': 'Nashik, Maharashtra',
//   // 'carbon_footprint': jsonEncode({
//   // "rating": 4,
//   // "tag": "Moderate Emissions"
//   // }),
//   // 'nutrition_info': jsonEncode({
//   // "calories": 40,
//   // "fiber": "1.7g"
//   // }),
//   // },
//   // );
//
//   void deleteProductData({
//     required String productId,
//     required Map<String, dynamic> bodyData,
//   }) {
//     isProductLoading(true);
//
//     ApiClient().deleteRequestWithBody(
//       url: '${ApiConstant.productsUrl}/$productId',
//       body: bodyData,
//       listener: CommonApiResponseListener(
//         onSuccessCallback: (data) {
//           print("Product deleted successfully: $data");
//           getALLProductList();
//           isProductLoading(false);
//         },
//         onErrorCallback: (code, message) {
//           print("Failed to delete product: $message");
//           isProductLoading(false);
//         },
//       ),
//     );
//   }
//
//   /// delete product api call
//   // controller.deleteProductData(
//   // productId: '6835e8778ff1cbf7486a5a2a',
//   // bodyData: {
//   // "name": "Mango",
//   // "total_stock_kg": "500",
//   // "reserved_kg": "80",
//   // "price_per_kg": "15",
//   // "description": "Sweet, juicy tropical fruit",
//   // // If you also want to send image, you may send its name or path if backend supports
//   // "image": "images.jpg"
//   // },
//   // );
//
//   void updateProductData({
//     required String productId,
//     required String imagePath,
//     required Map<String, dynamic> fields,
//   }) async {
//     isProductLoading(true);
//
//     try {
//       final multipartFile = await ApiClient().createMultipartFile(imagePath);
//
//       ApiClient().putMultipartRequest(
//         url: '${ApiConstant.productsUrl}/$productId',
//         fields: fields,
//         files: [multipartFile],
//         listener: CommonApiResponseListener(
//           onSuccessCallback: (data) {
//             isProductLoading(false);
//             print('Product updated successfully: $data');
//             getALLProductList();
//           },
//           onErrorCallback: (code, message) {
//             isProductLoading(false);
//             print('Failed to update product: $message');
//           },
//         ),
//       );
//     } catch (e) {
//       isProductLoading(false);
//       print('Error creating multipart file: $e');
//     }
//   }
//
//   /// update product api call
//   // final Map<String, dynamic> productFields = {
//   //   "name": productNameCtrl.text,
//   //   "total_stock_kg": kgCtrl.text,
//   //   "reserved_kg": seasonalCapacityCtrl.text,
//   //   "sold_kg": carrotsCtrl.text,
//   //   "price_per_kg": "25",
//   //   "description": controller.text,
//   //   "status": "Available",
//   //   "category": "683739747a1e5fbf43f6d159",
//   //   "source_location": "Nashik",
//   //   "carbon_footprint": jsonEncode({
//   //     "rating": 4,
//   //     "tag": "Moderate Emissions",
//   //   }),
// //   "nutrition_info": jsonEncode({
// //   "energy_kj": 160,
// //   "protein_g": 1.1,
// //   "carbohydrate_g": 9.3,
// //   "sugars_g": 4.2,
// //   "dietary_fiber_g": 1.7,
// //   "sodium_mg": 4,
// //   "serving_size_g": 100,
// // }),
//   // };
//   // productsController.updateProductData(
//   // productId: "683f17a5a50053b9e76ac135",
//   // imagePath: selectedImagePath,
//   // fields: productFields,
//   // );
// }
import 'dart:io';

import 'package:ege_main_app/farmer/controller/order/farmer_admin_orders_model.dart';
import 'package:ege_main_app/farmer/models/products/farmer_product_model.dart';
import 'package:ege_main_app/farmer/screen/products/farmer_products_screen.dart';
import 'package:ege_main_app/model/pagination/pagination_model.dart';
import 'package:ege_main_app/services/firebase_service.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:intl/intl.dart';
import '../../../customer/models/home/get_all_product_model.dart';
// final List<ProductModelTemp> products = [
//   ProductModelTemp(
//     name: 'Sweet Corn',
//     sku: 'S-32',
//     image: 'assets/corn.jpg',
//   ),
//   ProductModelTemp(
//       name: 'Turnips',
//       sku: 'T-76',
//       image: 'assets/turnips.jpg',
//       isBestSelling: true),
//   ProductModelTemp(
//       name: 'Tomatoes',
//       sku: 'T-23',
//       image: 'assets/tomatoes.jpg',
//       isCollectedToday: true),
//   ProductModelTemp(
//       name: 'Watercress', sku: 'W-89', image: 'assets/watercress.jpg'),
//   ProductModelTemp(
//       name: 'Pumpkins',
//       sku: 'P-11',
//       image: 'assets/pumpkins.jpg',
//       isBestSelling: true),
//   ProductModelTemp(
//       name: 'Capsicums',
//       sku: 'C-76',
//       image: 'assets/capsicum.jpg',
//       isCollectedToday: true),
//   ProductModelTemp(
//       name: 'Mushrooms',
//       sku: 'M-69',
//       image: 'assets/mushrooms.jpg',
//       isBestSelling: true),
//   ProductModelTemp(
//       name: 'Potatoes', sku: 'P-15', image: 'assets/potatoes.jpg'),
// ];
class ProductsController1 extends GetxController {
  final List<String> productsItems = ['All products', 'Fruit', 'Vegetable', 'Grains', 'Dairy Products',];
  RxString selectedValue = 'All products'.obs;

  final List<String> defaultItem = ['Default', 'Low to High', 'High to Low'];
  RxString selectedDefaultItem = 'Default'.obs;
  final TextEditingController searchController = TextEditingController();
  RxMap<String, int> itemQuantities = <String, int>{}.obs;

  void sortProducts(String? sortOption) {
    selectedDefaultItem.value = sortOption ?? 'Default';

    if (sortOption == 'Low to High') {
      productList.sort((a, b) => (a.pricePerKg ?? 0).compareTo(b.pricePerKg ?? 0));
    } else if (sortOption == 'High to Low') {
      productList.sort((a, b) => (b.pricePerKg ?? 0).compareTo(a.pricePerKg ?? 0));
    } else {
      productList.value = allProductList;
    }
  }

  void updateQuantity(String itemId, int newQuantity) {
    if (newQuantity >= 0) {
      itemQuantities[itemId] = newQuantity;
    }
  }

  RxBool isSaveEnabled = false.obs;

  void validateForm({
    required String categoryId,
    required File? image,
  }) {
    final nameOk = productNameCtrl.text.trim().isNotEmpty;
    final kgOk = kgCtrl.text.trim().isNotEmpty;
    final seasonalOk = seasonalCapacityCtrl.text.trim().isNotEmpty;
    final skuOk = carrotsCtrl.text.trim().isNotEmpty;
    final descOk = descriptionController.text.trim().isNotEmpty;
    final categoryOk = categoryId.isNotEmpty;
    final imageOk = image != null;

    final isValid = nameOk && kgOk && seasonalOk && skuOk && descOk && categoryOk && imageOk;

    print("""
    === Form Validation Debug ===
    Product Name: $nameOk
    KG: $kgOk
    Seasonal Capacity: $seasonalOk
    SKU: $skuOk
    Description: $descOk
    Category: $categoryOk
    Image: $imageOk
    -----------------------------
    isSaveEnabled => $isValid
    """);

    isSaveEnabled.value = isValid;
  }

  void clearForm() {
    productNameCtrl.clear();
    kgCtrl.clear();
    seasonalCapacityCtrl.clear();
    carrotsCtrl.clear();
    descriptionController.clear();
    isSaveEnabled.value = false;
  }

  final TextEditingController productNameCtrl = TextEditingController();
  final TextEditingController kgCtrl = TextEditingController();
  final TextEditingController seasonalCapacityCtrl = TextEditingController();
  final TextEditingController carrotsCtrl = TextEditingController();

  final TextEditingController descriptionController = TextEditingController();
  final int maxLength = 2000;

  /// N. 05/25
  RxBool isProductLoading = false.obs;
  RxList<GetAllProductModel> productList = <GetAllProductModel>[].obs;
  RxList<GetAllProductModel> allProductList = <GetAllProductModel>[].obs;
  Rxn<GetAllProductModel> getIdByProductData = Rxn<GetAllProductModel>();
  RxString searchText = ''.obs;

  void filterProductsByCategory(String? categoryName) {
    selectedValue.value = categoryName ?? 'All products';

    if (categoryName == null || categoryName == 'All products') {
      productList.value = allProductList;
    } else {
      productList.value = allProductList.where((product) {
        final category = product.category?.name?.toLowerCase() ?? '';
        return category == categoryName.toLowerCase();
      }).toList();
    }
  }

  @override
  void onInit() {
    super.onInit();
    getALLProductList();
  }

  void onSearchChanged(String query) {
    query = query.toLowerCase();

    if (query.isEmpty) {
      productList.value = allProductList;
    } else {
      productList.value = allProductList.where((product) {
        final name = product.name?.toLowerCase() ?? '';
        return name.contains(query);
      }).toList();
    }
  }

  void getALLProductList() {
    isProductLoading(true);
    ApiClient().getRequest(
      url: ApiConstant.productsUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          allProductList.value = (data as List).map((element) => GetAllProductModel.fromJson(element)).toList();

          productList.value = allProductList;
          isProductLoading(false);
        },
        onErrorCallback: (code, message) {
          isProductLoading(false);
        },
      ),
    );
  }

  void getProductById(String productId) {
    isProductLoading(true);
    ApiClient().getRequest(
      url: '${ApiConstant.productsUrl}/$productId',
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          if (data is Map<String, dynamic>) {
            getIdByProductData.value = GetAllProductModel.fromJson(data);
          } else {
            print('Unexpected data format');
          }
          isProductLoading(false);
        },
        onErrorCallback: (code, message) {
          isProductLoading(false);
        },
      ),
    );
  }

  void addProductData({
    required String imagePath,
    required Map<String, dynamic> fields,
  }) async {
    isProductLoading(true);

    final multipartFile = await ApiClient().createMultipartFile(imagePath);
// print("sfgdhfgnh");
    ApiClient().postMultipartRequest(
      url: ApiConstant.productsUrl,
      fields: fields,
      files: [multipartFile],
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          print("Product created successfully: $data");
          getALLProductList();
          isProductLoading(false);

          clearForm();

          Get.to(() => FarmerProductsScreen());
        },
        successMessage: "Product created successfully",
        onErrorCallback: (code, message) {
          print("Failed to create product: $message");
          isProductLoading(false);
        },
      ),
    );
  }

  /// add product api call
  // productsController.createProduct(
  // imagePath: '/path/to/images.jpg', // Example: from FilePicker
  // fields: {
  // 'name': 'Organic Red Onion',
  // 'total_stock_kg': '500',
  // 'reserved_kg': '80',
  // 'price_per_kg': '15',
  // 'description': 'Fresh, organically grown red onions with intense flavor',
  // 'category': '684ebb1be348055f616dcdf7',
  // 'status': 'Available',
  // 'source_location': 'Nashik, Maharashtra',
  // 'carbon_footprint': jsonEncode({
  // "rating": 4,
  // "tag": "Moderate Emissions"
  // }),
  // 'nutrition_info': jsonEncode({
  // "calories": 40,
  // "fiber": "1.7g"
  // }),
  // },
  // );

  void deleteProductData({
    required String productId,
    required Map<String, dynamic> bodyData,
  }) {
    isProductLoading(true);

    ApiClient().deleteRequestWithBody(
      url: '${ApiConstant.productsUrl}/$productId',
      body: bodyData,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          print("Product deleted successfully: $data");
          getALLProductList();
          isProductLoading(false);
        },
        onErrorCallback: (code, message) {
          print("Failed to delete product: $message");
          isProductLoading(false);
        },
      ),
    );
  }

  /// delete product api call
  // controller.deleteProductData(
  // productId: '6835e8778ff1cbf7486a5a2a',
  // bodyData: {
  // "name": "Mango",
  // "total_stock_kg": "500",
  // "reserved_kg": "80",
  // "price_per_kg": "15",
  // "description": "Sweet, juicy tropical fruit",
  // // If you also want to send image, you may send its name or path if backend supports
  // "image": "images.jpg"
  // },
  // );

  void updateProductData({
    required String productId,
    required String imagePath,
    required Map<String, dynamic> fields,
  }) async {
    isProductLoading(true);

    try {
      final multipartFile = await ApiClient().createMultipartFile(imagePath);

      ApiClient().putMultipartRequest(
        url: '${ApiConstant.productsUrl}/$productId',
        fields: fields,
        files: [multipartFile],
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) {
            isProductLoading(false);
            print('Product updated successfully: $data');
            getALLProductList();
          },
          onErrorCallback: (code, message) {
            isProductLoading(false);
            print('Failed to update product: $message');
          },
        ),
      );
    } catch (e) {
      isProductLoading(false);
      print('Error creating multipart file: $e');
    }
  }

/// update product api call
// final Map<String, dynamic> productFields = {
//   "name": productNameCtrl.text,
//   "total_stock_kg": kgCtrl.text,
//   "reserved_kg": seasonalCapacityCtrl.text,
//   "sold_kg": carrotsCtrl.text,
//   "price_per_kg": "25",
//   "description": controller.text,
//   "status": "Available",
//   "category": "683739747a1e5fbf43f6d159",
//   "source_location": "Nashik",
//   "carbon_footprint": jsonEncode({
//     "rating": 4,
//     "tag": "Moderate Emissions",
//   }),
//   "nutrition_info": jsonEncode({
//   "energy_kj": 160,
//   "protein_g": 1.1,
//   "carbohydrate_g": 9.3,
//   "sugars_g": 4.2,
//   "dietary_fiber_g": 1.7,
//   "sodium_mg": 4,
//   "serving_size_g": 100,
// }),
// };
// productsController.updateProductData(
// productId: "683f17a5a50053b9e76ac135",
// imagePath: selectedImagePath,
// fields: productFields,
// );
}

class FProductsController extends GetxController {
  final List<String> defaultItem = ['Default', 'Low to High', 'High to Low'];
  final TextEditingController searchController = TextEditingController();

  void sortFarmerProducts(String? sortOption) {
    selectedFarmerSort.value = sortOption ?? 'Default';

    if (sortOption == 'Low to High') {
      farmerProductList.sort((a, b) => (a.pricePerKg ?? 0).compareTo(b.pricePerKg ?? 0));
    } else if (sortOption == 'High to Low') {
      farmerProductList.sort((a, b) => (b.pricePerKg ?? 0).compareTo(a.pricePerKg ?? 0));
    } else {
      farmerProductList.value = allFarmerProductList;
    }
  }

  void updateFarmerQuantity(String itemId, int newQuantity) {
    if (newQuantity >= 0) {
      farmerItemQuantities[itemId] = newQuantity;
    }
  }

  RxBool isSaveEnabled = false.obs;

  void validateForm({
    required String categoryId,
    required File? image,
  }) {
    final nameOk = productNameCtrl.text.trim().isNotEmpty;
    final kgOk = kgCtrl.text.trim().isNotEmpty;
    final seasonalOk = seasonalCapacityCtrl.text.trim().isNotEmpty;
    final skuOk = carrotsCtrl.text.trim().isNotEmpty;
    final descOk = descriptionController.text.trim().isNotEmpty;
    final categoryOk = categoryId.isNotEmpty;
    final imageOk = image != null;

    final isValid = nameOk && kgOk && seasonalOk && skuOk && descOk && categoryOk && imageOk;

    print("""
    === Form Validation Debug ===
    Product Name: $nameOk
    KG: $kgOk
    Seasonal Capacity: $seasonalOk
    SKU: $skuOk
    Description: $descOk
    Category: $categoryOk
    Image: $imageOk
    -----------------------------
    isSaveEnabled => $isValid
    """);

    isSaveEnabled.value = isValid;
  }

  void clearForm() {
    productNameCtrl.clear();
    kgCtrl.clear();
    seasonalCapacityCtrl.clear();
    carrotsCtrl.clear();
    descriptionController.clear();
    isSaveEnabled.value = false;
  }

  final TextEditingController productNameCtrl = TextEditingController();
  final TextEditingController kgCtrl = TextEditingController();
  final TextEditingController seasonalCapacityCtrl = TextEditingController();
  final TextEditingController carrotsCtrl = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final int maxLength = 2000;

  /// N. 05/25
  // RxBool isProductLoading = false.obs;
  Rxn<GetAllProductModel> getIdByProductData = Rxn<GetAllProductModel>();
  RxBool isFarmerProductLoading = false.obs;
  RxBool addNewProLoading = false.obs;
  RxBool isEditReqLoading = false.obs;
  RxBool isProductDetailsLoading = false.obs;
  RxBool isProductUpdating = false.obs;
  RxBool isNotify = false.obs;
  RxBool isProductNotify = false.obs;
  RxBool isStockLoading = false.obs;
  RxList<FarmerProductModel> farmerProductList = <FarmerProductModel>[].obs;
  RxList<FarmerProductModel> allFarmerProductList = <FarmerProductModel>[].obs;
  RxString farmerSearchText = ''.obs;
  RxString selectedFarmerCategory = 'All products'.obs;
  RxString selectedFarmerSort = 'Default'.obs;
  RxMap<String, int> farmerItemQuantities = <String, int>{}.obs;

  RxBool adminOrdersLoading = false.obs;
  RxList<FarmerAdminOrderModel> adminOrdersList = <FarmerAdminOrderModel>[].obs;
  RxList<FarmerAdminOrderModel> filteredAdminOrdersList = <FarmerAdminOrderModel>[].obs;
  Rx<PaginationModel> pagination = PaginationModel(currentPage: 1, totalPages: 1, totalOrders: 0, hasNextPage: false, hasPrevPage: false).obs;
  @override
  void onInit() {
    super.onInit();
    getFarmerProducts();
  }

  /// Added 17/09
  void getAdminOrders({int page = 1, int limit = 3}) {
    adminOrdersLoading(true);

    ApiClient().getRequest(
      url: ApiConstant.adminOrdersUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final response = AdminOrdersResponse.fromJson(data as Map<String, dynamic>);
          adminOrdersList.value = response.orders;
          filteredAdminOrdersList.value = response.orders;
          pagination.value = response.pagination;
          adminOrdersLoading(false);

          print("Current Page: ${response.pagination.currentPage}");
          print("Total Pages: ${response.pagination.totalPages}");
          print("Total Orders: ${response.pagination.totalOrders}");
          print("Has Next Page: ${response.pagination.hasNextPage}");
          print("Has Prev Page: ${response.pagination.hasPrevPage}");
        },
        onErrorCallback: (code, message) {
          adminOrdersLoading(false);
          print("Failed to fetch orders: $message");
        },
      ),
    );
  }

  void onAdminOrderSearchChanged(String query) {
    query = query.toLowerCase();

    if (query.isEmpty) {
      filteredAdminOrdersList.value = adminOrdersList;
    } else {
      filteredAdminOrdersList.value = adminOrdersList.where((order) {
        final productName = order.products.first.product.name.toLowerCase() ?? '';
        final orderNumber = order.id.toLowerCase();
        return productName.contains(query) || orderNumber.contains(query);
      }).toList();
    }
  }


  getFarmerProducts() {
    isFarmerProductLoading(true);

    ApiClient().getRequest(
      url: ApiConstant.farmerProductsUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          allFarmerProductList.value = (data as List).map((e) => FarmerProductModel.fromJson(e)).toList();
          farmerProductList.value = allFarmerProductList;
          isFarmerProductLoading(false);
        },
        onErrorCallback: (code, message) {
          isFarmerProductLoading(false);
          print("Failed to fetch farmer products: $message");
        },
      ),
    );
  }

  void getProductById(String productId) {
    isProductDetailsLoading(true);
    ApiClient().getRequest(
      url: '${ApiConstant.productsUrl}/$productId',
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          if (data is Map<String, dynamic>) {
            getIdByProductData.value = GetAllProductModel.fromJson(data);
          } else {
            print('Unexpected data format');
          }
          isProductDetailsLoading(false);
        },
        onErrorCallback: (code, message) {
          isProductDetailsLoading(false);
        },
      ),
    );
  }

  void addProductData({
    required String imagePath,
    required Map<String, dynamic> fields,
  }) async {
    addNewProLoading(true);
    print("sfgdhfgnh $fields");
    final multipartFile = await ApiClient().createMultipartFile(imagePath);

    ApiClient().postMultipartRequest(
      url: ApiConstant.productsUrl,
      fields: fields,
      files: [multipartFile],
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          print("Product created successfully: $data");
          getFarmerProducts();
          addNewProLoading(false);

          clearForm();

          Get.to(() => FarmerProductsScreen());
        },
        successMessage: "Product created successfully",
        onErrorCallback: (code, message) {
          print("Failed to create product: $message");
          addNewProLoading(false);
        },
      ),
    );
  }

  /// Added 15/09
  void updateProductStock({
    required String productId,
    required String action,
    required int stock,
  }) {
    // isStockLoading(true);
    final body = {
      "action": action,
      "stock": stock,
    };

    ApiClient().putRequest(
      url: '${ApiConstant.productsUrl}/$productId/stock',
      body: body,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          // isStockLoading(false);
          print('Stock updated successfully: $data');
          String message = "";
          if (data is Map<String, dynamic> && data['message'] != null) {
            message = data['message'];
          } else {
            message = "Stock updated successfully!";
          }
          Constant().showCommonSnackBar(message: message,);

          // getFarmerProducts();
        },
        onErrorCallback: (message, code) {
          // isStockLoading(false);
          Constant().showCommonSnackBar(message: message, isError: true,);
        },
      ),
    );
  }

  void updateProductData({
    required String productId,
    required Map<String, dynamic> fields,
  }) async {
    isProductUpdating(true);

    try {
      ApiClient().putRequest(
        url: '${ApiConstant.productsUrl}/$productId',
        body: fields,
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) async{
            isProductUpdating(false);
            /// Added 10/09
            // await getFarmerProducts();

             getProductById(productId);

            Constant().showCommonSnackBar(message: "Capacity updated successfully!",isError: false);

          },
          onErrorCallback: (code, message) {
            isProductUpdating(false);
            print('Failed to update product: $message');
            Constant().showCommonSnackBar(message: "Capacity updated successfully!",isError: true);

          },
        ),
      );
    } catch (e) {
      isProductUpdating(false);
      print('Error creating multipart file: $e');
    }
  }

  void deleteProductData({
    required String productId,
    required Map<String, dynamic> bodyData,
  }) {
    isFarmerProductLoading(true);

    ApiClient().deleteRequestWithBody(
      url: '${ApiConstant.productsUrl}/$productId',
      body: bodyData,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          print("Product deleted successfully: $data");
          getFarmerProducts();
          isFarmerProductLoading(false);
        },
        onErrorCallback: (code, message) {
          print("Failed to delete product: $message");
          isFarmerProductLoading(false);
        },
      ),
    );
  }

  void onFarmerSearchChanged(String query) {
    query = query.toLowerCase();
    farmerSearchText.value = query;

    if (query.isEmpty) {
      farmerProductList.value = allFarmerProductList;
    } else {
      farmerProductList.value = allFarmerProductList.where((product) {
        final name = product.name?.toLowerCase() ?? '';
        return name.contains(query);
      }).toList();
    }
  }

  void filterFarmerProductsByCategory(String? categoryId) {
    selectedFarmerCategory.value = categoryId ?? 'All products';

    if (categoryId == null || categoryId == 'All products') {
      farmerProductList.value = allFarmerProductList;
    } else {
      farmerProductList.value = allFarmerProductList.where((product) {
        return product.category == categoryId;
      }).toList();
    }
  }

  void sendProductNotify({
    required FarmerProductModel product,
  }) {
    isProductNotify(true);

    ApiClient().postRequest(
      url: ApiConstant.productNotifyUrl(product.id ?? ""),
      body: {},
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) async {
          isProductNotify(false);
          if (data is Map<String, dynamic> && data['message'] != null) {
            Constant().showCommonSnackBar(message: data['message'], isError: false);
          } else {
            Constant().showCommonSnackBar(message: "Product notification sent successfully!", isError: false);
          }
          
          final firebaseService = FirebaseService();
          final String itemId = product.name ?? '';
          final int quantity = farmerItemQuantities[itemId] ?? 0;
          
          final additionalData = {
            'quantity': quantity,
            'totalStockKg': product.totalStockKg ?? 0,
            'reservedKg': product.reservedKg ?? 0,
            'soldKg': product.soldKg ?? 0,
            'seasonalCapacity': product.seasonalCapacity ?? 0,
            'productSKUs': product.productSKUs ?? [],
            'pricePerKg': product.pricePerKg ?? 0,
            'images': product.images ?? [],
            'description': product.description ?? '',
            'status': product.status ?? '',
            'category': product.category ?? '',
            'userId': product.userId ?? '',
            'averageRating': product.averageRating ?? 0,
            'ratingCount': product.ratingCount ?? 0,
            'ratings': product.ratings ?? [],
            'notify': product.notify ?? false,
            'isMostSelling': product.isMostSelling ?? false,
            'barcodeImage': product.barcodeImage ?? '',
            'barcodeValue': product.barcodeValue ?? '',
            if (product.nutritionInfo != null)
              'nutritionInfo': product.nutritionInfo!.toJson(),
            if (product.createdAt != null) 
              'createdAt': product.createdAt!.toIso8601String(),
            if (product.updatedAt != null)
              'updatedAt': product.updatedAt!.toIso8601String(),
            if (product.createdAt != null) 
              'availableFromDate': DateFormat('yyyy-MM-dd').format(product.createdAt!),
          };
          
          await firebaseService.storeProductNotification(
            productId: product.id ?? '',
            productName: product.name ?? '',
            additionalData: additionalData,
          );

          getFarmerProducts();
        },
        onErrorCallback: (message, code) {
          isProductNotify(false);
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  void sendNotify({
    required FarmerProductModel product,
  }) {
    isNotify(true);
    final String itemId = product.name ?? '';
    final int uiQuantity = farmerItemQuantities[itemId] ?? 0;

    final Map<String, dynamic> body = {
      "availableQuantity": uiQuantity < 0 ? 0 : uiQuantity,
      "pricePerUnit": product.pricePerKg ?? 0,
      if (product.createdAt != null) "availableFromDate": DateFormat('yyyy-MM-dd').format(product.createdAt!),
      "productImages": product.images ?? [],
      if ((product.description ?? '').isNotEmpty) "additionalNotes": product.description,
    };

    /* ============================================
     * FIREBASE STORAGE + NOTIFICATION (Currently Commented)
     * ============================================
     * Uncomment below code to:
     * 1. Store complete product data in Firebase
     * 2. Show local notification
     * 3. Then call API
     * ============================================
     */
    /*
    final firebaseService = FirebaseService();

    final additionalData = {
      'quantity': uiQuantity,
      'totalStockKg': product.totalStockKg ?? 0,
      'reservedKg': product.reservedKg ?? 0,
      'soldKg': product.soldKg ?? 0,
      'seasonalCapacity': product.seasonalCapacity ?? 0,
      'productSKUs': product.productSKUs ?? [],
      'pricePerKg': product.pricePerKg ?? 0,
      'images': product.images ?? [],
      'description': product.description ?? '',
      'status': product.status ?? '',
      'category': product.category ?? '',
      'userId': product.userId ?? '',
      'averageRating': product.averageRating ?? 0,
      'ratingCount': product.ratingCount ?? 0,
      'ratings': product.ratings ?? [],
      'notify': product.notify ?? false,
      'isMostSelling': product.isMostSelling ?? false,
      'barcodeImage': product.barcodeImage ?? '',
      'barcodeValue': product.barcodeValue ?? '',
      if (product.nutritionInfo != null)
        'nutritionInfo': product.nutritionInfo!.toJson(),
      if (product.createdAt != null)
        'createdAt': product.createdAt!.toIso8601String(),
      if (product.updatedAt != null)
        'updatedAt': product.updatedAt!.toIso8601String(),
      if (product.createdAt != null)
        'availableFromDate': DateFormat('yyyy-MM-dd').format(product.createdAt!),
    };

    // Store in Firebase and show notification
    await firebaseService.storeProductNotification(
      productId: product.id ?? '',
      productName: product.name ?? '',
      additionalData: additionalData,
      showNotification: true, // Will show notification
    );
    */

    ApiClient().postRequest(
      url: ApiConstant.addNotifyUrl(product.id ?? ""),
      body: body,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isNotify(false);
          print("Response submitted successfully: $data");
          if (data is Map<String, dynamic>) {
            final message = data["message"] ?? "Payout request successful!";
            Constant().showCommonSnackBar(message: message, isError: false);
          }
        },
        onErrorCallback: (message, code) {
          isNotify(false);
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  /// Added 19/09
  void requestToEditProduct({
    required String productId,
    required Map<String, dynamic> requestedChanges,
  }) {
    isEditReqLoading(true);

    final body = {
      "productId": productId,
      "requestedChanges": requestedChanges,
    };

    ApiClient().postRequest(
      url: ApiConstant.fProductEditRequestsUrl,
      body: body,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isEditReqLoading(false);
          Constant().showCommonSnackBar(
            message: "Edit request submitted successfully!",
          );
        },
        onErrorCallback: (message, code) {
          isEditReqLoading(false);
          Constant().showCommonSnackBar(
            message: "Failed to submit edit request: $message",
            isError: true,
          );
        },
      ),
    );
  }



  @override
  void onClose() {
    searchController.dispose();
    productNameCtrl.dispose();
    kgCtrl.dispose();
    seasonalCapacityCtrl.dispose();
    carrotsCtrl.dispose();
    descriptionController.dispose();
    super.onClose();
  }

}

