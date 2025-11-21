import 'package:clippy_flutter/arc.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mad_apps/constant/common_functions.dart';
import 'package:mad_apps/language/locale_controller.dart';
import 'package:mad_apps/utils/color.dart';
import 'package:mad_apps/widgets/custom_text_form_field.dart';
import '../../constant/custom_clipper.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({Key? key}) : super(key: key);
 final GlobalKey formKey=GlobalKey<FormState>();
  TextEditingController emailCon=TextEditingController();
  TextEditingController passCon=TextEditingController();
  //LocaleController lan=Get.find();
  @override
  Widget build(BuildContext context) {
    double height=MediaQuery.of(context).size.height;
    double width=MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor:const Color(0xff697bbd),
     resizeToAvoidBottomInset: true,
     body: ClipPath(
       clipper: SignInUpClipper(),
       child: Container(
         height: height,
         padding: EdgeInsets.symmetric(vertical: height*0.04,horizontal: width*0.035),
         decoration: BoxDecoration(
           color: Colors.white,
         ),
         child:SingleChildScrollView(
           physics: BouncingScrollPhysics(),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.center,
             children: [
               Row(
                 children: [
                 IconButton(onPressed: (){
                   Get.back();
                 }, icon: Icon(Icons.arrow_back_ios_new_sharp,)),
                   Spacer(),
                   Image.asset('assets/images/img_2.png',
                   width: width*0.2,
                     height: height*0.1,
                   ),
               ],),
               CommonFunctions.blankSpace(height: height*0.02),
               Text('5'.tr,
               textAlign: TextAlign.center,
               style: TextStyle(
                 fontFamily: 'Urbane',
                 fontSize: 32,
                 color: primaryColor,
                 fontWeight: FontWeight.w600
               ),
               ),
               CommonFunctions.blankSpace(height: height*0.02),
               Text('6'.tr,
               style: TextStyle(
                 fontFamily: 'Urbane',
                 fontWeight: FontWeight.bold,
               ),
               ),
               CommonFunctions.blankSpace(height: height*0.05),
              Form(
                key:formKey ,
                child: Column(
                  children: [
                    CustomTextFormField(
                      color: primaryColor,
                      space: width*0.85,
                      hintText: '7'.tr,
                      onChanged: (text){
                      emailCon.text=text;
                    },
                    controller: emailCon,
                     keyboardType: TextInputType.emailAddress,
                      validator: (value){
                       if(value==null||value.isEmpty){
                         return "Please enter your email";
                       }
                       else{
                         return null;
                       }

                      },
                    ),
                    CommonFunctions.blankSpace(height: height*0.03),
                    CustomTextFormField(
                      color: primaryColor,
                      space: width*0.85,
                      controller: passCon,
                        onChanged: (value){
                        passCon.text=value;
                    },
                      hintText: '8'.tr,
                      keyboardType: TextInputType.visiblePassword,
                    ),
                  ],
                ),
              ),
               CommonFunctions.blankSpace(height: height*0.02),
               Align(
                 alignment: Alignment.centerRight,
                 child: TextButton(child: Text('9'.tr,
                   style: TextStyle(
                       color: primaryColor
                   ),
                 ),
                   onPressed: (){},
                 ),
               ),
               CommonFunctions.blankSpace(height: height*0.03),
            Container(
                width: width*0.8,
                child:CommonFunctions.customElevatedBtn(context: context,
                   name: '13'.tr,
                   elvBtnWidth: width*0.8,
                   onPressed: (){
                  Get.offAllNamed('home');
                   },
                   color: primaryColor)),
               CommonFunctions.blankSpace(height: height*0.02),
                Text('10'.tr,style:const TextStyle(
                 fontFamily: 'Montserrat',
                 color: Color(0xff626262),
               ),),
               CommonFunctions.blankSpace(height: height*0.01),
               Row(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   Image.asset('assets/images/img_3.png',
                     width: 32.3,
                     height: 38,
                   ),
                   CommonFunctions.blankSpace(width: width*0.04),
                   Image.asset('assets/images/img_4.png',
                   width: 32.3,
                     height: 38,
                   ),
                   CommonFunctions.blankSpace(width: width*0.04),
                   Image.asset('assets/images/img_5.png',
                   width: 32.3,
                     height: 38,
                   ),
                 ],
               ),
               CommonFunctions.blankSpace(height: height*0.055),
               RichText(text: TextSpan(
                 children: [
                   TextSpan(text: '11'.tr,style: TextStyle(
                     color: Colors.black,
                     fontFamily: 'Montserrat',
                   )),
                   TextSpan(text: '12'.tr,
                   style: TextStyle(
                       fontFamily: 'Montserrat',
                     decoration: TextDecoration.underline,
                     color: primaryColor
                   )
                   )
                 ]
               ))
             ],
           ),
         ) ,
       ),
     )
    );
  }
}
