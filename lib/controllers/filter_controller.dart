import 'package:get/get.dart';

class FilterController extends GetxController{
  RxBool checked =false.obs;
  void changeMark(bool check){
    checked.value=check;
    update();
  }
}