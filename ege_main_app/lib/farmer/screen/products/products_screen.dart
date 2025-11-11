import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:ege_main_app/customer/controller/home/home_controller.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/controller/products/farmer_products_controller.dart';
import 'package:ege_main_app/farmer/models/products/farmer_product_model.dart';
import 'package:ege_main_app/farmer/screen/products/product_all_details_screen.dart';
import 'package:ege_main_app/farmer/screen/products/products_add_new_screen.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/services/firebase_service.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../background_container_screen.dart';
import '../product_details/product_order_details_dialog.dart';
// leading: IconButton(
//   icon: Icon(
//     Icons.menu,
//     color: AppColors.buttonColor,
//   ),
//   onPressed: () {
//     // Get.to(SettingsScreen());
//   },
// ),
// actions: [
//   getSvgImage('mail.svg', color: AppColors.buttonColor),
//   Spacing.width(12),
//   InkWell(
//     onTap: () {
//       Get.to(FNotificationsScreen());
//     },
//     child: getSvgImage(
//       'notification.svg',
//       color: AppColors.buttonColor,
//       height: 20,
//       width: 20,
//     ),
//   ),
//   Spacing.width(12),
//   InkResponse(
//     onTap: () {
//       Future.microtask(() {
//         Get.to(SettingEditProfileScreen());
//       });
//     },
//       child: getAssetImage("avatar.png", height: 35, width: 35)),
//   Spacing.width(12),
// ],
// class ProductCardTemp extends StatelessWidget {
//   final ProductModelTemp product;
//
//   const ProductCardTemp(this.product, {super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       // margin: const EdgeInsets.all(6),
//       decoration: BoxDecoration(
//         color: AppColors.backGroundColor,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 6,
//             offset: Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Stack(
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
//                 child: getAssetImage("products_image.png"),
//               ),
//               // if (product.isBestSelling)
//               Positioned(
//                 top: 8,
//                 right: 8,
//                 child: Container(
//                   padding:
//                   const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                   decoration: BoxDecoration(
//                     color: AppColors.pinkMagenta,//Colors.green,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: const Text(
//                     "Most Selling",
//                     style: TextStyle(color:AppColors.backGroundColor, fontSize: 12),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CommonText(
//                   text: "${product.name}",
//                   // text: product.name,
//                   fontSize: AppDimensions.fontSmall,
//                   fontWeight: AppFontWeights.semiBold,
//                 ),
//                 Spacing.height(3),
//                 Row(
//                   children: [
//                     CommonText(
//                       text: "SKU: ",
//                       fontSize: 8,
//                       color: AppColors.slateGray,
//                       fontWeight: AppFontWeights.semiBold,
//                     ),
//                     CommonText(
//                       // text: "${product.sku} ",
//                       text: "${product.name} ",
//                       fontSize: 8,
//                       color: AppColors.slateGray,
//                       fontWeight: AppFontWeights.semiBold,
//                     ),
//                     CommonText(
//                       text: "View Barcode",
//                       fontSize: 8, // Changed from 8 to 18 for better visibility
//                       fontWeight: AppFontWeights.semiBold,
//                       color: AppColors.pinkMagenta,
//                       decoration: TextDecoration.underline,
//                       decorationColor: AppColors.pinkMagenta,
//                     ),
//                   ],
//                 ),
//                 Spacing.height(10),
//                 // Spacing.height(10),
//                 // CommonText(
//                 //   text: "Today’s Selling Rate",
//                 //   fontSize: 8,
//                 //   color: AppColors.slateGray,
//                 //   fontWeight: AppFontWeights.semiBold,
//                 // ),
//                 // Spacing.height(6),
//                 // CommonText(
//                 //   text: "£8.50",
//                 //   fontSize: 16,
//                 //   color: AppColors.pinkMagenta,
//                 //   fontWeight: AppFontWeights.semiBold,
//                 // ),
//                 Obx(() {
//                   final itemId = product.name;
//                   final currentQuantity =
//                       productsController.itemQuantities[itemId] ?? 0;
//
//                   return Row(
//                     children: [
//                       // Remove button
//                       GestureDetector(
//                         // onTap: () => productsController.updateQuantity(itemId, currentQuantity - 1),
//                         onTap: () => productsController.updateQuantity(
//                             itemId!, currentQuantity - 1),
//                         child: Container(
//                           width: 24.w,
//                           height: 24.h,
//                           decoration: BoxDecoration(
//                             border: Border.all(color: AppColors.lightGray),
//                             borderRadius: BorderRadius.circular(6),
//                           ),
//                           child: Icon(Icons.remove,
//                               size: 16, color: AppColors.blueLightGray),
//                         ),
//                       ),
//                       Spacing.width(12),
//                       // Quantity display
//                       CommonText(
//                         text: '$currentQuantity',
//                         fontSize: AppDimensions.fontSmall,
//                         fontWeight: FontWeight.bold,
//                       ),
//                       Spacing.width(12),
//                       // Add button
//                       GestureDetector(
//                         // onTap: () => productsController.updateQuantity(itemId, currentQuantity + 1),
//                         onTap: () => productsController.updateQuantity(
//                             itemId, currentQuantity + 1),
//                         child: Container(
//                           width: 24.w,
//                           height: 24.h,
//                           decoration: BoxDecoration(
//                             border: Border.all(color: AppColors.lightGray),
//                             borderRadius: BorderRadius.circular(6),
//                           ),
//                           child: Icon(Icons.add,
//                               size: 16, color: AppColors.buttonColor),
//                         ),
//                       ),
//                     ],
//                   );
//                 }),
//                 Spacing.height(15),
//                 CommonButton(
//                   width: double.infinity,
//                   // text: product.isCollectedToday ? "Notified - Collect today" : "Notify",
//                   text: "Notify",
//                   fontSize: 8,
//                   padding: EdgeInsets.all(0),
//                   height: 35,
//                   backgroundColor: AppColors.pinkMagenta,
//                   // backgroundColor: product.isCollectedToday ? AppColors.blueLightGray : AppColors.pinkMagenta,
//                   onPressed: () {},
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

/// commited
// Expanded(
//   child: Container(
//     width: 200.w,
//     padding: EdgeInsets.all(0.r),
//     decoration: BoxDecoration(
//       color: AppColors.backGroundColor,
//       borderRadius: BorderRadius.circular(10.r),
//     ),
//     child: DropdownButton2<String>(
//       isExpanded: true,
//       hint: CommonText(
//         text: 'Default',
//         fontSize: AppDimensions.fontMedium,
//         fontWeight: AppFontWeights.bold,
//       ),
//       iconStyleData: IconStyleData(
//           icon: Icon(Icons.keyboard_arrow_down_rounded)),
//       items: productsController.defaultItem.map((item) => DropdownMenuItem<String>(
//                 value: item, child: Text(item, style: TextStyle(fontSize: 14.sp),),)).toList(),
//       value: productsController.selectedDefaultItem,
//       onChanged: (value) {
//         setState(() {
//           productsController.selectedDefaultItem = value;
//         });
//       },
//       underline: SizedBox(),
//       buttonStyleData: ButtonStyleData(
//         height: 50.h,
//         padding: EdgeInsets.only(right: 10.w),
//       ),
//       dropdownStyleData: DropdownStyleData(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(8.r),
//         ),
//       ),
//     ),
//   ),
// ),

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final FProductsController productsController = Get.put(FProductsController());
  
  final HomeController homeController = Get.put(HomeController());

  @override
  void initState() {
    initData();
    super.initState();
  }

  void initData() {
    productsController.getFarmerProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray,
      appBar: FCommonAppBar(
        shadowColor: AppColors.borderColor,
        backgroundColor: AppColors.pinkMagenta, //AppColors.gray,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(
              Icons.menu,
              color: AppColors.backGroundColor
            ),
            onPressed: () {
              Get.back();
              // Scaffold.of(context).openDrawer();
            },
          ),
        ),
        title: '',
      ),
      drawer: const CommonDrawer(),
      body: BackgroundContainer(
        child: RefreshIndicator(
          onRefresh: () async {
            initData();
          },
          child: SingleChildScrollView(
            child: Padding(
              padding: AppDimensions.paddingAllXMedium,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: 'Products',
                    fontSize: AppDimensions.fontLarge,
                    fontWeight: FontWeight.bold,
                    color: AppColors.backGroundColor,
                  ),
                  Spacing.height(20),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          width: 200.w,
                          padding: EdgeInsets.all(0),
                          decoration: BoxDecoration(
                            color: AppColors.backGroundColor,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child:Obx(() {
                            final categories = [
                              {'id': 'All products', 'name': 'All products'},
                              ...homeController.categoryList.map((c) => {'id': c.id ?? '', 'name': c.name ?? ''})
                            ];

                            return DropdownButton2<String>(
                              isExpanded: true,
                              iconStyleData: IconStyleData(
                                icon: Icon(Icons.keyboard_arrow_down_rounded),
                              ),
                              hint: CommonText(
                                text: 'All products',
                                fontSize: AppDimensions.fontXMedium,
                                fontWeight: AppFontWeights.bold,
                              ),
                              items: categories.map((item) {
                                return DropdownMenuItem<String>(
                                  value: item['id'],
                                  child: CommonText(
                                    text: item['name']!,
                                    fontSize: AppDimensions.fontSmall,
                                    fontWeight: AppFontWeights.extraBold,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                );
                              }).toList(),
                              value: productsController.selectedFarmerCategory.value,
                              onChanged: (value) {
                                if (value != null) {
                                  productsController.selectedFarmerCategory.value = value;
                                  productsController.filterFarmerProductsByCategory(value);
                                }
                              },
                              underline: SizedBox(),
                              buttonStyleData: ButtonStyleData(
                                height: 50.h,
                                padding: EdgeInsets.symmetric(horizontal: 0),
                              ),
                              dropdownStyleData: DropdownStyleData(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                      Spacing.width(10),
                      Expanded(
                        child: Container(
                          width: 200.w,
                          padding: EdgeInsets.all(0.r),
                          decoration: BoxDecoration(
                            color: AppColors.backGroundColor,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Obx(() {
                            return DropdownButton2<String>(
                              isExpanded: true,
                              hint: CommonText(
                                text: 'Default',
                                fontSize: AppDimensions.fontMedium,
                                fontWeight: AppFontWeights.bold,
                              ),
                              iconStyleData: IconStyleData(
                                  icon: Icon(Icons.keyboard_arrow_down_rounded)),
                              items: productsController.defaultItem.map((item) => DropdownMenuItem<String>(
                                value: item,
                                child: Text(item, style: TextStyle(fontSize: 14.sp)),
                              )).toList(),
                              value: productsController.selectedFarmerSort.value,
                              onChanged: (value) {
                                productsController.sortFarmerProducts(value);
                              },
                              underline: SizedBox(),
                              buttonStyleData: ButtonStyleData(
                                height: 50.h,
                                padding: EdgeInsets.only(right: 10.w),
                              ),
                              dropdownStyleData: DropdownStyleData(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),

                    ],
                  ),
                  Spacing.height(30),
                  CommonButton(
                    width: double.infinity,
                    text: "Add products",
                    fontSize: AppDimensions.fontMedium-1,
                    backgroundColor: AppColors.pinkMagenta,
                    icon: Icon(
                      Icons.add,
                      color: AppColors.backGroundColor,
                    ),
                    onPressed: () {
                      Get.to(() => ProductsAddNewScreen());
                    },
                  ),
                  Spacing.height(30),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.backGroundColor,
                      borderRadius: BorderRadiusDirectional.circular(12.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.r),
                      child: Column(
                        children: [
                          FCustomTextField(
                            controller: productsController.searchController,
                            hintText: 'Search by name, variant...',
                            fillColor: AppColors.gray,
                            prefixIcon: Icons.search,
                            fillColorCheck: true,
                            focusedPrefixIconColor: AppColors.buttonColor,
                            focusedBorderColor: Colors.transparent,
                            keyboardType: TextInputType.name,
                            onChanged: (value) => productsController.onFarmerSearchChanged(value),
                            suffixIconWidget: productsController.searchController.text.isNotEmpty
                                ? IconButton(icon: Icon(Icons.clear), onPressed: () {productsController.searchController.clear();productsController.onFarmerSearchChanged('');},)
                                : null,
                          ),
                          Spacing.height(30),
                          Obx(() {
                            if (productsController.isFarmerProductLoading.value) {
                              return Center(child: CircularProgressIndicator());
                            }

                            if (productsController.farmerProductList.isEmpty) {
                              return Center(
                                child: CommonText(
                                  text: "No products found",
                                  fontSize: AppDimensions.fontMedium,
                                  fontWeight: AppFontWeights.medium,
                                  color: AppColors.slateGray,
                                ),
                              );
                            }

                            return GridView.count(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              crossAxisCount: (MediaQuery.of(context).size.width ~/ 200).clamp(2, 4),
                              // crossAxisCount: 2,
                              // childAspectRatio: 0.62,
                              childAspectRatio: 0.58,

                              crossAxisSpacing: 12.w,
                              mainAxisSpacing: 12.h,
                              children: productsController.farmerProductList.map((product) {
                                final createdAtString = product.createdAt?.toIso8601String() ?? DateTime.now().toIso8601String();

                                final dateString = Constant().formatDate(createdAtString);
                                final timeString = Constant().formatTime(createdAtString);

                                return ProductCard(
                                    product: product,
                                    isMostSelling: product.isMostSelling,
                                    productImage: (product.images != null && product.images!.isNotEmpty) ? product.images!.first : null,
                                    isNotify: product.notify,
                                    productSKU: product.productSKUs!.isEmpty ? "S-0":product.productSKUs?.join(', ') ??  "S-0",
                                    onNotifyTap: () {
                                      if (product.id == null) {
                                        Constant().showCommonSnackBar(message: "Invalid product ID", isError: true);
                                        return;
                                      }
                                      final itemId = product.name;

                                      showDialog(
                                        context: context,
                                        builder: (dialogContext) {
                                          return AlertDialog(
                                            backgroundColor: AppColors.backGroundColor,
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                                            title: Row(
                                              children: [
                                                CommonText(
                                                  text: product.name ?? 'Product',
                                                  fontSize: AppDimensions.fontMedium,
                                                  fontWeight: AppFontWeights.bold,
                                                  maxLines: 1,
                                                ),
                                                Spacer(),
                                                InkWell(
                                                  onTap: () => Get.back(),
                                                  child: Icon(Icons.close, color: AppColors.pinkMagenta),
                                                ),
                                              ],
                                            ),
                                            content: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    CommonText(
                                                      text: 'Available Quantity',
                                                      fontSize: AppDimensions.fontSmall,
                                                      fontWeight: AppFontWeights.semiBold,
                                                      color: AppColors.slateGray,
                                                    ),
                                                    Obx(() {
                                                      final currentQuantity = productsController.farmerItemQuantities[itemId] ?? 0;
                                                      return CommonText(
                                                        text: '$currentQuantity kg',
                                                        fontSize: AppDimensions.fontSmall,
                                                        fontWeight: AppFontWeights.bold,
                                                      );
                                                    }),
                                                  ],
                                                ),
                                                Spacing.height(8),
                                                if ((product.pricePerKg ?? 0) > 0) ...[
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      CommonText(
                                                        text: 'Price per unit',
                                                        fontSize: AppDimensions.fontSmall,
                                                        fontWeight: AppFontWeights.semiBold,
                                                        color: AppColors.slateGray,
                                                      ),
                                                      CommonText(
                                                        text: '${product.pricePerKg}',
                                                        fontSize: AppDimensions.fontSmall,
                                                        fontWeight: AppFontWeights.bold,
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                Spacing.height(25),
                                                Obx(() {
                                                  return CommonButton(
                                                    text: 'Notify',
                                                    width: double.infinity,
                                                    backgroundColor: AppColors.pinkMagenta,
                                                    textColor: AppColors.backGroundColor,
                                                    isLoading: productsController.isNotify.value,
                                                    onPressed: () async {
                                                      Navigator.of(dialogContext).pop();
                                                      /// Remove after working this api => productsController.sendNotify(product: product)
                                                      final firebaseService = FirebaseService();
                                                      final quantity = productsController.farmerItemQuantities[itemId] ?? 0;
                                                      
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
                                                      productsController.sendNotify(product: product);

                                                      await firebaseService.storeProductNotification(
                                                        productId: product.id ?? '',
                                                        productName: product.name ?? '',
                                                        additionalData: additionalData,
                                                      );
                                                    },
                                                  );
                                                })
                                              ],
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    onTap: () {
                                      Get.to(() => ProductAllDetailsScreen(productId: product.id ?? ""));
                                      // Get.to(() => ProductAllDetailsScreen(product: product));
                                    },
                                    viewBarcodeOnTap: () {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return ProductOrderDetailsDialogNew(
                                            userId: "${product.userId}",
                                            date: dateString,
                                            time: timeString,
                                            // paymentStatus: 'Paid',
                                            // barcode: product.barcodeValue ?? 'N/A',
                                            barcode: product.barcodeImage ?? '',
                                          );
                                        },
                                      );
                                    });
                              }).toList(),
                            );
                          })
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final FarmerProductModel? product;
  final Function()? viewBarcodeOnTap;
  final bool? isMostSelling;
  final String? productImage;
  final String? productSKU;
  final bool? isNotify;
  final VoidCallback? onTap;
  void Function()? onNotifyTap;

   ProductCard(
      {super.key,
      this.isMostSelling = false,
      this.isNotify = false,
      this.productImage,
      this.productSKU,
      this.product,this.onTap,this.onNotifyTap,
        this.viewBarcodeOnTap});

  @override
  Widget build(BuildContext context) {
    final FProductsController productsController = Get.find<FProductsController>();
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backGroundColor,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6.r,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
                  child: productImage != null
                      ? getNetworkImage(productImage ?? "", height: 120.h, width: double.infinity, isLoadingWidth: 40.w, isLoadingHeight: 40.h, boxFit: BoxFit.cover,)
                      : getAssetImage("products_image.png", height: 120.h, width: double.infinity, boxFit: BoxFit.cover,),
                ),
                if (isMostSelling ?? false)
                  Positioned (
                      top: 8.h,
                      right: 8.w,
                      child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                          decoration: BoxDecoration(
                            color: AppColors.mediumGreen,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Text("Most Selling",
                              style: TextStyle(
                                  color: AppColors.pinkMagenta,
                                  fontSize: AppDimensions.fontSmall,
                                  fontWeight: AppFontWeights.medium))))
              ]),
              Padding(
                padding: EdgeInsets.all(6.0.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                        text: "${product?.name}",
                        // text: product.name,
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: AppFontWeights.semiBold,
                        maxLines: 1,
                        color: AppColors.buttonColor),
                    Spacing.height(4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Flexible(
                          child: CommonText(
                            text: "SKU: ",
                            fontSize: 8.sp,
                            color: AppColors.slateGray,
                            fontWeight: AppFontWeights.semiBold,
                          ),
                        ),
                        Flexible(
                          child: CommonText(
                            text: productSKU ?? "S-0",
                            fontSize: 9.sp,
                            color: AppColors.slateGray,
                            fontWeight: AppFontWeights.semiBold,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Spacing.width(3),
                        InkWell(
                          onTap: viewBarcodeOnTap,
                          child: CommonText(
                            text: "View Barcode",
                            fontSize: 9.sp,
                            fontWeight: AppFontWeights.semiBold,
                            color: AppColors.pinkMagenta,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.pinkMagenta,
                            // overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    Spacing.height(10),
                    // Spacing.height(10),
                    // CommonText(
                    //   text: "Today’s Selling Rate",
                    //   fontSize: 8,
                    //   color: AppColors.slateGray,
                    //   fontWeight: AppFontWeights.semiBold,
                    // ),
                    // Spacing.height(6),
                    // CommonText(
                    //   text: "£8.50",
                    //   fontSize: 16,
                    //   color: AppColors.pinkMagenta,
                    //   fontWeight: AppFontWeights.semiBold,
                    // ),
                    Obx(() {
                      final itemId = product?.name;
                      final currentQuantity = productsController.farmerItemQuantities[itemId] ?? 0;

                      return Row(
                        children: [
                          // Remove button
                          GestureDetector(
                            // onTap: () => productsController.updateFarmerQuantity(itemId!, currentQuantity - 1),
                            onTap: () {
                              final newQuantity = currentQuantity - 1;
                              if (newQuantity >= 0) {
                                // Update local quantity
                                productsController.updateFarmerQuantity(itemId!, newQuantity);

                                // Call API with dynamic stock
                                productsController.updateProductStock(
                                  productId: product!.id!,
                                  action: "decrease",
                                  stock: 1, // decrease by 1 per tap
                                );
                              }
                            },
                            child: Container(
                              width: 24.w,
                              height: 24.h,
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.lightGray),
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              child: Icon(Icons.remove,
                                  size: 16.sp, color: AppColors.blueLightGray),
                            ),
                          ),
                          Spacing.width(12),
                          // Quantity display
                          CommonText(
                            text: '$currentQuantity',
                            fontSize: AppDimensions.fontSmall,
                            fontWeight: FontWeight.bold,
                          ),
                          Spacing.width(12),
                          // Add button
                          GestureDetector(
                            // onTap: () => productsController.updateFarmerQuantity(itemId!, currentQuantity + 1),
                            onTap: () {
                              final newQuantity = currentQuantity + 1;

                              productsController.updateFarmerQuantity(itemId!, newQuantity);

                              productsController.updateProductStock(
                                productId: product!.id!,
                                action: "increase",
                                stock: newQuantity,
                              );
                            },
                            child: Container(
                              width: 24.w,
                              height: 24.h,
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.lightGray),
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              child: Icon(Icons.add,
                                  size: 16.sp, color: AppColors.buttonColor),
                            ),
                          ),
                        ],
                      );
                    }),
                    Spacing.height(15),
                    Obx(() {
                      return CommonButton(
                        width: double.infinity,
                        text: (isNotify ?? false) ? "Notified - Collect today" : "Notify",
                        fontSize: 9.sp,
                        padding: EdgeInsets.all(0),
                        isLoading: productsController.isProductUpdating.value,
                        height: 35.h,
                        backgroundColor: (isNotify ?? false)
                            ? AppColors.blueLightGray
                            : AppColors.pinkMagenta,
                        // backgroundColor: product.isCollectedToday ? AppColors.blueLightGray : AppColors.pinkMagenta,
                        onPressed: onNotifyTap,
                      );
                    },)

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
