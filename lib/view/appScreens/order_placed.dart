import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constant/common_functions.dart';
import '../../utils/color.dart';

class OrderPlaced extends StatelessWidget {
   OrderPlaced({Key? key}) : super(key: key);
  Map<String, dynamic> data = Get.arguments;
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
   return Scaffold(
     resizeToAvoidBottomInset: true,
     body: Column(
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
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               mainAxisAlignment: MainAxisAlignment.start,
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
                const Spacer(),
                 Center(
                   child: SizedBox(
                     width:width*0.6,
                     child: Text('74'.tr,
                       textAlign: TextAlign.center,
                       style: TextStyle(
                           fontFamily: 'articulat-cf',
                         color: white,
                         fontSize: height*0.03,
                         fontWeight: FontWeight.bold
                     ),),
                   ),
                 ),
              const   Spacer(),
               ],
             ),
           ),
         ),
        const Spacer(),
         Container(
             padding: EdgeInsets.symmetric(
                 horizontal: width * 0.05, vertical: height * 0.03),
             child: Column(
                 children: [
                   Text('75'.tr,
                   textAlign: TextAlign.center,
                     style: TextStyle(
                       color: data['colors'][4],
                     ),
                   ),
                 ])),
         Spacer(),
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
             child: Center(
               child: Container(
                 padding: EdgeInsets.symmetric(horizontal: width*0.01),
                 width: width,
                 height: 47.53,
                 child: MaterialButton(onPressed: (){
                   Get.offAllNamed('home');
                 },
                   color:data['colors'][0],
                   shape: RoundedRectangleBorder(
                       borderRadius: BorderRadius.all(Radius.circular(10))
                   ),
                   child: Text('76'.tr,style: TextStyle(
                     fontFamily: 'Urbane',
                       color: white
                   ),),
                 ),
               ),
             )
         ),
       ],
     ),
   );
  }
}
