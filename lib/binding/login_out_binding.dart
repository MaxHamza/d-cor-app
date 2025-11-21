import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:mad_apps/services/setting_service.dart';
import '../controllers/filter_controller.dart';
import '../controllers/splash_screen_controller.dart';
import '../controllers/welcome_animated_controller.dart';

class LoginBinding implements BindingsBuilder{
  @override
  // TODO: implement builder
  BindingBuilderCallback get builder => throw UnimplementedError();

  @override
  void dependencies() {
   Get.lazyPut(()=> SplashScreenController(),fenix: true);
   Get.lazyPut(() => WelcomeAnimatedController(),fenix: true);
   Get.lazyPut(() => FilterController(),fenix: true);
   Get.lazyPut(() => SettingService(),fenix: true);
  }


}