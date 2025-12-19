class CategoryModel {
  final String? id;
  final String? name;
  final List<String>? image;
  final String? description;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  CategoryModel({
    this.id, 
    this.name, 
    this.image, 
    this.description, 
    this.createdAt, 
    this.updatedAt, 
    this.v
  });

  factory CategoryModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return CategoryModel();
    return CategoryModel(
      id: json['_id'] as String?,
      name: json['name'] as String?,
      image: json['image'] != null ? List<String>.from(json['image']) : null,
      description: json['description'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      v: json['__v'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
    '_id': id,
    'name': name,
    'image': image,
    'description': description,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
    '__v': v,
  };
}
