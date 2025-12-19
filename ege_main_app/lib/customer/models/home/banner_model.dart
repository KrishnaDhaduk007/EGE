class ProductBannerModel {
  String? id;
  String? title;
  String? description;
  String? image;
  String? type;
  String? linkType;
  String? linkTo;
  num? displayOrder;
  bool? isActive;
  dynamic validUntil;
  num? clickCount;
  CreatedBy? createdBy;
  String? validFrom;
  num? v;
  String? createdAt;
  String? updatedAt;

  ProductBannerModel({
    this.id,
    this.title,
    this.description,
    this.image,
    this.type,
    this.linkType,
    this.linkTo,
    this.displayOrder,
    this.isActive,
    this.validUntil,
    this.clickCount,
    this.createdBy,
    this.validFrom,
    this.v,
    this.createdAt,
    this.updatedAt,
  });

  ProductBannerModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    title = json['title'];
    description = json['description'];
    image = json['image'];
    type = json['type'];
    linkType = json['linkType'];
    linkTo = json['linkTo'];
    displayOrder = json['displayOrder'];
    isActive = json['isActive'];
    validUntil = json['validUntil'];
    clickCount = json['clickCount'];
    createdBy = json['createdBy'] != null ? CreatedBy.fromJson(json['createdBy']) : null;
    validFrom = json['validFrom'];
    v = json['__v'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['image'] = image;
    data['type'] = type;
    data['linkType'] = linkType;
    data['linkTo'] = linkTo;
    data['displayOrder'] = displayOrder;
    data['isActive'] = isActive;
    data['validUntil'] = validUntil;
    data['clickCount'] = clickCount;
    if (createdBy != null) {
      data['createdBy'] = createdBy!.toJson();
    }
    data['validFrom'] = validFrom;
    data['__v'] = v;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class CreatedBy {
  String? id;
  String? firstName;
  String? lastName;
  String? email;

  CreatedBy({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
  });

  CreatedBy.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['email'] = email;
    return data;
  }
}

class BannerResponseModel {
  bool? success;
  List<ProductBannerModel>? banners;
  BannerPagination? pagination;

  BannerResponseModel({
    this.success,
    this.banners,
    this.pagination,
  });

  BannerResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['banners'] != null) {
      banners = <ProductBannerModel>[];
      json['banners'].forEach((v) {
        banners!.add(ProductBannerModel.fromJson(v));
      });
    }
    pagination = json['pagination'] != null ? BannerPagination.fromJson(json['pagination']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (banners != null) {
      data['banners'] = banners!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    return data;
  }
}

class BannerPagination {
  num? total;
  num? page;
  num? pages;

  BannerPagination({
    this.total,
    this.page,
    this.pages,
  });

  BannerPagination.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    page = json['page'];
    pages = json['pages'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total'] = total;
    data['page'] = page;
    data['pages'] = pages;
    return data;
  }
}
