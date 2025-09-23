import 'package:ege_main_app/utils/colors.dart';
import 'package:flutter/material.dart';


class VeggieShopHomePage extends StatelessWidget {
  final List<Map<String, String>> categoriesSection = [
    {'label': 'Sprouts', 'image': 'assets/sprouts.png'},
    {'label': 'Veggies', 'image': 'assets/veggies.png'},
    {'label': 'Fruits', 'image': 'assets/fruits.png'},
    {'label': 'Herbs', 'image': 'assets/herbs.png'},
    {'label': 'Grains', 'image': 'assets/grains.png'},
    {'label': 'Nuts', 'image': 'assets/nuts.png'},
    {'label': 'Legumes', 'image': 'assets/legumes.png'},
  ];

  final List<Map<String, dynamic>> productsSection = [
    {
      'name': 'Carrots',
      'price': '\$6.24 per kg',
      'image': 'assets/carrots.jpg',
      'rating': 4.8,
      'lowCarbon': true,
    },
    {
      'name': 'Celery',
      'price': '\$18.10 per kg',
      'image': 'assets/celery.jpg',
      'rating': 4.8,
      'lowCarbon': false,
    },
    {
      'name': 'Curry Leaves',
      'price': '\$7.00 per kg',
      'image': 'assets/curry_leaves.jpg',
      'rating': 4.8,
      'lowCarbon': true,
    },
    {
      'name': 'Indian Marrow',
      'price': '\$4.25 per kg',
      'image': 'assets/indian_marrow.jpg',
      'rating': 4.8,
      'lowCarbon': false,
    },
  ];

   VeggieShopHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Veggie Shop'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWideScreen = constraints.maxWidth > 800;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Categories',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: categoriesSection.map((category) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTPpBCYqdBD6opYcwnGuFt-0sZxrPI5kPKrDw&s"),
                            ),
                            const SizedBox(height: 4),
                            Text(category['label']!),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Recommended',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: productsSection.length * 3,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isWideScreen ? 4 : 2,
                    childAspectRatio: 1.6,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    final product = productsSection[index % productsSection.length];
                    return ProductCard1(product: product);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class ProductCard1 extends StatelessWidget {
  final Map<String, dynamic> product;

  const ProductCard1({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(10), topRight: Radius.circular(10)),
                child: Image.network(
               "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSsrn37Q9JXE_-Xt0wIbzuGi_QiKhcUErHtyA&s",
                  // product['image'],
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              if (product['lowCarbon'])
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    child: const Text(
                      'Low Carbon',
                      style: TextStyle(color: AppColors.backGroundColor, fontSize: 12),
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product['name'],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  product['price'],
                  style: TextStyle(color: Colors.grey[700]),
                ),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 16),
                    const SizedBox(width: 4),
                    Text(product['rating'].toString()),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}