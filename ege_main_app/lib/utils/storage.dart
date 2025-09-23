import 'package:get_storage/get_storage.dart';

import '../customer/models/login/login_response_model.dart';

class GetStorageData{
  final storage = GetStorage();

  static const String userData = "userData";
  static const String authToken = "token";
  static const String userPassword = "userPassword";


  saveStorage(String key,var data){
    storage.write(key, data);

  }
  LoginResponseModel? getLoginData() {
    final json = storage.read(userData) as Map<String, dynamic>?;
    return json==null?null: LoginResponseModel.fromJson(json);
  }


  getStorage(String key,){
    return storage.read(key);
  }

  removeStorage(String key) {
    storage.remove(key);
  }
}