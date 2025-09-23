class UserModel {
  final String? id;
  final String? role;
  final String? firstName;
  final String? lastName;
  final String? mobile;

  UserModel({
    this.id,
    this.role,
    this.firstName,
    this.lastName,
    this.mobile,
  });

  factory UserModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return UserModel();
    return UserModel(
      id: json['id'] as String?,
      role: json['role'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      mobile: json['mobile'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'role': role,
    'firstName': firstName,
    'lastName': lastName,
    'mobile': mobile,
  };
}

class RegisterResponseModel {
  final String? token;
  final User? user;
  final String? message;

  RegisterResponseModel({this.token, this.user, this.message});

  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) {
    return RegisterResponseModel(
      token: json['token'] as String?,
      user: json['user'] != null
          ? User.fromJson(json['user'])
          : null,
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'token': token,
    'user': user?.toJson(),
    'message': message,
  };
}

class User {
  final String? id;
  final UserData? userData;

  User({this.id, this.userData});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String?,
      userData: json['userData'] != null
          ? UserData.fromJson(json['userData'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'userData': userData?.toJson(),
  };
}

class UserData {
  final String? firstName;
  final String? lastName;
  final String? password;
  final String? role;
  final String? mobile;

  UserData({
    this.firstName,
    this.lastName,
    this.password,
    this.role,
    this.mobile,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      password: json['password'] as String?,
      role: json['role'] as String?,
      mobile: json['mobile'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'firstName': firstName,
    'lastName': lastName,
    'password': password,
    'role': role,
    'mobile': mobile,
  };
}
