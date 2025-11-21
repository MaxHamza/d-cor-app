import 'package:get/get.dart';
import 'package:mad_apps/controllers/filter_controller.dart';

class AppBinding implements Bindings{
  @override
  void dependencies() {
   Get.lazyPut<FilterController>(() => FilterController(),fenix: true);
  }

}