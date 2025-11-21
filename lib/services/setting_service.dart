import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingService extends GetxService{
SharedPreferences? sharedPref;
String ?lan;
@override
  Future<SettingService> onInit() async{
    super.onInit();
    sharedPref=await SharedPreferences.getInstance();
    lan=sharedPref?.getString("lan")??"en";
    return this;
  }

  void setLan(String lan){
  sharedPref?.setString("lan", lan);
  }
}