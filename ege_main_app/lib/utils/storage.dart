import 'package:ege_main_app/api_service/api_params.dart';
import 'package:get_storage/get_storage.dart';
import 'dart:convert';

import '../customer/models/login/login_response_model.dart';

class GetStorageData{
  final storage = GetStorage();

  static const String userData = ApiParams.userData;
  static const String authToken = ApiParams.token;
  static const String userPassword = ApiParams.userPassword;


  saveStorage(String key,var data){
    storage.write(key, data);

  }
  LoginResponseModel? getLoginData() {
    final raw = storage.read(userData);
    if (raw == null) return null;
    if (raw is LoginResponseModel) return raw;
    if (raw is Map<String, dynamic>) {
      return LoginResponseModel.fromJson(raw);
    }
    if (raw is String) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) {
          return LoginResponseModel.fromJson(decoded);
        }
      } catch (_) {}
    }
    return null;
  }


  getStorage(String key,){
    return storage.read(key);
  }

  removeStorage(String key) {
    storage.remove(key);
  }
}