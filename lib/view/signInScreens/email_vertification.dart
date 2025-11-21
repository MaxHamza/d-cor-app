import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mad_apps/constant/custom_clipper.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/style.dart';
import '../../constant/common_functions.dart';
import '../../utils/color.dart';

class EmailVertification extends StatelessWidget {
   EmailVertification({Key? key}) : super(key: key);
  TextEditingController controller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color(0xff697bbd),
      body: ClipPath(
        clipper: SignInUpClipper(),
        child: Container(
          height: height,
          width: width,
          padding: EdgeInsets.symmetric(
              vertical: height * 0.04, horizontal: width * 0.035),
          decoration: const BoxDecoration(
            color: Colors.white,
          ),
          child: SingleChildScrollView(
            physics:const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: const Icon(
                      Icons.arrow_back_ios_new_sharp,
                    )),
                CommonFunctions.blankSpace(height: height*0.1),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Color(0xfff1f4ff),
                  borderRadius: BorderRadius.all(Radius.circular(10))
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        '25'.tr,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Urbane',
                          fontSize: 35,
                          fontWeight: FontWeight.w600,
                          color: primaryColor,
                        ),
                      ),
                      CommonFunctions.blankSpace(height: height * 0.1),
                       Text(
                        '26'.tr,
                        textAlign: TextAlign.center,
                        style:const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      CommonFunctions.blankSpace(height: height * 0.01),
                      SizedBox(
                        width: width*0.7,
                        child: OTPTextField(
                          length: 6,
                          width: MediaQuery.of(context).size.width,
                          fieldWidth: 30,
                          style: TextStyle(
                              fontSize: 17
                          ),
                          textFieldAlignment: MainAxisAlignment.spaceEvenly,
                          fieldStyle: FieldStyle.underline,
                          keyboardType: TextInputType.number,
                          onCompleted: (pin) {
                            print("Completed: " + pin);
                          },
                        ),
                      ),
                      CommonFunctions.blankSpace(height: height*0.02),
                      Text('20:21',
                      style: TextStyle(fontSize: 20,
                      fontFamily: 'Roboto Mono',
                      fontWeight: FontWeight.w600
                      ),
                      ),
                      CommonFunctions.blankSpace(height: height*0.02),
                      Text('27'.tr,
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        decoration: TextDecoration.underline,
                      ),
                      ),
                    ],
                  ),
                ),
                CommonFunctions.blankSpace(height: height*0.04),
               Center(
                 child: Container(
                   width: width,
                     child: CommonFunctions.customElevatedBtn(context: context,
                      elvBtnWidth: width,
                      onPressed:(){
                        AwesomeDialog(
                          context: context,
                          animType: AnimType.scale,
                          dialogType: DialogType.warning,
                          body: Center(child: Text('95'.tr,
                            style: TextStyle(fontStyle: FontStyle.italic,fontWeight: FontWeight.bold),
                          ),),
                          title: 'This is Ignored',
                          desc:   'This is also Ignored',
                          btnCancelText: 'CANCEL',
                          btnOkText: 'OK',
                          btnOkColor: Color(0xff1f41bb),
                          autoDismiss: true,
                          btnCancelColor: Color(0xff1f41bb),
                          btnOkOnPress: () {
                           Get.offAllNamed('home');
                          },
                          btnCancelOnPress: (){

                          }
                        ).show();
                      },
                      color: primaryColor,
                      name: '28'.tr)),
               )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
