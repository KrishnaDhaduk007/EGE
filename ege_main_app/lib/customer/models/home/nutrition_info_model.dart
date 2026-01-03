class NutritionInfo {
  final double? energyKj;
  final double? proteinG;
  final double? carbohydrateG;
  final double? sugarsG;
  final double? dietaryFiberG;
  final double? sodiumMg;
  final double? servingSizeG;

  NutritionInfo({
    this.energyKj,
    this.proteinG,
    this.carbohydrateG,
    this.sugarsG,
    this.dietaryFiberG,
    this.sodiumMg,
    this.servingSizeG,
  });

  factory NutritionInfo.fromJson(Map<String, dynamic>? json) {
    if (json == null) return NutritionInfo();
    
    return NutritionInfo(
      energyKj: (json['energy_kj'] as num?)?.toDouble(),
      proteinG: (json['protein_g'] as num?)?.toDouble(),
      carbohydrateG: (json['carbohydrate_g'] as num?)?.toDouble(),
      sugarsG: (json['sugars_g'] as num?)?.toDouble(),
      dietaryFiberG: (json['dietary_fiber_g'] as num?)?.toDouble(),
      sodiumMg: (json['sodium_mg'] as num?)?.toDouble(),
      servingSizeG: (json['serving_size_g'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'energy_kj': energyKj,
    'protein_g': proteinG,
    'carbohydrate_g': carbohydrateG,
    'sugars_g': sugarsG,
    'dietary_fiber_g': dietaryFiberG,
    'sodium_mg': sodiumMg,
    'serving_size_g': servingSizeG,
  };
}
