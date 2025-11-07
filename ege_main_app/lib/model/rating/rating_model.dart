/// Added 02/08/2025
/// Rating FLow
class RatingModel {
  final String id;
  final String productId;
  final String? userId;
  final double rating;
  final String review;
  final String createdAt;
  final String updatedAt;

  RatingModel({
    required this.id,
    required this.productId,
    this.userId,
    required this.rating,
    required this.review,
    required this.createdAt,
    required this.updatedAt,
  });

  factory RatingModel.fromJson(Map<String, dynamic> json) {
    return RatingModel(
      id: json['_id'],
      productId: json['productId'],
      userId: json['userId'],
      rating: (json['rating'] as num).toDouble(),
      review: json['review'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }
}

class GetRatingResponse {
  final String message;
  final List<RatingModel> ratings;

  GetRatingResponse({
    required this.message,
    required this.ratings,
  });

  factory GetRatingResponse.fromJson(Map<String, dynamic> json) {
    var ratingsList = (json['data'] as List)
        .map((item) => RatingModel.fromJson(item))
        .toList();
    return GetRatingResponse(
      message: json['message'],
      ratings: ratingsList,
    );
  }
}
