class GetCartModel {
  final List<CartItemModel> cart;
  final num totalAmount;

  GetCartModel({
    required this.cart,
    required this.totalAmount,
  });

  factory GetCartModel.fromJson(Map<String, dynamic> json) {
    return GetCartModel(
      cart: (json['cart'] as List)
          .map((e) => CartItemModel.fromJson(e))
          .toList(),
      totalAmount: json['totalAmount'] ?? 0,
    );
  }
}

class CartItemModel {
  final String id;
  final ProductModel product;
  final int quantity;
  final num itemTotal;

  CartItemModel({
    required this.id,
    required this.product,
    required this.quantity,
    required this.itemTotal,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['_id'] ?? '',
      product: ProductModel.fromJson(json['product'] ?? {}),
      quantity: json['quantity'] ?? 0,
      itemTotal: json['itemTotal'] ?? 0,
    );
  }
}

class ProductModel {
  final String id;
  final String name;
  final int totalStockKg;
  final int soldKg;
  final int seasonalCapacity;
  final List<String> productSKUs;
  final List<String> images;
  final String description;
  final String status;
  final String category;
  final String userId;
  final int pricePerKg;
  final int reservedKg;
  final String sourceLocation;
  final CarbonFootprint? carbonFootprint;
  final NutritionInfo? nutritionInfo;

  ProductModel({
    required this.id,
    required this.name,
    required this.totalStockKg,
    required this.soldKg,
    required this.seasonalCapacity,
    required this.productSKUs,
    required this.images,
    required this.description,
    required this.status,
    required this.category,
    required this.userId,
    required this.pricePerKg,
    required this.reservedKg,
    required this.sourceLocation,
    this.carbonFootprint,
    this.nutritionInfo,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      totalStockKg: json['total_stock_kg'] ?? 0,
      soldKg: json['sold_kg'] ?? 0,
      seasonalCapacity: json['seasonalCapacity'] ?? 0,
      productSKUs: List<String>.from(json['productSKUs'] ?? []),
      images: List<String>.from(json['images'] ?? []),
      description: json['description'] ?? '',
      status: json['status'] ?? '',
      category: json['category'] ?? '',
      userId: json['userId'] ?? '',
      pricePerKg: json['price_per_kg'] ?? 0,
      reservedKg: json['reserved_kg'] ?? 0,
      sourceLocation: json['source_location'] ?? '',
      carbonFootprint: json['carbon_footprint'] != null
          ? CarbonFootprint.fromJson(json['carbon_footprint'])
          : null,
      nutritionInfo: json['nutrition_info'] != null
          ? NutritionInfo.fromJson(json['nutrition_info'])
          : null,
    );
  }
}

class CarbonFootprint {
  final int rating;
  final String tag;

  CarbonFootprint({
    required this.rating,
    required this.tag,
  });

  factory CarbonFootprint.fromJson(Map<String, dynamic> json) {
    return CarbonFootprint(
      rating: json['rating'] ?? 0,
      tag: json['tag'] ?? '',
    );
  }
}

class NutritionInfo {
  final num energyKj;
  final num proteinG;
  final num carbohydrateG;
  final num sugarsG;
  final num dietaryFiberG;
  final num sodiumMg;
  final num servingSizeG;

  NutritionInfo({
    required this.energyKj,
    required this.proteinG,
    required this.carbohydrateG,
    required this.sugarsG,
    required this.dietaryFiberG,
    required this.sodiumMg,
    required this.servingSizeG,
  });

  factory NutritionInfo.fromJson(Map<String, dynamic> json) {
    return NutritionInfo(
      energyKj: json['energy_kj'] ?? 0,
      proteinG: json['protein_g'] ?? 0,
      carbohydrateG: json['carbohydrate_g'] ?? 0,
      sugarsG: json['sugars_g'] ?? 0,
      dietaryFiberG: json['dietary_fiber_g'] ?? 0,
      sodiumMg: json['sodium_mg'] ?? 0,
      servingSizeG: json['serving_size_g'] ?? 0,
    );
  }
}
