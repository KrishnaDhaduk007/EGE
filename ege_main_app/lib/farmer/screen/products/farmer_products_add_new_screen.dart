// import 'dart:io';
//
// import 'package:dotted_border/dotted_border.dart';
// import 'package:dropdown_button2/dropdown_button2.dart';
// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/farmer/controller/products/farmer_products_controller.dart';
// import 'package:ege_main_app/farmer/screen/notifications/farmer_notifications_screen.dart';
// import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
// import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:permission_handler/permission_handler.dart';
//
// class ProductsAddNewScreen extends StatefulWidget {
//   const ProductsAddNewScreen({super.key});
//
//   @override
//   State<ProductsAddNewScreen> createState() => _ProductsAddNewScreenState();
// }
//
// class _ProductsAddNewScreenState extends State<ProductsAddNewScreen> {
//   final ProductsController productsController = Get.put(ProductsController());
//   File? _selectedImage;
//   final ImagePicker _picker = ImagePicker();
//
//   void _removeImage() {
//     setState(() {
//       _selectedImage = null;
//     });
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     // Set initial text if needed
//
//     productsController.controller.text =
//         "Carrots are a good source of vitamin A, from carotenoids, in particular beta-carotene, which is converted to vitamin A by the body. One medium carrot supplies more than the recommended dietary intake for a day. Carrots are also a source of dietary fiber. The main p...";
//   }
//
//   @override
//   void dispose() {
//     productsController.controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.gray,
//       appBar: FCommonAppBar(
//         shadowColor: AppColors.borderColor,
//         backgroundColor: AppColors.gray,
//         // leading: IconButton(
//         //   icon: Icon(
//         //     Icons.menu,
//         //     color: AppColors.buttonColor,
//         //   ),
//         //   onPressed: () {
//         //     // Get.to(SettingsScreen());
//         //   },
//         // ),
//         leading: Builder(
//           builder: (context) => IconButton(
//             icon: Icon(
//               Icons.menu,
//               color: AppColors.buttonColor,
//             ),
//             onPressed: () {
//               Scaffold.of(context).openDrawer();
//             },
//           ),
//         ),
//
//         title: '',
//         actions: [
//           getSvgImage('mail.svg', color: AppColors.buttonColor),
//           Spacing.width(12),
//           InkWell(
//             onTap: () {
//               Get.to(FNotificationsScreen());
//             },
//             child: getSvgImage(
//               'notification.svg',
//               color: AppColors.buttonColor,
//               height: 20,
//               width: 20,
//             ),
//           ),
//           Spacing.width(12),
//           getAssetImage("avatar.png", height: 35, width: 35),
//           Spacing.width(12),
//         ],
//       ),
//       drawer: const CommonDrawer(),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Padding(
//               padding: AppDimensions.paddingAllXMedium,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   CommonText(
//                     text: 'Add New Product',
//                     fontSize: AppDimensions.fontLarge,
//                     fontWeight: FontWeight.bold,
//                   ),
//                   Spacing.height(20),
//                   Container(
//                     decoration: BoxDecoration(
//                       color: AppColors.backGroundColor,
//                       borderRadius: BorderRadiusDirectional.circular(12),
//                     ),
//                     child: Padding(
//                       padding: EdgeInsets.all(16.r),
//                       child: Column(
//                         children: [
//                           Row(
//                             // crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               CommonText(
//                                 text: 'Product Image',
//                                 fontSize: 17,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               Spacing.width(5),
//                               Padding(
//                                 padding: EdgeInsets.only(top: 7.0.h),
//                                 child: getSvgImage("alert-circle.svg", color: AppColors.closeColor, height: 18, width: 18),
//                               )
//                             ],
//                           ),
//                           Spacing.height(10),
//                           CommonText(
//                             text: 'Select a product photo or drag and drop up to 5 photos at once here. Include min. 2 attractive photos to make the product more attractive to buyers.',
//                             fontSize: AppDimensions.fontMedium,
//                             fontWeight: AppFontWeights.medium,
//                             color: AppColors.slateGray,
//                           ),
//                           Spacing.height(20),
//                           // if (_selectedImage != null) ...[
//                           //   Container(
//                           //     width: double.infinity,
//                           //     height: 200.h,
//                           //     margin: const EdgeInsets.only(bottom: 16),
//                           //     decoration: BoxDecoration(
//                           //       borderRadius: BorderRadius.circular(12),
//                           //       boxShadow: [
//                           //         BoxShadow(
//                           //           color: Colors.grey.shade300,
//                           //           blurRadius: 8,
//                           //           offset: const Offset(0, 4),
//                           //         ),
//                           //       ],
//                           //     ),
//                           //     child: Stack(
//                           //       children: [
//                           //         ClipRRect(
//                           //           borderRadius: BorderRadius.circular(12),
//                           //           child: Image.file(
//                           //             _selectedImage!,
//                           //             width: double.infinity,
//                           //             height: 200,
//                           //             fit: BoxFit.cover,
//                           //           ),
//                           //         ),
//                           //         Positioned(
//                           //           top: 8,
//                           //           right: 8,
//                           //           child: GestureDetector(
//                           //             onTap: _removeImage,
//                           //             child: Container(
//                           //               padding: const EdgeInsets.all(6),
//                           //               decoration: const BoxDecoration(
//                           //                 color: Colors.red,
//                           //                 shape: BoxShape.circle,
//                           //               ),
//                           //               child: const Icon(
//                           //                 Icons.close,
//                           //                 color: Colors.white,
//                           //                 size: 16,
//                           //               ),
//                           //             ),
//                           //           ),
//                           //         ),
//                           //       ],
//                           //     ),
//                           //   ),
//                           // ],
//                           // Container(
//                           //   width: double.infinity,
//                           //   height: 200.h,
//                           //   margin: const EdgeInsets.only(bottom: 16),
//                           //   decoration: BoxDecoration(
//                           //     borderRadius: BorderRadius.circular(12),
//                           //     boxShadow: [
//                           //       BoxShadow(
//                           //         color: Colors.grey.shade300,
//                           //         blurRadius: 8,
//                           //         offset: const Offset(0, 4),
//                           //       ),
//                           //     ],
//                           //   ),
//                           //   child: ClipRRect(
//                           //     borderRadius: BorderRadius.circular(12),
//                           //     child: getAssetImage(
//                           //       "item_image.png",
//                           //       boxFit: BoxFit.cover,
//                           //     ),
//                           //   ),
//                           // ),
//                           Container(
//                             width: double.infinity,
//                             height: 200.h,
//                             margin: const EdgeInsets.only(bottom: 16),
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(12),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.grey.shade300,
//                                   blurRadius: 8,
//                                   offset: const Offset(0, 4),
//                                 ),
//                               ],
//                             ),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(12),
//                               child: _selectedImage != null
//                                   ? Image.file(
//                                 _selectedImage!,
//                                 fit: BoxFit.cover,
//                               )
//                                   : getAssetImage(
//                                 "item_image.png",
//                                 boxFit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                           GestureDetector(
//                             onTap: _pickImage,
//                             child: DottedBorder(
//                               color: Colors.grey.shade400,
//                               strokeWidth: 2,
//                               dashPattern: const [6, 3],
//                               borderType: BorderType.RRect,
//                               radius: Radius.circular(12.r),
//                               child: Container(
//                                 width: double.infinity,
//                                 height: 190,
//                                 padding: EdgeInsets.all(20.r),
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Container(
//                                       padding: EdgeInsets.all(16.r),
//                                       decoration: BoxDecoration(
//                                         color: Colors.grey.shade100,
//                                         borderRadius: BorderRadius.circular(8),
//                                       ),
//                                       child: Icon(
//                                         Icons.image_outlined,
//                                         size: 32,
//                                         color: Colors.grey.shade500,
//                                       ),
//                                     ),
//                                     Spacing.height(12),
//                                     CommonText(
//                                       text: 'Drop your image here, or',
//                                       fontSize: AppDimensions.fontMedium,
//                                       color: AppColors.slateGray,
//                                     ),
//                                     Spacing.height(4),
//                                     GestureDetector(
//                                       onTap: _pickImage,
//                                       child: CommonText(
//                                         text: 'select Click to browse',
//                                         fontSize: AppDimensions.fontMedium,
//                                         fontWeight: AppFontWeights.medium,
//                                         color: AppColors.pinkMagenta,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 12),
//                           Spacing.height(20),
//                           CommonText(
//                             text:
//                                 'The image format is .jpg .jpeg .png and a minimum size of 300 x 300px (For optimal images use a minimum size of 700 x 700 px).',
//                             fontSize: AppDimensions.fontMedium,
//                             fontWeight: AppFontWeights.medium,
//                             color: AppColors.slateGray,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   Spacing.height(20),
//                   Container(
//                     decoration: BoxDecoration(
//                       color: AppColors.backGroundColor,
//                       borderRadius: BorderRadiusDirectional.circular(12),
//                     ),
//                     child: Padding(
//                       padding: EdgeInsets.all(16.r),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             // crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               CommonText(
//                                 text: 'Product Information',
//                                 fontSize: 17,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               Spacing.width(5),
//                               Padding(
//                                 padding: EdgeInsets.only(top: 7.0.h),
//                                 child: getSvgImage("alert-circle.svg", color: AppColors.closeColor, height: 18, width: 18),
//                               )
//                             ],
//                           ),
//                           Spacing.height(24),
//                           CommonText(
//                             text: 'Product Name',
//                             fontSize: AppDimensions.fontXMedium,
//                             fontWeight: AppFontWeights.bold,
//                             color: AppColors.blueColor,
//                           ),
//                           Spacing.height(8),
//                           FCustomTextField(
//                             controller: productsController.productNameCtrl,
//                             hintText: 'Product Name',
//                             fillColor: AppColors.gray,
//                             fillColorCheck: true,
//                             focusedPrefixIconColor: AppColors.buttonColor,
//                             focusedBorderColor: Colors.transparent,
//                             keyboardType: TextInputType.name,
//                             validator: (value) {
//                               if (value == null || value.isEmpty) {
//                                 return 'Please enter product name';
//                               }
//                               return null;
//                             },
//                           ),
//                           Spacing.height(15),
//                           CommonText(
//                             text: 'Total Available Stock(in kg)',
//                             fontSize: AppDimensions.fontXMedium,
//                             fontWeight: AppFontWeights.bold,
//                             color: AppColors.blueColor,
//                           ),
//                           Spacing.height(8),
//                           FCustomTextField(
//                             controller: productsController.kgCtrl,
//                             hintText: '300',
//                             fillColor: AppColors.gray,
//                             fillColorCheck: true,
//                             focusedPrefixIconColor: AppColors.buttonColor,
//                             focusedBorderColor: Colors.transparent,
//                             keyboardType: TextInputType.name,
//                             validator: (value) {
//                               if (value == null || value.isEmpty) {
//                                 return 'Please enter value';
//                               }
//                               return null;
//                             },
//                           ),
//                           Spacing.height(15),
//                           CommonText(
//                             text: 'Seasonal Capacity(in kg)',
//                             fontSize: AppDimensions.fontXMedium,
//                             fontWeight: AppFontWeights.bold,
//                             color: AppColors.blueColor,
//                           ),
//                           Spacing.height(8),
//                           FCustomTextField(
//                             controller: productsController.seasonalCapacityCtrl,
//                             hintText: '5000',
//                             fillColor: AppColors.gray,
//                             fillColorCheck: true,
//                             focusedPrefixIconColor: AppColors.buttonColor,
//                             focusedBorderColor: Colors.transparent,
//                             keyboardType: TextInputType.name,
//                             validator: (value) {
//                               if (value == null || value.isEmpty) {
//                                 return 'Please enter value';
//                               }
//                               return null;
//                             },
//                           ),
//                           Spacing.height(15),
//                           CommonText(
//                             text: 'Product SKU',
//                             fontSize: AppDimensions.fontXMedium,
//                             fontWeight: AppFontWeights.bold,
//                             color: AppColors.blueColor,
//                           ),
//                           Spacing.height(8),
//                           FCustomTextField(
//                             controller: productsController.carrotsCtrl,
//                             hintText: 'Carrots',
//                             fillColor: AppColors.gray,
//                             fillColorCheck: true,
//                             focusedPrefixIconColor: AppColors.buttonColor,
//                             focusedBorderColor: Colors.transparent,
//                             keyboardType: TextInputType.name,
//                             validator: (value) {
//                               if (value == null || value.isEmpty) {
//                                 return 'Please enter value';
//                               }
//                               return null;
//                             },
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   Spacing.height(20),
//                   Container(
//                     decoration: BoxDecoration(
//                       color: AppColors.backGroundColor,
//                       borderRadius: BorderRadiusDirectional.circular(12),
//                     ),
//                     child: Padding(
//                       padding: EdgeInsets.all(16.r),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             // crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               CommonText(
//                                 text: 'Detail Product',
//                                 fontSize: 17,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               Spacing.width(5),
//                               Padding(
//                                 padding: EdgeInsets.only(top: 7.0.h),
//                                 child: getSvgImage("alert-circle.svg", color: AppColors.closeColor, height: 18, width: 18),
//                               )
//                             ],
//                           ),
//                           Spacing.height(24),
//                           Row(
//                             children: [
//                               CommonText(
//                                 text: 'Description',
//                                 fontSize: AppDimensions.fontXMedium,
//                                 fontWeight: AppFontWeights.bold,
//                                 color: AppColors.blueColor,
//                               ),
//                               Spacer(),
//                               CommonText(
//                                 text: '${productsController.controller.text.length}/${productsController.maxLength}',
//                                 fontSize: AppDimensions.fontMedium,
//                                 fontWeight: AppFontWeights.bold,
//                                 color: AppColors.slateGray,
//                               ),
//                             ],
//                           ),
//                           Spacing.height(7),
//                           Container(
//                             decoration: BoxDecoration(
//                               border: Border.all(color: Colors.grey.shade300),
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: TextField(
//                               controller: productsController.controller,
//                               maxLines: 8, // Allow multiple lines
//                               minLines: 8, // Minimum height
//                               maxLength: productsController.maxLength,
//                               decoration: InputDecoration(
//                                 contentPadding: EdgeInsets.all(12),
//                                 border: InputBorder.none,
//                                 counterText: '',
//                                 counterStyle: TextStyle(
//                                   color: Colors.grey.shade600,
//                                   fontSize: 12,
//                                 ),
//                               ),
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: Colors.black87,
//                                 height: 1.4,
//                               ),
//                               onChanged: (text) {
//                                 setState(() {
//                                   // This will update the character counter
//                                 });
//                               },
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               decoration: BoxDecoration(
//                 color: AppColors.backGroundColor,
//                 borderRadius: BorderRadiusDirectional.circular(12),
//               ),
//               child: Padding(
//                 padding: EdgeInsets.all(16.r),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       child: CommonButton(
//                         text: 'Discard',
//                         backgroundColor: Colors.transparent,
//                         textColor: AppColors.pinkMagenta,
//                         borderColor: AppColors.lightGray,
//                         onPressed: () {},
//                       ),
//                     ),
//                     Spacing.width(12),
//                     Expanded(
//                       child: CommonButton(
//                         text: 'Save',
//                         backgroundColor: AppColors.pinkMagenta,
//                         textColor: AppColors.backGroundColor,
//                         onPressed: () {},
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Future<void> _pickImage() async {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (BuildContext context) {
//         return Container(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               CommonText(
//                 text: 'Select Image Source',
//                 fontSize: AppDimensions.fontXMedium,
//                 fontWeight: FontWeight.bold,
//               ),
//               Spacing.height(20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   _buildImageSourceOption(
//                     icon: Icons.camera_alt,
//                     label: 'Camera',
//                     onTap: () => _getImage(ImageSource.camera),
//                   ),
//                   _buildImageSourceOption(
//                     icon: Icons.photo_library,
//                     label: 'Gallery',
//                     onTap: () => _getImage(ImageSource.gallery),
//                   ),
//                 ],
//               ),
//               Spacing.height(20),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildImageSourceOption({
//     required IconData icon,
//     required String label,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               color: Colors.blue.shade50,
//               borderRadius: BorderRadius.circular(15),
//               border: Border.all(color: Colors.blue.shade200),
//             ),
//             child: Icon(
//               icon,
//               size: 40,
//               color: Colors.blue.shade600,
//             ),
//           ),
//           Spacing.height(8),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 16,
//               color: Colors.grey.shade700,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Future<void> _getImage(ImageSource source) async {
//   //   Navigator.pop(context);
//   //   try {
//   //     final XFile? pickedFile = await _picker.pickImage(
//   //       source: source,
//   //       maxWidth: 800,
//   //       maxHeight: 800,
//   //       imageQuality: 85,
//   //     );
//   //
//   //     if (pickedFile != null) {
//   //       setState(() {
//   //         _selectedImage = File(pickedFile.path);
//   //       });
//   //     }
//   //   } catch (e) {
//   //     print("Error picking image:${e}");
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       SnackBar(
//   //         content: Text('Error picking image: $e'),
//   //         backgroundColor: Colors.red,
//   //       ),
//   //     );
//   //   }
//   // }
//   Future<void> _getImage(ImageSource source) async {
//     Navigator.pop(context);
//     try {
//       PermissionStatus permissionStatus;
//
//       if (source == ImageSource.camera) {
//         permissionStatus = await Permission.camera.request();
//       } else {
//         if (Platform.isAndroid && Platform.version.contains('13')) {
//
//           permissionStatus = await Permission.photos.request();
//         } else {
//           permissionStatus = await Permission.storage.request();
//         }
//       }
//
//       if (!permissionStatus.isGranted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Permission denied')),
//         );
//         return;
//       }
//
//       final XFile? pickedFile = await _picker.pickImage(
//
//         // source: source,
//         // maxWidth: 800,
//         // maxHeight: 800,
//         // imageQuality: 85,
//         source: source,
//         maxWidth: 600,
//         maxHeight: 600,
//         imageQuality: 70,
//       );
//
//       if (pickedFile != null) {
//         setState(() {
//           _selectedImage = File(pickedFile.path);
//         });
//       }
//     } catch (e) {
//       print("Error picking image: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Error picking image: $e'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
//
//   Future<void> _getImage1(ImageSource source) async {
//     Navigator.pop(context);
//     try {
//       final permissionStatus = source == ImageSource.camera
//           ? await Permission.camera.request()
//           : await Permission.photos.request();
//
//       // if (!permissionStatus.isGranted) {
//       //   ScaffoldMessenger.of(context).showSnackBar(
//       //     SnackBar(content: Text('Permission denied')),
//       //   );
//       //   return;
//       // }
//
//       final XFile? pickedFile = await _picker.pickImage(
//         source: source,
//         maxWidth: 800,
//         maxHeight: 800,
//         imageQuality: 85,
//       );
//
//       if (pickedFile != null) {
//         setState(() {
//           _selectedImage = File(pickedFile.path);
//         });
//       }
//     } catch (e) {
//       print("Error picking image: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Error picking image: $e'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
// }
import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:ege_main_app/customer/controller/home/home_controller.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/controller/products/farmer_products_controller.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../background_container_screen.dart';

class FarmerProductsAddNewScreen extends StatefulWidget {
  const FarmerProductsAddNewScreen({super.key});

  @override
  State<FarmerProductsAddNewScreen> createState() => _FarmerProductsAddNewScreenState();
}

class _FarmerProductsAddNewScreenState extends State<FarmerProductsAddNewScreen> {
  final FProductsController productsController = Get.put(FProductsController());
  final HomeController homeController = Get.put(HomeController());
  final _formKey = GlobalKey<FormState>();
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    homeController.getAllCategory();
  }

  @override
  void dispose() {
    productsController.productNameCtrl.dispose();
    productsController.kgCtrl.dispose();
    productsController.seasonalCapacityCtrl.dispose();
    productsController.carrotsCtrl.dispose();
    productsController.descriptionController.dispose();
    super.dispose();
  }

  void _updateFormValidation() {
    productsController.validateForm(
      categoryId: homeController.selectedCategoryId.value,
      image: _selectedImage,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray,
      appBar: FCommonAppBar(
        shadowColor: AppColors.borderColor,
        backgroundColor: AppColors.pinkMagenta,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(
              Icons.menu,
              color: AppColors.backGroundColor,//AppColors.buttonColor,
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
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Padding(
                  padding: AppDimensions.paddingAllXMedium,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonText(
                        text: 'Add New Product',
                        fontSize: AppDimensions.fontLarge,
                        fontWeight: FontWeight.bold,
                        color: AppColors.backGroundColor,
                      ),
                      Spacing.height(20),
                      Container(
                        decoration: BoxDecoration(
                            color: AppColors.backGroundColor,
                            borderRadius: BorderRadiusDirectional.circular(12.r)),
                        child: Padding(
                          padding: EdgeInsets.all(16.r),
                          child: Column(
                            children: [
                              Row(
                                // crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CommonText(
                                      text: 'Product Image',
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold),
                                  Spacing.width(5),
                                  Padding(
                                      padding: EdgeInsets.only(top: 7.0.h),
                                      child: getSvgImage(ImagePath.alertCircleSvg,
                                          color: AppColors.closeColor,
                                          height: 18,
                                          width: 18))
                                ],
                              ),
                              Spacing.height(10),
                              CommonText(
                                  text: 'Select a product photo or drag and drop up to 5 photos at once here. Include min. 2 attractive photos to make the product more attractive to buyers.',
                                  fontSize: AppDimensions.fontMedium,
                                  fontWeight: AppFontWeights.medium,
                                  color: AppColors.slateGray),
                              Spacing.height(20),
                              Container(
                                width: double.infinity,
                                height: 200.h,
                                margin: const EdgeInsets.only(bottom: 16),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.shade300,
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: _selectedImage != null
                                      ? Image.file(_selectedImage!, fit: BoxFit.cover,)
                                      : getAssetImage("item_image.png", boxFit: BoxFit.cover,),
                                ),
                              ),
                              // GestureDetector(
                              //   onTap: _pickImage,
                              //   child: DottedBorder(
                              //     color: Colors.grey.shade400,
                              //     strokeWidth: 2,
                              //     dashPattern: const [6, 3],
                              //     borderType: BorderType.RRect,
                              //     radius: Radius.circular(12.r),
                              //     child: Container(
                              //       width: double.infinity,
                              //       height: 190,
                              //       padding: EdgeInsets.all(20.r),
                              //       child: Column(
                              //         mainAxisAlignment: MainAxisAlignment.center,
                              //         children: [
                              //           Container(
                              //             padding: EdgeInsets.all(16.r),
                              //             decoration: BoxDecoration(
                              //               color: Colors.grey.shade100,
                              //               borderRadius: BorderRadius.circular(8),
                              //             ),
                              //             child: Icon(
                              //               Icons.image_outlined,
                              //               size: 32,
                              //               color: Colors.grey.shade500,
                              //             ),
                              //           ),
                              //           Spacing.height(12),
                              //           CommonText(
                              //             text: 'Drop your image here, or',
                              //             fontSize: AppDimensions.fontMedium,
                              //             color: AppColors.slateGray,
                              //           ),
                              //           Spacing.height(4),
                              //           GestureDetector(
                              //             onTap: _pickImage,
                              //             child: CommonText(
                              //               text: 'Click to browse',
                              //               fontSize: AppDimensions.fontMedium,
                              //               fontWeight: AppFontWeights.medium,
                              //               color: AppColors.pinkMagenta,
                              //             ),
                              //           ),
                              //         ],
                              //       ),
                              //     ),
                              //   ),
                              // ),
                              GestureDetector(
                                onTap: _pickImage,
                                child: DottedBorder(
                                  color: Colors.grey.shade400,
                                  // options: RoundedRectDottedBorderOptions(
                                  //   radius: Radius.circular(12.r),
                                  //   strokeWidth: 2,
                                  //   dashPattern: const [6, 3],
                                  //   color: Colors.grey.shade400,
                                  // ),
                                  strokeWidth: 2,
                                  dashPattern: const [6, 3],
                                  borderType: BorderType.RRect,
                                  radius: Radius.circular(12.r),
                                  child: Container(
                                    width: double.infinity,
                                    height: 190,
                                    padding: EdgeInsets.all(20.r),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(16.r),
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade100,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Icon(
                                            Icons.image_outlined,
                                            size: 32,
                                            color: Colors.grey.shade500,
                                          ),
                                        ),
                                        Spacing.height(12),
                                        CommonText(
                                          text: 'Drop your image here, or',
                                          fontSize: AppDimensions.fontMedium,
                                          color: AppColors.slateGray,
                                        ),
                                        Spacing.height(4),
                                        GestureDetector(
                                          onTap: _pickImage,
                                          child: CommonText(
                                            text: 'Click to browse',
                                            fontSize: AppDimensions.fontMedium,
                                            fontWeight: AppFontWeights.medium,
                                            color: AppColors.pinkMagenta,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Spacing.height(20),
                              CommonText(
                                text: 'The image format is .jpg .jpeg .png and a minimum size of 300 x 300px (For optimal images use a minimum size of 700 x 700 px).',
                                fontSize: AppDimensions.fontMedium,
                                fontWeight: AppFontWeights.medium,
                                color: AppColors.slateGray,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Spacing.height(20),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.backGroundColor,
                          borderRadius: BorderRadiusDirectional.circular(12),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(16.r),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                // crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CommonText(
                                    text: 'Product Information',
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  Spacing.width(5),
                                  Padding(
                                    padding: EdgeInsets.only(top: 7.0.h),
                                    child: getSvgImage(ImagePath.alertCircleSvg,
                                        color: AppColors.closeColor,
                                        height: 18,
                                        width: 18),
                                  )
                                ],
                              ),
                              Spacing.height(24),
                              CommonText(
                                text: 'Product Name',
                                fontSize: AppDimensions.fontXMedium,
                                fontWeight: AppFontWeights.bold,
                                color: AppColors.blueColor,
                              ),
                              Spacing.height(8),
                              FCustomTextField(
                                controller: productsController.productNameCtrl,
                                hintText: AppTexts.productName,
                                fillColor: AppColors.gray,
                                fillColorCheck: true,
                                focusedPrefixIconColor: AppColors.buttonColor,
                                focusedBorderColor: Colors.transparent,
                                keyboardType: TextInputType.name,
                                onChanged: (val) => _updateFormValidation(),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return AppTexts.pleaseEnterProductName;
                                  }
                                  return null;
                                },
                              ),
                              Spacing.height(15),
                              CommonText(
                                text: AppTexts.totalAvailableStockInKg,
                                fontSize: AppDimensions.fontXMedium,
                                fontWeight: AppFontWeights.bold,
                                color: AppColors.blueColor,
                              ),
                              Spacing.height(8),
                              FCustomTextField(
                                controller: productsController.kgCtrl,
                                hintText: '300',
                                fillColor: AppColors.gray,
                                fillColorCheck: true,
                                focusedPrefixIconColor: AppColors.buttonColor,
                                focusedBorderColor: Colors.transparent,
                                keyboardType: TextInputType.number,
                                onChanged: (val) => _updateFormValidation(),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return AppTexts.pleaseEnterValue;
                                  }
                                  return null;
                                },
                              ),
                              Spacing.height(15),
                              CommonText(
                                text: AppTexts.seasonalCapacityInKg,
                                fontSize: AppDimensions.fontXMedium,
                                fontWeight: AppFontWeights.bold,
                                color: AppColors.blueColor,
                              ),
                              Spacing.height(8),
                              FCustomTextField(
                                controller: productsController.seasonalCapacityCtrl,
                                hintText: '5000',
                                fillColor: AppColors.gray,
                                fillColorCheck: true,
                                focusedPrefixIconColor: AppColors.buttonColor,
                                focusedBorderColor: Colors.transparent,
                                keyboardType: TextInputType.number,
                                onChanged: (val) => _updateFormValidation(),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter value';
                                  }
                                  return null;
                                },
                              ),
                              Spacing.height(15),
                              CommonText(
                                text: 'Product SKU',
                                fontSize: AppDimensions.fontXMedium,
                                fontWeight: AppFontWeights.bold,
                                color: AppColors.blueColor,
                              ),
                              Spacing.height(8),
                              FCustomTextField(
                                controller: productsController.carrotsCtrl,
                                hintText: AppTexts.carrots,
                                fillColor: AppColors.gray,
                                fillColorCheck: true,
                                focusedPrefixIconColor: AppColors.buttonColor,
                                focusedBorderColor: Colors.transparent,
                                keyboardType: TextInputType.name,
                                onChanged: (val) => _updateFormValidation(),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter value';
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      Spacing.height(20),
                      CommonText(
                        text: 'Select Category',
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.blueColor,
                      ),
                      Spacing.height(8),
                      Obx(() => Container(
                        height: 55.h,
                        decoration: BoxDecoration(
                          color: AppColors.backGroundColor,
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(color: Colors.grey[300]!, width: 1),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: homeController.selectedCategoryId.value.isNotEmpty
                                ? homeController.selectedCategoryId.value
                                : null,
                            isExpanded: true,
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                            items: homeController.categoryList.map((category) {
                              return DropdownMenuItem<String>(
                                value: category.id,
                                child: Text(category.name??""),
                              );
                            }).toList(),
                            onChanged: (String? selectedId) {
                              if (selectedId != null) {
                                final selected = homeController.categoryList.firstWhere((cat) => cat.id == selectedId);

                                homeController.selectedCategoryId.value = selected.id??"";
                                homeController.selectedCategoryName.value = selected.name??"";

                                _updateFormValidation();

                                // print('Selected Category ID: ${selected.id}');
                                // print('Selected Category Name: ${selected.name}');
                              }
                            },
                          ),
                        ),
                      )),
                      Spacing.height(20),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.backGroundColor,
                          borderRadius: BorderRadiusDirectional.circular(12),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(16.r),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                // crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CommonText(
                                    text: 'Detail Product',
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  Spacing.width(5),
                                  Padding(
                                    padding: EdgeInsets.only(top: 7.0.h),
                                    child: getSvgImage(ImagePath.alertCircleSvg, color: AppColors.closeColor, height: 18.h, width: 18.w),
                                  )
                                ],
                              ),
                              Spacing.height(24),
                              Row(
                                children: [
                                  CommonText(
                                    text: 'Description',
                                    fontSize: AppDimensions.fontXMedium,
                                    fontWeight: AppFontWeights.bold,
                                    color: AppColors.blueColor,
                                  ),
                                  Spacer(),
                                  CommonText(
                                    text:
                                    '${productsController.descriptionController.text.length}/${productsController.maxLength}',
                                    fontSize: AppDimensions.fontMedium,
                                    fontWeight: AppFontWeights.bold,
                                    color: AppColors.slateGray,
                                  ),
                                ],
                              ),
                              Spacing.height(7),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey.shade300),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: TextFormField(
                                  controller: productsController.descriptionController,
                                  maxLines: 8,
                                  minLines: 8,
                                  maxLength: productsController.maxLength,
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.all(12),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                        color: AppColors.lightXGray,
                                        width: 1.w,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                        color: AppColors.pinkMagenta,
                                        width: 1.2,
                                      ),
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                        color: Colors.grey.shade300,
                                        width: 1,
                                      ),
                                    ),
                                    counterText: '',
                                    counterStyle: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: 12,
                                    ),
                                  ),
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black87,
                                    height: 1.4,
                                  ),
                                  onChanged: (text) => _updateFormValidation(),
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return "Please enter product description";
                                    }
                                    if (value.length < 10) {
                                      return "Description must be at least 10 characters";
                                    }
                                    return null;
                                  },
                                ),

                                // TextField(
                                //   controller: productsController.descriptionController,
                                //   maxLines: 8, // Allow multiple lines
                                //   minLines: 8, // Minimum height
                                //   maxLength: productsController.maxLength,
                                //   decoration: InputDecoration(
                                //     contentPadding: EdgeInsets.all(12),
                                //     enabledBorder: OutlineInputBorder(
                                //       borderRadius: BorderRadius.circular(50.r),
                                //       borderSide: BorderSide(
                                //         color: AppColors.lightXGray,
                                //         width: 1.w,
                                //       ),
                                //     ),
                                //     focusedBorder: OutlineInputBorder(
                                //       borderRadius: BorderRadius.circular(8),
                                //       borderSide: BorderSide(
                                //         color: AppColors.pinkMagenta,
                                //         width: 1.2,
                                //       ),
                                //     ),
                                //     border: OutlineInputBorder(
                                //       borderRadius: BorderRadius.circular(8),
                                //       borderSide: BorderSide(
                                //         color: Colors.grey.shade300,
                                //         width: 1,
                                //       ),
                                //     ),
                                //     // border: InputBorder.none,
                                //     counterText: '',
                                //     counterStyle: TextStyle(
                                //       color: Colors.grey.shade600,
                                //       fontSize: 12,
                                //     ),
                                //   ),
                                //   style: TextStyle(
                                //     fontSize: 14,
                                //     color: Colors.black87,
                                //     height: 1.4,
                                //   ),
                                //   onChanged: (text) => _updateFormValidation(),
                                //   // onChanged: (text) {
                                //   //   setState(() {});
                                //   // },
                                // ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.backGroundColor,
                    borderRadius: BorderRadiusDirectional.circular(12),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(16.r),
                    child: Row(
                      children: [
                        Expanded(
                          child: CommonButton(
                            text: 'Discard',
                            backgroundColor: Colors.transparent,
                            textColor: AppColors.pinkMagenta,
                            borderColor: AppColors.lightGray,
                            onPressed: () {
                              Get.back();
                            },
                          ),
                        ),
                        Spacing.width(12),
                        Obx(() => Expanded(
                          child: CommonButton(
                            text: 'Save',
                            backgroundColor: productsController.isSaveEnabled.value
                                ? AppColors.pinkMagenta
                                : AppColors.lightPinkMagenta,
                            textColor: AppColors.backGroundColor,
                            isLoading: productsController.addNewProLoading.value,
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {

                                if (homeController.selectedCategoryId.value.isEmpty) {
                                  Constant().showCommonSnackBar(message: "Please select a category", isError: true);

                                  return;
                                }

                                final totalStock = double.tryParse(productsController.kgCtrl.text) ?? 0;
                                final seasonalCapacity = double.tryParse(productsController.seasonalCapacityCtrl.text) ?? 0;
                                
                                if (totalStock > seasonalCapacity) {
                                  print("Available stock ($totalStock kg) cannot exceed seasonal capacity ($seasonalCapacity kg)");
                                  Constant().showCommonSnackBar(
                                    message: "Available stock ($totalStock kg) cannot exceed seasonal capacity ($seasonalCapacity kg)",
                                    isError: true
                                  );
                                  return;
                                }

                                if (_selectedImage != null) {
                                  productsController.addProductData(
                                    imagePath: _selectedImage!.path,
                                    fields: {
                                      'name': productsController.productNameCtrl.text,
                                      'total_stock_kg': productsController.kgCtrl.text,
                                      'seasonalCapacity': productsController.seasonalCapacityCtrl.text,
                                      'reserved_kg': '80',
                                      'price_per_kg': '15',
                                      'description': productsController.descriptionController.text,
                                      'category': homeController.selectedCategoryId.value,
                                      "productSKUs": productsController.carrotsCtrl.text,
                                    },
                                  );

                                } else {
                                  Constant().showCommonSnackBar(message: "Please select a product image", isError: true);
                                }
                              } else {
                                Constant().showCommonSnackBar(message: "Please fill all required fields", isError: true);
                              }
                            },
                          ),
                        ))
                        // Expanded(
                        //   child: CommonButton(
                        //     text: 'Save',
                        //     backgroundColor: AppColors.lightPinkMagenta,
                        //     // backgroundColor: AppColors.pinkMagenta,
                        //     textColor: AppColors.backGroundColor,
                        //       onPressed: () {
                        //       print("category===${homeController.selectedCategoryId.value }");
                        //         if (_selectedImage != null) {
                        //           /// todo: remove after resolved
                        //         productsController.addProductData(
                        //             imagePath: _selectedImage!.path,
                        //             fields: {
                        //               'name': productsController.productNameCtrl.text,
                        //               'total_stock_kg': productsController.kgCtrl.text,
                        //               'seasonalCapacity': productsController.seasonalCapacityCtrl.text,
                        //               'reserved_kg': '80',
                        //               'price_per_kg': '15',
                        //               'description': productsController.descriptionController.text,
                        //               'category': homeController.selectedCategoryId.value,
                        //               "productSKUs" : productsController.carrotsCtrl.text,
                        //               // 'images': ,
                        //               // 'status': 'Available',
                        //               // 'source_location': 'Nashik, Maharashtra',
                        //               // 'carbon_footprint': jsonEncode({
                        //               //   "rating": 4,
                        //               //   "tag": "Moderate Emissions"
                        //               // }),
                        //               // 'nutrition_info': jsonEncode({
                        //               //   "energy_kJ": 160,
                        //               //   "protein_g": 1.1,
                        //               //   "carbohydrate_g": 9.3,
                        //               //   "sugars_g": 4.2,
                        //               //   "dietary_fiber_g": 1.7,
                        //               //   "sodium_mg": 4,
                        //               //   "serving_size_g": 100
                        //               // }),
                        //             },
                        //           );
                        //         } else {
                        //           ScaffoldMessenger.of(context).showSnackBar(
                        //             const SnackBar(content: Text('Please select a product image')),
                        //           );
                        //         }
                        //       }
                        //
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pickImage() async {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CommonText(
                text: 'Select Image Source',
                fontSize: AppDimensions.fontXMedium,
                fontWeight: FontWeight.bold,
              ),
              Spacing.height(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildImageSourceOption(
                    icon: Icons.camera_alt,
                    label: 'Camera',
                    onTap: () => _getImage(ImageSource.camera),
                  ),
                  _buildImageSourceOption(
                    icon: Icons.photo_library,
                    label: 'Gallery',
                    onTap: () => _getImage(ImageSource.gallery),
                  ),
                ],
              ),
              Spacing.height(20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildImageSourceOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.blue.shade200),
            ),
            child: Icon(
              icon,
              size: 40,
              color: Colors.blue.shade600,
            ),
          ),
          Spacing.height(8),
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _getImage(ImageSource source) async {
    try {
      PermissionStatus permissionStatus;

      if (source == ImageSource.camera) {
        permissionStatus = await Permission.camera.request();
      } else {
        if (Platform.isAndroid && Platform.version.contains('13')) {
          permissionStatus = await Permission.photos.request();
        } else {
          permissionStatus = await Permission.storage.request();
        }
      }

      if (!permissionStatus.isGranted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Permission denied')),
        );
        return;
      }

      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        maxWidth: 600,
        maxHeight: 600,
        imageQuality: 70,
      );

      Navigator.pop(context);

      if (pickedFile != null && pickedFile.path.isNotEmpty) {
        final file = File(pickedFile.path);
        if (await file.exists()) {
          setState(() {
            _selectedImage = file;
          });

          _updateFormValidation();
        } else {
          print("Image file doesn't exist at path: ${file.path}");
        }
      } else {
        print("PickedFile is null or empty path");
      }
    } catch (e) {
      print("Error picking image: $e");
      Constant().showCommonSnackBar(message: "$e");

    }
  }
}
