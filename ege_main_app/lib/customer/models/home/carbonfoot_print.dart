class CarbonFootprint {
  final dynamic rating;
  final String? tag;

  CarbonFootprint({this.rating, this.tag});

  factory CarbonFootprint.fromJson(Map<String, dynamic>? json) {
    if (json == null) return CarbonFootprint();
    
    return CarbonFootprint(
      rating: json['rating'],
      tag: json['tag'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'rating': rating,
    'tag': tag,
  };
}
