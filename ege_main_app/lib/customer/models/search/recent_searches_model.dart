class RecentSearchesModel {
  List<RecentProduct>? recentProducts;
  List<RecentTerm>? recentTerms;

  RecentSearchesModel({
    this.recentProducts,
    this.recentTerms,
  });

  RecentSearchesModel.fromJson(Map<String, dynamic> json) {
    if (json['recentProducts'] != null) {
      recentProducts = <RecentProduct>[];
      json['recentProducts'].forEach((v) {
        recentProducts!.add(RecentProduct.fromJson(v));
      });
    }
    if (json['recentTerms'] != null) {
      recentTerms = <RecentTerm>[];
      json['recentTerms'].forEach((v) {
        recentTerms!.add(RecentTerm.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (recentProducts != null) {
      data['recentProducts'] = recentProducts!.map((v) => v.toJson()).toList();
    }
    if (recentTerms != null) {
      data['recentTerms'] = recentTerms!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class RecentProduct {
  String? id;
  String? name;
  String? image;
  String? searchedAt;

  RecentProduct({
    this.id,
    this.name,
    this.image,
    this.searchedAt,
  });

  RecentProduct.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    image = json['image'];
    searchedAt = json['searchedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['image'] = image;
    data['searchedAt'] = searchedAt;
    return data;
  }
}

class RecentTerm {
  String? id;
  String? term;
  String? searchedAt;

  RecentTerm({
    this.id,
    this.term,
    this.searchedAt,
  });

  RecentTerm.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    term = json['term'];
    searchedAt = json['searchedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['term'] = term;
    data['searchedAt'] = searchedAt;
    return data;
  }
}
