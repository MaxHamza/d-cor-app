import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constant/common_functions.dart';
import '../../constant/custom_clipper.dart';
import '../../utils/color.dart';
import '../../widgets/custom_text_form_field.dart';

class SignUp extends StatefulWidget {
  SignUp({Key? key}) : super(key: key);

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController emailCon = TextEditingController();
  TextEditingController passCon = TextEditingController();
  TextEditingController passConfirm = TextEditingController();
  TextEditingController nameCon = TextEditingController();
  TextEditingController phoneCon = TextEditingController();
  var cities = [
    '19'.tr,
    '20'.tr,
    '21'.tr,
  ];
  String? selectedValue='18'.tr;
   bool dropIcon=false;
   @override
  void dispose() {
    emailCon.dispose();
    passCon.dispose();
    passConfirm.dispose();
    nameCon.dispose();
    phoneCon.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor:const Color(0xff697bbd),
      body: ClipPath(
        clipBehavior: Clip.hardEdge,
        clipper:SignInUpClipper(),
        child: Container(
          height: height,
          padding: EdgeInsets.symmetric(
              vertical: height * 0.04, horizontal: width * 0.045),
          decoration: BoxDecoration(
            color: Colors.white,
          ),
          child: SingleChildScrollView(
            physics:const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    IconButton(
                        onPressed: () {
                          Get.back();
                        },
                        icon: Icon(
                          Icons.arrow_back_ios_new_sharp,
                        )),
                    Spacer(),
                    Image.asset(
                      'assets/images/img_6.png',
                      width: width * 0.13,
                      height: height * 0.1,
                    ),
                  ],
                ),
                CommonFunctions.blankSpace(height: height * 0.02),
                Text(
                  '14'.tr,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Urbane',
                      fontSize: 28,
                      color: primaryColor,
                      fontWeight: FontWeight.w600),
                ),
                CommonFunctions.blankSpace(height: height * 0.02),
                Text(
                  textAlign: TextAlign.center,
                  '15'.tr,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Urbane',
                  ),
                ),
                CommonFunctions.blankSpace(height: height * 0.04),
                Form(
                  key: formKey,
                  child: Column(
                    children: [
                      CustomTextFormField(
                        color: primaryColor,
                        space: width * 0.85,
                        hintText: '7'.tr,
                        onChanged: (text) {
                          emailCon.text = text;
                        },
                        controller: emailCon,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter your email";
                          } else {
                            return null;
                          }
                        },
                      ),
                      CommonFunctions.blankSpace(height: height * 0.03),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomTextFormField(
                              color: primaryColor,
                              space: width * 0.425,
                              keyboardType: TextInputType.text,
                              hintText: '16'.tr,
                              controller: nameCon,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your name';
                                } else {
                                  return null;
                                }
                              },
                              onChanged: (value) {}),
                          CommonFunctions.blankSpace(width: width * 0.01),
                          CustomTextFormField(
                              color: primaryColor,
                              space: width * 0.425,
                              keyboardType: TextInputType.phone,
                              hintText: '17'.tr,
                              controller: phoneCon,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your phone number';
                                } else {
                                  return null;
                                }
                              },
                              onChanged: (value) {}),
                        ],
                      ),
                      CommonFunctions.blankSpace(height: height * 0.03),
                      Container(
                        padding:const EdgeInsets.all(10),
                          width: width * 0.85,
                          height: 64,
                          decoration:const BoxDecoration(
                            color: Color(0xfff1f4ff),
                            borderRadius: BorderRadius.all(Radius.circular(10))
                          ),
                          child: PopupMenuButton(
                              onSelected: (value) {
                                setState(() {
                                  selectedValue = value;
                                  dropIcon=false;
                                });
                              },
                              position: PopupMenuPosition.under,// لون القائمة المنسدلة
                              offset:const Offset(0, 13),
                              onOpened: (){
                                dropIcon=true;
                                setState(() {});
                              },
                              onCanceled: (){
                                dropIcon=false;
                                setState(() {});
                              },
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              itemBuilder: (context){
                            return cities.map((e){
                              return PopupMenuItem(value: e,child: Column(
                                children: [
                                  Text(e),
                                  CommonFunctions.blankSpace(height:height*0.02 ),
                                  CommonFunctions.divider(),
                                ],
                              ),
                              );
                            }).toList();
                          },
                              child:  Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    selectedValue!,
                                    style:const TextStyle(color: Colors.black),
                                  ),
                                  Icon(dropIcon==true?Icons.keyboard_arrow_up:
                                  Icons.keyboard_arrow_down, color: Colors.black),
                                ],
                              ))),
                      CommonFunctions.blankSpace(height: height * 0.03),
                      CustomTextFormField(
                        space: width * 0.85,
                        color: primaryColor,
                        controller: passCon,
                        onChanged: (value) {
                          passCon.text = value;
                        },
                        hintText: '8'.tr,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          } else {
                            return null;
                          }
                        },
                        keyboardType: TextInputType.visiblePassword,
                      ),
                      CommonFunctions.blankSpace(height: height * 0.03),
                      CustomTextFormField(
                        color: primaryColor,
                        space: width * 0.85,
                        controller: passConfirm,
                        onChanged: (value) {
                          passConfirm.text = value;
                        },
                        hintText: '22'.tr,
                        keyboardType: TextInputType.visiblePassword,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please confirm your password';
                          } else {
                            return null;
                          }
                        },
                      ),
                      CommonFunctions.blankSpace(height: height*0.02),
                   SizedBox(
                       width: width*0.85,
                       child:CommonFunctions.customElevatedBtn(context: context,
                          elvBtnWidth: width ,
                          onPressed: (){
                       if(formKey.currentState!.validate()){
                         Get.toNamed('vertification');
                       }
                         },
                          color: primaryColor,
                          name: "3".tr)),
                    ],
                  ),
                ),
                CommonFunctions.blankSpace(height: height*0.075),
                RichText(text: TextSpan(
                    children: [
                      TextSpan(text: '23'.tr,style: TextStyle(
                          color: Colors.black,
                    fontFamily: 'Montserrat'
                      )),
                     TextSpan(text: '24'.tr,
                          style: TextStyle(
                              decoration: TextDecoration.underline,
                              color: primaryColor,
                              fontFamily: 'Montserrat'
                          )
                      )]
                ))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
