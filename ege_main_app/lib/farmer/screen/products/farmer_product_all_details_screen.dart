// import 'package:ege_main_app/customer/api_service/api_const.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/farmer/background_container_screen.dart';
// import 'package:ege_main_app/farmer/models/products/farmer_product_model.dart';
// import 'package:ege_main_app/farmer/screen/product_details/farmer_product_order_details_dialog.dart';
// import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart';
//
// class ProductAllDetailsScreen extends StatelessWidget {
//   final FarmerProductModel product;
//
//   const ProductAllDetailsScreen({super.key, required this.product});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.gray,
//       appBar: FCommonAppBar(
//         shadowColor: AppColors.borderColor,
//         backgroundColor: AppColors.pinkMagenta,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: AppColors.backGroundColor),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: product.name ?? "Product Details",
//       ),
//       body: BackgroundContainer(
//         child: SingleChildScrollView(
//           padding: EdgeInsets.all(16.r),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Product Images
//               if (product.images != null && product.images!.isNotEmpty)
//                 SizedBox(
//                   height: 240.h,
//                   child: ListView.builder(
//                     scrollDirection: Axis.horizontal,
//                     itemCount: product.images!.length,
//                     itemBuilder: (context, index) => Padding(
//                       padding: EdgeInsets.only(right: 10.w),
//                       child: ClipRRect(
//                         borderRadius: BorderRadius.circular(20.r),
//                         child: Image.network(
//                           product.images![index],
//                           fit: BoxFit.cover,
//                           height: 240.h,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               Spacing.height(20),
//
//               // Product Details
//               // _buildLabelValue("ID", product.id ?? "-"),
//               _buildLabelValue("Name", product.name ?? "-"),
//               _buildLabelValue("Description", product.description ?? "-"),
//               // _buildLabelValue("Category", product.category ?? "-"),
//               _buildLabelValue("Price per Kg", "\$${product.pricePerKg ?? "-"}"),
//               _buildLabelValue("Total Stock", "${product.totalStockKg ?? "-"} Kg"),
//               _buildLabelValue("Reserved", "${product.reservedKg ?? "-"} Kg"),
//               _buildLabelValue("Sold", "${product.soldKg ?? "-"} Kg"),
//               _buildLabelValue("Seasonal Capacity", "${product.seasonalCapacity ?? "-"}"),
//               _buildLabelValue("SKU", product.productSKUs?.join(', ') ?? "-"),
//               _buildLabelValue("Status", product.status ?? "-"),
//               // _buildLabelValue("User ID", product.userId ?? "-"),
//               _buildLabelValue("Average Rating", "${product.averageRating ?? "-"}"),
//               _buildLabelValue("Rating Count", "${product.ratingCount ?? "-"}"),
//               _buildLabelValue("Ratings", product.ratings?.join(', ') ?? "-"),
//               _buildLabelValue("Notify", "${product.notify ?? false}"),
//               _buildLabelValue("Most Selling", "${product.isMostSelling ?? false}"),
//               _buildLabelValue(
//                 "Created At",
//                 product.createdAt != null ? DateFormat('dd/MM/yyyy, h:mm a').format(product.createdAt!) : "-",
//               ),
//               _buildLabelValue(
//                 "Updated At",
//                 product.updatedAt != null ? DateFormat('dd/MM/yyyy, h:mm a').format(product.updatedAt!) : "-",
//               ),
//               // _buildLabelValue("Barcode Value", product.barcodeValue ?? "-"),
//
//               // Nutrition Info
//               if (product.nutritionInfo != null) ...[
//                 Spacing.height(30),
//                 CommonText(
//                   text: "Nutrition Info :-",
//                   fontSize: AppDimensions.fontLarge,
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.buttonColor,
//                 ),
//                 Spacing.height(5),
//                 _buildLabelValue("Energy (kJ)", "${product.nutritionInfo?.energyKj ?? "-"} kJ"),
//                 _buildLabelValue("Protein", "${product.nutritionInfo?.proteinG ?? "-"} g"),
//                 _buildLabelValue("Carbohydrate", "${product.nutritionInfo?.carbohydrateG ?? "-"} g"),
//                 _buildLabelValue("Sugars", "${product.nutritionInfo?.sugarsG ?? "-"} g"),
//                 _buildLabelValue("Dietary Fiber", "${product.nutritionInfo?.dietaryFiberG ?? "-"} g"),
//                 _buildLabelValue("Sodium", "${product.nutritionInfo?.sodiumMg ?? "-"} mg"),
//                 _buildLabelValue("Serving Size", "${product.nutritionInfo?.servingSizeG ?? "-"} g"),
//               ],
//
//               if (product.barcodeImage != null) ...[
//                 Spacing.height(20),
//                 CommonText(
//                   text: "Barcode :",
//                   fontSize: AppDimensions.fontLarge,
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.buttonColor,
//                 ),
//                 Spacing.height(10),
//                 Container(
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(12.r),
//                     color: AppColors.gray,
//                   ),
//                   child: Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 23.w, vertical: 12.h),
//                     child: BarcodeImageWidget(
//                       barcodeBase64: product.barcodeImage ?? "",
//                     ),
//                   ),
//                 )
//                 // Image.network(ApiConstant.imageUrlPath + product.barcodeImage!),
//               ],
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildLabelValue(String label, String value) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 6.h),
//       child: RichText(
//         text: TextSpan(
//           children: [
//             TextSpan(
//               text: "$label: ",
//               style: TextStyle(
//                 fontSize: AppDimensions.fontXMedium,
//                 fontWeight: AppFontWeights.semiBold,
//                 color: AppColors.buttonColor,
//               ),
//             ),
//             TextSpan(
//               text: value,
//               style: TextStyle(
//                 fontSize: AppDimensions.fontXMedium,
//                 fontWeight: AppFontWeights.semiBold,
//                 color: AppColors.slateGray,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
/// Nutrition Info Card
library;

// if (product.nutritionInfo != null) ...[
//   Spacing.height(10),
//   Card(
//     color: AppColors.backGroundColor,
//     elevation: 3,
//     shadowColor: Colors.black,
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.circular(4.r),
//     ),
//     child: SizedBox(
//       width: double.infinity,
//       child: Padding(
//         padding: EdgeInsets.all(16.r),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             CommonText(
//               text: "Nutrition Info",
//               fontSize: AppDimensions.fontLarge,
//               fontWeight: AppFontWeights.black,
//               color: AppColors.buttonColor,
//             ),
//             Spacing.height(10),
//             _buildLabelValue("Energy (kJ)", "${product.nutritionInfo?.energyKj ?? "-"} kJ"),
//             _buildLabelValue("Protein", "${product.nutritionInfo?.proteinG ?? "-"} g"),
//             _buildLabelValue("Carbohydrate", "${product.nutritionInfo?.carbohydrateG ?? "-"} g"),
//             _buildLabelValue("Sugars", "${product.nutritionInfo?.sugarsG ?? "-"} g"),
//             _buildLabelValue("Dietary Fiber", "${product.nutritionInfo?.dietaryFiberG ?? "-"} g"),
//             _buildLabelValue("Sodium", "${product.nutritionInfo?.sodiumMg ?? "-"} mg"),
//             _buildLabelValue("Serving Size", "${product.nutritionInfo?.servingSizeG ?? "-"} g"),
//           ],
//         ),
//       ),
//     ),
//   ),
// ],
import 'package:ege_main_app/customer/models/home/get_all_product_model.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/background_container_screen.dart';
import 'package:ege_main_app/farmer/controller/products/farmer_products_controller.dart';
import 'package:ege_main_app/farmer/screen/product_details/farmer_product_order_details_dialog.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class FarmerProductAllDetailsScreen extends StatefulWidget {
  // final FarmerProductModel product;
  final String productId;

  const FarmerProductAllDetailsScreen({super.key, required this.productId});
  // const ProductAllDetailsScreen({super.key, required this.product});

  @override
  State<FarmerProductAllDetailsScreen> createState() => _FarmerProductAllDetailsScreenState();
}

class _FarmerProductAllDetailsScreenState extends State<FarmerProductAllDetailsScreen> {
  final FProductsController productsController = Get.put(FProductsController());

  @override
  void initState() {
    productsController.getProductById(widget.productId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray,
      appBar: FCommonAppBar(
        shadowColor: AppColors.borderColor,
        backgroundColor: AppColors.pinkMagenta,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.backGroundColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: productsController.getIdByProductData.value?.name ?? AppTexts.productDetails,
        // title: widget.product.name ?? "Product Details",
      ),
      body: BackgroundContainer(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(14.r),
          child: Obx(() {

            final product = productsController.getIdByProductData.value;

            if (productsController.isProductDetailsLoading.value) {
              return Center(
                child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(AppColors.pinkMagenta), backgroundColor: Colors.grey.shade50),
              );
            }

            if (product == null) {
              return const Center(child: Text(AppTexts.noProductFound));
            }

            return productsController.isProductUpdating.value ?
            Center(
              child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(AppColors.pinkMagenta), backgroundColor: Colors.grey.shade50),
            ) : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (product.images != null && product.images!.isNotEmpty)
                  Column(
                    children: product.images!.map((imageUrl) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: Card(
                          elevation: 4,
                          shadowColor: Colors.black26,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5.r),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Image.network(
                            imageUrl,
                            width: double.infinity,
                            height: 200.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                Card(
                  color: AppColors.backGroundColor,
                  elevation: 4,
                  shadowColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: Padding(
                      padding: EdgeInsets.all(16.r),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              style: TextStyle(
                                fontSize: AppDimensions.fontLarge,
                                fontWeight: AppFontWeights.black,
                                color: AppColors.buttonColor,
                              ),
                              children: [
                                const TextSpan(
                                  text: "${AppTexts.name}: ",
                                ),
                                TextSpan(
                                  text: product.name!.isNotEmpty ? "${product.name?[0].toUpperCase()}${product.name?.substring(1)}" : "",
                                  style:  TextStyle(
                                    decoration: TextDecoration.underline,
                                    fontSize: AppDimensions.fontLarge,
                                    fontWeight: AppFontWeights.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Spacing.height(10),
                          _buildLabelValue(AppTexts.description, product.description ?? "-"),
                          _editableCapacity(context, product),
                          Spacing.height(12),
                          _buildLabelValue(AppTexts.pricePerKg, "\$${product.pricePerKg ?? "-"}"),
                          _buildLabelValue(AppTexts.totalStock, "${product.totalStockKg ?? "-"} Kg"),
                          _buildLabelValue(AppTexts.sold, "${product.soldKg ?? "-"} Kg"),
                          // _buildLabelValue("Seasonal Capacity", "${product.seasonalCapacity ?? "-"}"),
                          _buildLabelValue(AppTexts.sKU, product.productSKUs?.join(', ') ?? "-"),
                          _buildLabelValue(AppTexts.status, product.status ?? "-"),
                          _buildLabelValue(AppTexts.averageRating, "${product.averageRating ?? "-"}"),
                          _buildLabelValue(AppTexts.ratingCount, "${product.ratingCount ?? "-"}"),
                          _buildLabelValue(AppTexts.notify, "${product.notify ?? false}"),
                          _buildLabelValue(AppTexts.mostSelling, "${product.isMostSelling ?? false}"),
                          _buildLabelValue(AppTexts.createdAt, product.createdAt != null ? DateFormat('dd/MM/yyyy, h:mm a').format(product.createdAt!) : "-",),
                          _buildLabelValue(AppTexts.updatedAt, product.updatedAt != null ? DateFormat('dd/MM/yyyy, h:mm a').format(product.updatedAt!) : "-",),
                        ],
                      ),
                    ),
                  ),
                ),
                /// Barcode Card
                if (product.barcodeImage != null) ...[
                  Spacing.height(10),
                  Card(
                    color: AppColors.backGroundColor,
                    elevation: 3,
                    shadowColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.r),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText(
                            text: AppTexts.barcode,
                            fontSize: AppDimensions.fontLarge,
                            fontWeight: AppFontWeights.black,
                            color: AppColors.buttonColor,
                          ),
                          Spacing.height(10),
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.r),
                              color: AppColors.gray,
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 23.w, vertical: 12.h),
                              child: BarcodeImageWidget(
                                barcodeBase64: product.barcodeImage ?? "",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            );
          },),
        ),
      ),
    );
  }

  Widget _editableCapacity(BuildContext context, GetAllProductModel product) {
    TextEditingController capacityController = TextEditingController(text: product.seasonalCapacity?.toString() ?? "");

    return Row(
      children: [
        CommonText(
          text: "${AppTexts.seasonalCapacity}:  ",
          fontSize: AppDimensions.fontMedium+2,
          fontWeight: AppFontWeights.bold,
          color: AppColors.buttonColor,
        ),
        CommonText(
          text: product.seasonalCapacity?.toString() ?? "-",
          fontSize: AppDimensions.fontXMedium,
          fontWeight: AppFontWeights.bold,
          color: AppColors.slateGray,
          decoration: TextDecoration.underline,
        ),
        Spacer(),
        InkWell(
          child: Icon(Icons.edit, color: AppColors.pinkMagenta,size: 22.sp),
          onTap: () {
            showDialog(
              context: context,
              builder: (ctx) {
                return AlertDialog(
                  backgroundColor: Colors.white,
                  title:CommonText(
                    text: AppTexts.seasonalCapacity,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.buttonColor,
                  ),
                  content: TextField(
                    controller: capacityController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: AppTexts.enterCapacity,
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: CommonText(
                        text: AppTexts.cancel,
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.semiBold,
                        color: AppColors.buttonColor,
                      ),
                    ),
                    ElevatedButton(
                      style: ButtonStyle(
                        shape: WidgetStateProperty.all(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),backgroundColor: WidgetStateProperty.all(AppColors.softPinkBackground),
                      ),
                      onPressed: () async {
                        double? newCapacity = double.tryParse(capacityController.text);
                        if (newCapacity != null) {

                          Navigator.pop(ctx);

                          productsController.updateProductData(
                            productId: product.id!,
                            fields: {"seasonalCapacity": newCapacity},
                          );

                          product.seasonalCapacity = newCapacity;

                           if (context.mounted) setState(() {});
                        }
                      },
                      child: CommonText(
                        text: AppTexts.save,
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.semiBold,
                        color: AppColors.pinkMagenta,
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildLabelValue(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "$label: ",
              style: TextStyle(
                fontSize: AppDimensions.fontXMedium,
                fontWeight: AppFontWeights.semiBold,
                color: AppColors.buttonColor,
              ),
            ),
            TextSpan(
              text: value,
              style: TextStyle(
                fontSize: AppDimensions.fontXMedium,
                fontWeight: AppFontWeights.semiBold,
                color: AppColors.slateGray,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


