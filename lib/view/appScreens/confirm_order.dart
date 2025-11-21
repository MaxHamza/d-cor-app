import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constant/common_functions.dart';
import '../../utils/color.dart';
import '../../widgets/custom_text_form_field.dart';

class ConfirmOrder extends StatefulWidget {
   ConfirmOrder({Key? key}) : super(key: key);

  @override
  State<ConfirmOrder> createState() => _ConfirmOrderState();
}

class _ConfirmOrderState extends State<ConfirmOrder> {
 final GlobalKey<FormState>formKey=GlobalKey<FormState>();

 TextEditingController controller=TextEditingController();
 String? selectedValue="65".tr;
 List<String>colors=["69".tr,"70".tr,"71".tr,"72".tr,"73".tr];
 bool dropIcon=false;
 Map<String, dynamic> data = Get.arguments;
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      resizeToAvoidBottomInset: true,
       body: SingleChildScrollView(
         child: Column(
           children: [
             Container(
               height: height * 0.4,
               width: width,
               decoration: BoxDecoration(
                 color: data['colors'][0],
               ),
               child: Padding(
                 padding: EdgeInsets.symmetric(
                     vertical: height * 0.04, horizontal: width * 0.05),
                 child: Row(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     InkWell(
                       onTap: () {
                         Get.back();
                       },
                       child: Container(
                         height: 36,
                         width: 36,
                         decoration: BoxDecoration(
                           borderRadius:
                           const BorderRadius.all(Radius.circular(20)),
                           color: white,
                         ),
                         child: Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 10),
                           child: Icon(
                             Icons.arrow_back_ios,
                             color: data['colors'][0],
                           ),
                         ),
                       ),
                     ),
                     CommonFunctions.blankSpace(width:width*0.03),
                     SizedBox(
                       width:width*0.6 ,
                       child: Text('63'.tr,style: TextStyle(
                         fontFamily: 'articulat-cf',
                         color: white,
                         fontSize: height*0.03,
                         fontWeight: FontWeight.bold
                       ),),
                     )
                   ],
                 ),
               ),
             ),
             Container(
               padding: EdgeInsets.symmetric(
                   horizontal: width * 0.05, vertical: height * 0.03),
               child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 Form(
                key:formKey ,
                  child: Column(
                    children: [
                      CustomTextFormField(controller: controller,
                      enBorder: true,
                      color: data['colors'][0],
                      onChanged: (value){},
                        hintText: '64'.tr,
                        keyboardType: TextInputType.number,
                        validator: (value){},
                        space: width,
                      ),
                      CommonFunctions.blankSpace(height: height*0.02),
                      Container(
                          padding:const EdgeInsets.all(10),
                          width: width * 0.85,
                          height: 64,
                          decoration:const BoxDecoration(
                              color: Color(0xfff1f4ff),
                              borderRadius: BorderRadius.all(Radius.circular(10))
                          ),
                          child: PopupMenuButton(
                              onSelected: (String value) {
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
                                return colors.map((e){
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
                    ],
                  )),
                 CommonFunctions.blankSpace(height: height*0.1),
                 Text('66'.tr,
                 textAlign: TextAlign.center,
                   style: TextStyle(
                     color: Color(0xff4f5e92),
                   ),
                 )
               ])),
             CommonFunctions.blankSpace(height: height*0.085),
             Container(
                 padding: EdgeInsets.symmetric(horizontal: width*0.04),
                 height:height*0.11,
                 width: width,
                 decoration: BoxDecoration(
                   boxShadow: [
                     BoxShadow(
                         blurRadius: 3,
                         color: Colors.grey,
                         blurStyle: BlurStyle.outer
                     )
                   ],
                   borderRadius: BorderRadius.only(topLeft:Radius.circular(25) ,topRight:Radius.circular(25) ),
                 ),
                 child: Row(
                   children: [
                     Container(
                       width: width*0.3,
                       child: Column(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           Text('68'.tr,style: TextStyle(
                             fontSize: height*0.025,
                               fontFamily: 'articulat-cf',
                             color: data['colors'][0],
                             fontWeight: FontWeight.w500
                           ),),
                           CommonFunctions.blankSpace(height: height*0.005),
                           Text('300\$',style: TextStyle(
                             fontFamily: 'Urbane',
                           color: data['colors'][0],
                             fontSize: height*0.025,
                             fontWeight: FontWeight.bold
                           ))
                         ],
                       ),
                     ),
                     CommonFunctions.blankSpace(height: height*0.02),
                     Container(
                       padding: EdgeInsets.symmetric(horizontal: width*0.01),
                       width: width*0.6,
                       height: 47.53,
                       child: MaterialButton(onPressed: (){
                         Get.toNamed('orderPlaced',arguments: data);
                       },
                         color:data['colors'][0],
                         shape: RoundedRectangleBorder(
                           borderRadius: BorderRadius.all(Radius.circular(10))
                         ),
                       child: Text('67'.tr,style: TextStyle(
                         fontFamily: 'Urbane',
                         color: white
                       ),),
                       ),
                     )
                   ],
                 )
             ),
           ],
         ),
       ),
    );
  }
}