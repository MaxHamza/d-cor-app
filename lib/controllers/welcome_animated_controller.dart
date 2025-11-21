import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WelcomeAnimatedController extends GetxController with GetSingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<Offset> slideAnimation;
  late Animation<Offset> slideButtonAnimation;
  late Animation<double> opacityAnimation;
  BuildContext? context;
  WelcomeAnimatedController({this.context});
  @override
  void onInit() {
    super.onInit();

    // تهيئة AnimationController
    controller = AnimationController(
      vsync: this,
      duration:const Duration(seconds: 1),
    );

    // إنشاء Slide Animation
    slideAnimation = Tween<Offset>(
      begin: Offset(0.0, 1.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.easeOut,
    ));
    slideButtonAnimation=Tween<Offset>(
      begin:const Offset(1.0, 0.0),
      end: Offset.zero,
    ).animate(
        CurvedAnimation(parent: controller, curve: Curves.easeOut)
    );
    // إنشاء Opacity Animation
    opacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.easeIn,
    ));
    // controller.addStatusListener((status) {
    //   if(status==AnimationStatus.completed){
    //   Get.bottomSheet(
    //     isScrollControlled: false,
    //     isDismissible: false,
    //     Container(
    //       height: MediaQuery.of(context!).size.height*0.35,
    //       decoration: BoxDecoration(
    //         color: Colors.white,
    //         borderRadius: BorderRadius.only(topLeft: Radius.circular(10)),
    //       ),
    //     ),
    //   );
    // }});
    // بدء الرسوم المتحركة
    controller.forward();
  }

  @override
  void onClose() {
    controller.dispose(); // Dispose controller عند الانتهاء
    super.onClose();
  }
}
