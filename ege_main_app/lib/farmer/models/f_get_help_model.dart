class GetHelpModel {
  final String image;
  final String section;
  final String description;
  final int articleCount;
  final String title;

  GetHelpModel({
    required this.image,
    required this.section,
    required this.description,
    required this.articleCount,
    required this.title,
  });

  factory GetHelpModel.fromJson(Map<String, dynamic> json) {
    return GetHelpModel(
      image: json["image"] ?? "",
      section: json["section"] ?? "",
      description: json["description"] ?? "",
      articleCount: json["articleCount"] is int
          ? json["articleCount"]
          : int.tryParse(json["articleCount"]?.toString() ?? "0") ?? 0,
      title: json["title"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "image": image,
      "section": section,
      "description": description,
      "articleCount": articleCount,
      "title": title,
    };
  }
}
