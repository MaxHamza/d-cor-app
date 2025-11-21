import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:mad_apps/binding/app_binding.dart';
import 'package:mad_apps/language/locale.dart';
import 'package:mad_apps/language/locale_controller.dart';
import 'package:mad_apps/services/setting_service.dart';
import 'package:mad_apps/view/appScreens/cart_screen.dart';
import 'package:mad_apps/view/appScreens/confirm_order.dart';
import 'package:mad_apps/view/appScreens/details_page.dart';
import 'package:mad_apps/view/appScreens/home.dart';
import 'package:mad_apps/view/appScreens/order_placed.dart';
import 'package:mad_apps/view/appScreens/profileScreens/business_page.dart';
import 'package:mad_apps/view/appScreens/profileScreens/profile_screen.dart';
import 'package:mad_apps/view/appScreens/searchScreen/search_screen.dart';
import 'package:mad_apps/view/signInScreens/email_vertification.dart';
import 'package:mad_apps/view/signInScreens/login_screen.dart';
import 'package:mad_apps/view/signInScreens/sign_up.dart';
import 'package:mad_apps/view/signInScreens/splash_screen.dart';
import 'package:mad_apps/view/signInScreens/welcome_screen.dart';
import 'binding/login_out_binding.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
   await initial();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.transparent
    )
  );
  runApp(GardenApp());
}
Future initial()async{
 await Get.putAsync(() => SettingService().onInit());
}
class GardenApp extends StatelessWidget {
   GardenApp({super.key});
  LocaleController lan= Get.put(LocaleController());
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      translations: LocalLanguage(),
      theme: ThemeData(fontFamily: 'Poppins',),
      initialBinding: LoginBinding(),
      locale: lan.initialLan,
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => SplashScreen()),
        GetPage(name: '/welcome', page: () => WelcomeScreen()),
        GetPage(name: '/login', page: () => LoginScreen()),
        GetPage(name: '/signUp', page: () => SignUp()),
        GetPage(name: '/vertification', page: () => EmailVertification()),
        GetPage(name: '/home', page: () => HomeScreen()),
        GetPage(name: '/detailsPage', page: () => DetailsPage()),
        GetPage(name: '/confirmOrder', page: () => ConfirmOrder()),
        GetPage(name: '/orderPlaced', page: () => OrderPlaced()),
        GetPage(name: '/profile', page: () => ProfileScreen()),
        GetPage(name: '/business', page: () => BusinessPage()),
        GetPage(name: '/cart', page: () => CartScreen()),
        GetPage(name: '/search', page: () =>  SearchScreen(),binding: AppBinding()),
      ],
    );
  }
}
