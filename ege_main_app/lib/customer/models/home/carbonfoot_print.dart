class CarbonFootprint {
  final int? rating;
  final String? tag;

  CarbonFootprint({this.rating, this.tag});

  factory CarbonFootprint.fromJson(Map<String, dynamic>? json) {
    if (json == null) return CarbonFootprint();
    return CarbonFootprint(
      rating: json['rating'] as int?,
      tag: json['tag'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'rating': rating,
    'tag': tag,
  };
}
