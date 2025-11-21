import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mad_apps/utils/color.dart';
import '../../controllers/splash_screen_controller.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;
    SplashScreenController cont=Get.find();
  //  cont.onInit();
    return Scaffold(
      backgroundColor: primaryColor,
      body: Center(
        child: Image.asset(
         'assets/images/img.png',
         width: width * 0.5,
         height: height * 0.3,
         fit: BoxFit.fill,
        ),
      ),
    );
  }
}
