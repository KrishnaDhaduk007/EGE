import 'package:ege_main_app/customer/models/login/user_model.dart';

class LoginResponseModel {
  final String? message;
  final String? token;
  final UserModel? user;

  LoginResponseModel({
    this.message,
    this.token,
    this.user,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return LoginResponseModel();
    return LoginResponseModel(
      message: json['message'] as String?,
      token: json['token'] as String?,
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>?),
    );
  }

  Map<String, dynamic> toJson() => {
    'message': message,
    'token': token,
    'user': user?.toJson(),
  };
}
