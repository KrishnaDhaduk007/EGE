class WithdrawalMethodModel {
  final String id;
  final String userId;
  final String bankName;
  final String accountEnding;
  final bool isPreferred;
  final double balance;
  final DateTime createdAt;
  final DateTime updatedAt;

  WithdrawalMethodModel({
    required this.id,
    required this.userId,
    required this.bankName,
    required this.accountEnding,
    required this.isPreferred,
    required this.balance,
    required this.createdAt,
    required this.updatedAt,
  });

  factory WithdrawalMethodModel.fromJson(Map<String, dynamic> json) {
    return WithdrawalMethodModel(
      id: json['_id'],
      userId: json['userId'],
      bankName: json['bankName'],
      accountEnding: json['accountEnding'],
      isPreferred: json['isPreferred'],
      balance: (json['balance'] ?? 0).toDouble(),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}

class TaxRegionModel {
  final String country;
  final bool collecting;
  final int percentage;

  TaxRegionModel({
    required this.country,
    required this.collecting,
    required this.percentage,
  });

  factory TaxRegionModel.fromJson(Map<String, dynamic> json) {
    return TaxRegionModel(
      country: json['country'],
      collecting: json['collecting'],
      percentage: json['percentage'],
    );
  }
}

class TaxFormReviewModel {
  final String name;
  final String permanentResidence;
  final String mailingAddress;
  final String treatyCountry;

  TaxFormReviewModel({
    required this.name,
    required this.permanentResidence,
    required this.mailingAddress,
    required this.treatyCountry,
  });

  factory TaxFormReviewModel.fromJson(Map<String, dynamic> json) {
    return TaxFormReviewModel(
      name: json['name'],
      permanentResidence: json['permanentResidence'],
      mailingAddress: json['mailingAddress'],
      treatyCountry: json['treatyCountry'],
    );
  }
}
