// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../utils/colors.dart';
//
// class WebCustomerHomeScreen extends StatefulWidget {
//   const WebCustomerHomeScreen({super.key});
//
//   @override
//   State<WebCustomerHomeScreen> createState() => _WebCustomerHomeScreenState();
// }
//
// class _WebCustomerHomeScreenState extends State<WebCustomerHomeScreen> {
//   int cartCount = 2;
//   int notificationCount = 5;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//
//       backgroundColor:AppColors.backGroundColor,
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             _buildHeader(),
//             _buildHeroSection(),
//             _buildFlashSaleSection(),
//             _buildCategoriesSection(),
//             _buildFooter(),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildHeader() {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
//       decoration: BoxDecoration(
//         color: AppColors.backGroundColor,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             spreadRadius: 1,
//             blurRadius: 5,
//             offset: Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 30,
//                 height: 30,
//                 decoration: BoxDecoration(
//                   color: AppColors.pinkMagenta,//Colors.green,
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(Icons.eco, color: Colors.white, size: 20),
//               ),
//               SizedBox(width: 8),
//               Text(
//                 'EOE',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black,
//                 ),
//               ),
//             ],
//           ),
//           Spacer(),
//           Expanded(
//             flex: 2,
//             child: Container(
//               height: 40,
//               decoration: BoxDecoration(
//                 color: Colors.grey[100],
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: TextField(
//                 decoration: InputDecoration(
//                   hintText: 'Search...',
//                   border: InputBorder.none,
//                   contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
//                   suffixIcon: Icon(Icons.search, color: Colors.grey),
//                 ),
//               ),
//             ),
//           ),
//           Spacer(),
//           Row(
//             children: [
//               _buildIconWithBadge(Icons.notifications_outlined, notificationCount, Colors.red),
//               SizedBox(width: 15),
//               _buildIconWithBadge(Icons.shopping_cart_outlined, cartCount, Colors.green),
//               SizedBox(width: 15),
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//                 decoration: BoxDecoration(
//                   color: Colors.black,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Text(
//                   'Join',
//                   style: TextStyle(color:AppColors.backGroundColor, fontSize: 14),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildIconWithBadge(IconData icon, int count, Color badgeColor) {
//     return Stack(
//       children: [
//         Icon(icon, size: 24, color: Colors.black),
//         if (count > 0)
//           Positioned(
//             right: 0,
//             top: 0,
//             child: Container(
//               padding: EdgeInsets.all(2),
//               decoration: BoxDecoration(
//                 color: badgeColor,
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               constraints: BoxConstraints(
//                 minWidth: 16,
//                 minHeight: 16,
//               ),
//               child: Text(
//                 count.toString(),
//                 style: TextStyle(
//                   color:AppColors.backGroundColor,
//                   fontSize: 10,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ),
//           ),
//       ],
//     );
//   }
//
//   Widget _buildHeroSection() {
//     return Container(
//       height: 400,
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             Color(0xFFE8F5E8),
//             Color(0xFFF0F8E8),
//           ],
//         ),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             flex: 1,
//             child: Padding(
//               padding: EdgeInsets.all(60),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     'Save planet',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: Colors.grey[600],
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   Text(
//                     'Order carbon\nimpacted products',
//                     style: TextStyle(
//                       fontSize: 42,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.green[700],
//                       height: 1.2,
//                     ),
//                   ),
//                   SizedBox(height: 30),
//                   Container(
//                     padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
//                     decoration: BoxDecoration(
//                       color: Colors.black,
//                       borderRadius: BorderRadius.circular(25),
//                     ),
//                     child: Text(
//                       'EXPLORE',
//                       style: TextStyle(
//                         color: AppColors.backGroundColor,
//                         fontWeight: FontWeight.bold,
//                         letterSpacing: 1,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Expanded(
//             flex: 1,
//             child: Container(
//               decoration: BoxDecoration(
//                 image: DecorationImage(
//                   image: NetworkImage('https://images.unsplash.com/photo-1542838132-92c53300491e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80'),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildFlashSaleSection() {
//     return Container(
//       padding: EdgeInsets.all(40),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Text(
//                 'Flash Sale',
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(width: 10),
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                 decoration: BoxDecoration(
//                   color: Colors.red,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Text(
//                   'SALE',
//                   style: TextStyle(
//                     color:AppColors.backGroundColor,
//                     fontSize: 10,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//               Spacer(),
//               Text(
//                 'View all',
//                 style: TextStyle(
//                   color: Colors.grey[600],
//                   fontSize: 14,
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 20),
//           _buildProductGrid(),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildProductGrid() {
//     final products = [
//       {
//         'name': 'Tomato',
//         'price': 4.00,
//         'image': 'https://images.unsplash.com/photo-1546470427-e0680b7c6e3c?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80',
//         'discount': '20% OFF',
//       },
//       {
//         'name': 'Chili',
//         'price': 10.00,
//         'image': 'https://images.unsplash.com/photo-1583454110551-21f2fa2afe61?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80',
//         'discount': '15% OFF',
//       },
//       {
//         'name': 'Cucumber',
//         'price': 8.00,
//         'image': 'https://images.unsplash.com/photo-1449300079323-02e209d9d3a6?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80',
//         'discount': '10% OFF',
//       },
//       {
//         'name': 'Lettuce',
//         'price': 6.00,
//         'image': 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80',
//         'discount': '25% OFF',
//       },
//     ];
//
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         int crossAxisCount = constraints.maxWidth > 1200 ? 4 :
//         constraints.maxWidth > 800 ? 3 :
//         constraints.maxWidth > 500 ? 2 : 1;
//
//         return GridView.builder(
//           shrinkWrap: true,
//           physics: NeverScrollableScrollPhysics(),
//           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: crossAxisCount,
//             childAspectRatio: 0.8,
//             crossAxisSpacing: 20,
//             mainAxisSpacing: 20,
//           ),
//           itemCount: products.length,
//           itemBuilder: (context, index) {
//             final product = products[index];
//             return _buildProductCard(product);
//           },
//         );
//       },
//     );
//   }
//
//   Widget _buildProductCard(Map<String, dynamic> product) {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             spreadRadius: 1,
//             blurRadius: 10,
//             offset: Offset(0, 2),
//           ),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(15),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Expanded(
//               flex: 3,
//               child: Stack(
//                 children: [
//                   Container(
//                     width: double.infinity,
//                     decoration: BoxDecoration(
//                       image: DecorationImage(
//                         image: NetworkImage(product['image']),
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     top: 10,
//                     left: 10,
//                     child: Container(
//                       padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                       decoration: BoxDecoration(
//                         color: Colors.green,
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Text(
//                         product['discount'],
//                         style: TextStyle(
//                           color:AppColors.backGroundColor,
//                           fontSize: 10,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     top: 10,
//                     right: 10,
//                     child: Container(
//                       padding: EdgeInsets.all(8),
//                       decoration: BoxDecoration(
//                         color: AppColors.backGroundColor,
//                         shape: BoxShape.circle,
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.grey.withOpacity(0.3),
//                             spreadRadius: 1,
//                             blurRadius: 3,
//                           ),
//                         ],
//                       ),
//                       child: Icon(Icons.favorite_border, size: 16),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Expanded(
//               flex: 1,
//               child: Container(
//                 color: AppColors.backGroundColor,
//                 padding: EdgeInsets.all(15),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       product['name'],
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           '\$${product['price'].toStringAsFixed(2)}',
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.green[700],
//                           ),
//                         ),
//                         Container(
//                           padding: EdgeInsets.all(6),
//                           decoration: BoxDecoration(
//                             color: Colors.green,
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                           child: Icon(
//                             Icons.add,
//                             color:AppColors.backGroundColor,
//                             size: 16,
//                           ),
//                         ),
//                       ],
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
//   Widget _buildCategoriesSection() {
//     return Container(
//       padding: EdgeInsets.all(40),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'Categories',
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Text(
//                 'View all',
//                 style: TextStyle(
//                   color: Colors.grey[600],
//                   fontSize: 14,
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 30),
//           _buildCategoryGrid(),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildCategoryGrid() {
//     final categories = [
//       {'name': 'Sprouts', 'icon': Icons.spa},
//       {'name': 'Veggies', 'icon': Icons.eco},
//       {'name': 'Fruits', 'icon': Icons.apple},
//       {'name': 'Herbs', 'icon': Icons.grass},
//       {'name': 'Grains', 'icon': Icons.grain},
//       {'name': 'Dairy', 'icon': Icons.local_drink},
//       {'name': 'Legumes', 'icon': Icons.circle},
//     ];
//
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         int crossAxisCount = constraints.maxWidth > 1000 ? 7 :
//         constraints.maxWidth > 700 ? 5 :
//         constraints.maxWidth > 500 ? 4 : 3;
//
//         return GridView.builder(
//           shrinkWrap: true,
//           physics: NeverScrollableScrollPhysics(),
//           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: crossAxisCount,
//             childAspectRatio: 1,
//             crossAxisSpacing: 20,
//             mainAxisSpacing: 20,
//           ),
//           itemCount: categories.length,
//           itemBuilder: (context, index) {
//             final category = categories[index];
//             return _buildCategoryCard(category);
//           },
//         );
//       },
//     );
//   }
//
//   Widget _buildCategoryCard(Map<String, dynamic> category) {
//     return Column(
//       children: [
//         Container(
//           width: 60,
//           height: 60,
//           decoration: BoxDecoration(
//             color: Colors.grey[100],
//             borderRadius: BorderRadius.circular(15),
//           ),
//           child: Icon(
//             category['icon'],
//             size: 30,
//             color: Colors.grey[700],
//           ),
//         ),
//         SizedBox(height: 10),
//         Text(
//           category['name'],
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildFooter() {
//     return Container(
//       color: Colors.grey[50],
//       padding: EdgeInsets.all(40),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Container(
//                       width: 30,
//                       height: 30,
//                       decoration: BoxDecoration(
//                         color: Colors.green,
//                         shape: BoxShape.circle,
//                       ),
//                       child: Icon(Icons.eco, color:AppColors.backGroundColor, size: 20),
//                     ),
//                     SizedBox(width: 8),
//                     Text(
//                       'EOE',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 20),
//                 Text(
//                   'Address: 123-456-7890',
//                   style: TextStyle(color: Colors.grey[600]),
//                 ),
//                 Text(
//                   'Follow us on social media',
//                   style: TextStyle(color: Colors.grey[600]),
//                 ),
//               ],
//             ),
//           ),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Quick Links',
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 16,
//                   ),
//                 ),
//                 SizedBox(height: 15),
//                 _buildFooterLink('Home'),
//                 _buildFooterLink('About'),
//                 _buildFooterLink('Services'),
//                 _buildFooterLink('Contact'),
//               ],
//             ),
//           ),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Contact Info',
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 16,
//                   ),
//                 ),
//                 SizedBox(height: 15),
//                 _buildFooterLink('info@eoe.com'),
//                 _buildFooterLink('+1 234 567 8900'),
//                 _buildFooterLink('123 Green Street'),
//                 _buildFooterLink('Eco City, EC 12345'),
//               ],
//             ),
//           ),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'More',
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 16,
//                   ),
//                 ),
//                 SizedBox(height: 15),
//                 _buildFooterLink('Privacy Policy'),
//                 _buildFooterLink('Terms of Service'),
//                 _buildFooterLink('Help Center'),
//                 SizedBox(height: 20),
//                 Container(
//                   padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//                   decoration: BoxDecoration(
//                     color: Colors.black,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Text(
//                     'Subscribe',
//                     style: TextStyle(
//                       color:AppColors.backGroundColor,
//                       fontSize: 14,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildFooterLink(String text) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: 8),
//       child: Text(
//         text,
//         style: TextStyle(
//           color: Colors.grey[600],
//           fontSize: 14,
//         ),
//       ),
//     );
//   }
// }
