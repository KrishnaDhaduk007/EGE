/// Added 10/09
class GetBankAccountModel {
  final String id;
  final String userId;
  final String bankName;
  final String ifscCode;
  final String accountHolderName;
  final String accountNumber;
  final bool preferred;
  final DateTime createdAt;
  final DateTime updatedAt;

  GetBankAccountModel({
    required this.id,
    required this.userId,
    required this.bankName,
    required this.ifscCode,
    required this.accountHolderName,
    required this.accountNumber,
    required this.preferred,
    required this.createdAt,
    required this.updatedAt,
  });

  factory GetBankAccountModel.fromJson(Map<String, dynamic> json) {
    return GetBankAccountModel(
      id: json['_id'] ?? '',
      userId: json['userId'] ?? '',
      bankName: json['bankName'] ?? '',
      ifscCode: json['ifscCode'] ?? '',
      accountHolderName: json['accountHolderName'] ?? '',
      accountNumber: json['accountNumber'] ?? '',
      preferred: json['preferred'] ?? false,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "userId": userId,
      "bankName": bankName,
      "ifscCode": ifscCode,
      "accountHolderName": accountHolderName,
      "accountNumber": accountNumber,
      "preferred": preferred,
      "createdAt": createdAt.toIso8601String(),
      "updatedAt": updatedAt.toIso8601String(),
    };
  }
}
