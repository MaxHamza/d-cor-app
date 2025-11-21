import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mad_apps/services/setting_service.dart';

class LocaleController extends GetxController{
final SettingService service =Get.find();
 late Locale initialLan;

  @override
  void onInit() {
    initialLan=service.sharedPref?.getString("lan")=="ar"?const Locale('ar'):const Locale('en');
    super.onInit();
  }
void changeLocale(String changeLocal){
    Locale locale=Locale(changeLocal);
    initialLan=locale;
    service.setLan(changeLocal);
    Get.updateLocale(locale);
    update();
}
}