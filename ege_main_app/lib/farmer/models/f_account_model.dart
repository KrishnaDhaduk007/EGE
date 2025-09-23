class FarmerAccountModel {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String phoneNumber;

  FarmerAccountModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumber,
  });

  factory FarmerAccountModel.fromJson(Map<String, dynamic> json) {
    return FarmerAccountModel(
      id: json['_id'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "firstName": firstName,
      "lastName": lastName,
      "email": email,
      "phoneNumber": phoneNumber,
    };
  }
}
