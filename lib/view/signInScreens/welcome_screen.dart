import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mad_apps/constant/common_functions.dart';
import 'package:mad_apps/language/locale_controller.dart';
import 'package:mad_apps/utils/color.dart';
import '../../controllers/welcome_animated_controller.dart';

class WelcomeScreen extends StatelessWidget {
  WelcomeScreen({Key? key}) : super(key: key);

  LocaleController localController = Get.find();

  @override
  Widget build(BuildContext context) {
    List<bool> isSelected = [true, false];
    WelcomeAnimatedController controller = Get.find();
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    //cont.onInit();
    controller.context = context;
    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Container(
          height: height,
          decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/images/img_1.png'),
                fit: BoxFit.fitWidth),
          ),
          child: GetBuilder<LocaleController>(
            builder:(lan){return Column(
              children: [
                SlideTransition(
                  position: controller.slideButtonAnimation,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.02,
                        vertical: height * 0.04
                    ),
                    child:Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MaterialButton(
                              minWidth: 45.5,
                              height: 23,
                              shape: RoundedRectangleBorder(
                                  borderRadius: lan.initialLan ==
                                      const Locale('en') ? BorderRadius.only(
                                    topLeft: Radius.circular(5),
                                    bottomLeft: Radius.circular(5),
                                  ) : BorderRadius.only(
                                    topRight: Radius.circular(5),
                                    bottomRight: Radius.circular(5),
                                  )
                              ),
                              color: primaryColor,
                              onPressed: () {
                                lan.changeLocale("en");
                              },
                              child: Text(
                                'EN', style: TextStyle(color: Colors.white,
                                  fontSize: 18,
                                  fontFamily: 'Urbane'),
                              ),
                            ),
                            MaterialButton(
                              height: 23,
                              minWidth: 45.5,
                              shape: RoundedRectangleBorder(
                                  borderRadius: lan.initialLan ==
                                      const Locale('ar') ? BorderRadius.only(
                                    topLeft: Radius.circular(5),
                                    bottomLeft: Radius.circular(5),
                                  ) : BorderRadius.only(
                                    topRight: Radius.circular(5),
                                    bottomRight: Radius.circular(5),
                                  )
                              ),
                              color: Colors.white,
                              onPressed: () {
                                lan.changeLocale('ar');
                              },
                              child: Text('AR',
                                style: TextStyle(
                                    fontSize: 18,
                                    color: primaryColor,
                                    fontFamily: 'Urbane'
                                ),
                              ),
                            ),
                          ],
                        ),
                  ),
                ),
                Spacer(),
                SlideTransition(
                    position: controller.slideAnimation,
                    child: Container(
                        width: width,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(50)),
                            color: Colors.white
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: height * 0.03,
                            horizontal: width * 0.06,
                          ),
                          child: Column(
                            children: [
                              Text('1'.tr,
                                style: TextStyle(
                                  fontSize: height * 0.035,
                                  fontFamily: 'Urbane',
                                ),
                              ),
                              CommonFunctions.blankSpace(height: height * 0.02),
                              Text('2'.tr,
                                style: TextStyle(
                                    color: primaryColor,
                                    fontSize: 12,
                                    fontFamily: 'Urbane'
                                ),
                              ),
                              CommonFunctions.blankSpace(height: height * 0.04),
                              Container(
                                height: height * 0.061,
                                width: width * 0.705,
                                decoration: BoxDecoration(
                                  borderRadius:const BorderRadius.all(Radius.circular(10)),
                                  border:lan.initialLan==Locale('en')? Border(
                                    top: BorderSide(
                                      width: 1,
                                    color: Color(0xff787272),
                                  ),
                                    right: BorderSide(
                                      width: 1,
                                      color:Color(0xff787272),
                                    ),
                                    bottom: const BorderSide(
                                      width: 1,
                                      color: Color(0xff787272),
                                    ),
                                  ):Border(
                                    top: BorderSide(
                                      width: 1,
                                      color: Color(0xff787272),
                                    ),
                                    left: BorderSide(
                                      width: 1,
                                      color:Color(0xff787272),
                                    ),
                                    bottom: const BorderSide(
                                      width: 1,
                                      color: Color(0xff787272),
                                    ),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Get.toNamed('signUp');
                                      },
                                      child: Container(
                                        width: width * 0.35,
                                        height: height * 0.06,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(10)),
                                            color: primaryColor
                                        ),
                                        child: Center(
                                          child: Text('3'.tr,
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontFamily: 'Urbane'
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        Get.toNamed('login');
                                      },
                                      child: Container(
                                        width: width * 0.35,
                                        height: height * 0.06,
                                        decoration: const BoxDecoration(
                                            color: Colors.transparent,
                                            borderRadius: BorderRadius.only(
                                              bottomRight: Radius.circular(10)
                                              , topRight: Radius.circular(10),
                                            )
                                        ),
                                        child: Center(
                                          child: Text('4'.tr,
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontFamily: 'Urbane',
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        )
                    ))
              ],
            );},
          ),
        ),
      ),
    );
  }
}