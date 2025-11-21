import 'dart:async';
import 'package:get/get.dart';
import 'package:mad_apps/view/signInScreens/welcome_screen.dart';

class SplashScreenController extends GetxController{
  void onInit() {
    super.onInit();
    goWelcome(); // استدعاء goWelcome عند تهيئة الـ controller
  }
Timer goWelcome() {
  return  Timer (
      const Duration(
        milliseconds: 1000
    ), () {
      Get.off(WelcomeScreen(),
      transition: Transition.rightToLeft,
          duration:const Duration(
              milliseconds: 300
          )
      );
    });
  }

}