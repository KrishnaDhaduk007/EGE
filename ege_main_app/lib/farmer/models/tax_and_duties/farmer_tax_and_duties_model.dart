class TaxAndDutiesModel {
  String? id;
  String? userId;
  List<TaxRegion>? taxRegions;
  TaxFormReview? taxFormReview;
  String? createdAt;
  String? updatedAt;

  TaxAndDutiesModel({
    this.id,
    this.userId,
    this.taxRegions,
    this.taxFormReview,
    this.createdAt,
    this.updatedAt,
  });

  factory TaxAndDutiesModel.fromJson(Map<String, dynamic> json) {
    return TaxAndDutiesModel(
      id: json['_id'],
      userId: json['userId'],
      taxRegions: (json['taxRegions'] as List<dynamic>?)
          ?.map((e) => TaxRegion.fromJson(e))
          .toList(),
      taxFormReview: json['taxFormReview'] != null
          ? TaxFormReview.fromJson(json['taxFormReview'])
          : null,
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }
}

class TaxRegion {
  String? id;
  String? country;
  bool? collecting;
  int? percentage;

  TaxRegion({
    this.id,
    this.country,
    this.collecting,
    this.percentage,
  });

  factory TaxRegion.fromJson(Map<String, dynamic> json) {
    return TaxRegion(
      id: json['_id'],
      country: json['country'],
      collecting: json['collecting'] is bool ? json['collecting'] : json['collecting'] == "true",
      percentage: json['percentage'] is int ? json['percentage'] : int.tryParse(json['percentage']?.toString() ?? "0"),
      // collecting: json['collecting'],
      // percentage: json['percentage'],
    );
  }
}

class TaxFormReview {
  String? id;
  String? name;
  String? permanentResidence;
  String? mailingAddress;
  String? treatyCountry;

  TaxFormReview({
    this.id,
    this.name,
    this.permanentResidence,
    this.mailingAddress,
    this.treatyCountry,
  });

  factory TaxFormReview.fromJson(Map<String, dynamic> json) {
    return TaxFormReview(
      id: json['_id'],
      name: json['name'],
      permanentResidence: json['permanentResidence'],
      mailingAddress: json['mailingAddress'],
      treatyCountry: json['treatyCountry'],
    );
  }
}
