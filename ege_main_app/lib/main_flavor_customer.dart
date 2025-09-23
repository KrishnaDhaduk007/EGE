import 'package:ege_main_app/config.dart';
import 'package:ege_main_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';

// customer_app
void main() async{
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  await GetStorage.init();

  AppConfig.appFlavor = AppFlavor.customer;
  runApp(const MyApp());
}