import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mad_apps/constant/common_functions.dart';
import 'package:mad_apps/language/locale_controller.dart';
import 'package:mad_apps/utils/color.dart';
import 'package:mad_apps/view/appScreens/widgets/custom_details_container.dart';

class DetailsPage extends StatelessWidget {
   DetailsPage({Key? key}) : super(key: key);
   LocaleController lan=Get.find();
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    Map<String, dynamic> data = Get.arguments;
    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            Container(
              height: height * 0.4,
              width: width,
              decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage(data['images']), fit: BoxFit.fill)),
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
                          color: data['colors'][0],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Icon(
                            Icons.arrow_back_ios,
                            color: white,
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: () {},
                      child: Container(
                        height: 36,
                        width: 36,
                        decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(20)),
                          color: white,
                        ),
                        child: Icon(
                          Icons.share,
                          color: data['colors'][0],
                        ),
                      ),
                    ),
                    CommonFunctions.blankSpace(width: width * 0.01),
                    InkWell(
                      onTap: () {},
                      child: Container(
                        height: 36,
                        width: 36,
                        decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(20)),
                          color: white,
                        ),
                        child: Icon(
                          Icons.favorite_outlined,
                          color: data['colors'][0],
                        ),
                      ),
                    ),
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
                  Row(
                    children: [
                      Text(
                        data['title'],
                        style: TextStyle(
                            fontFamily: 'articulat-cf',
                            color: Color(0xff6e7795),
                        fontSize: height*0.016
                        ),
                      ),
                      CommonFunctions.blankSpace(width: width * 0.01),
                      Icon(
                        Icons.star_rounded,
                        color: Colors.amberAccent,
                      ),
                      CommonFunctions.blankSpace(width: width * 0.01),
                      Text(
                        '5.0',
                        style: TextStyle(
                            fontFamily: 'articulat-cf',
                          fontSize:   height*0.016,
                            color: Color(0xff6e7795),
                            fontWeight: FontWeight.bold),
                      ),
                      const Spacer(),
                      Container(
                        decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.all(Radius.circular(4.84)),
                            border: Border.all(
                              color: Color(0xff6e7795),
                            )),
                        child: Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: Text(
                            '54'.tr,
                            style: TextStyle(
                              fontFamily: 'articulat-cf',
                              fontSize: height*0.016,
                              color: Color(0xff6e7795),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  CommonFunctions.blankSpace(height: height * 0.02),
                  Text(
                    data['widgetTitle'][0],
                    style: TextStyle(
                      fontFamily: 'articulat-cf',
                      fontSize: width * 0.06,
                      fontWeight: FontWeight.bold,
                      color: data['colors'][0],
                    ),
                  ),
                  CommonFunctions.blankSpace(height: height * 0.01),
                  Row(
                    children: [
                      CustomDetailsContainer(
                          color: data['colors'][3], title: '57'.tr),
                      CommonFunctions.blankSpace(width: width*0.01),
                      CustomDetailsContainer(
                          color: data['colors'][3], title: '56'.tr),
                      CommonFunctions.blankSpace(width: width*0.01),
                      CustomDetailsContainer(
                          color: data['colors'][3], title: '55'.tr),
                    ],
                  ),
                  CommonFunctions.blankSpace(height: height*0.03),
                  Text('60'.tr,  style: TextStyle(
                    fontFamily: 'articulat-cf',
                    fontSize: width * 0.05,
                    fontWeight: FontWeight.w600,
                    color: data['colors'][0],
                  ),),
                  CommonFunctions.blankSpace(height: height*0.02),
                  Text(data['widgetTitle'][1],
                  style: TextStyle(
                    fontFamily: 'articulat-cf',
                    color: data['colors'][2],
                  ),
                  ),
                  CommonFunctions.blankSpace(height: height*0.03),
                  Row(
                    children: [
                      Image.asset('assets/images/img_10.png',color: data['colors'][0],
                        height: height*0.03,
                      ),
                      CommonFunctions.blankSpace(width: width*0.01),
                      Text('215 x 300',style: TextStyle(
                        fontFamily: 'articulat-cf',
                        fontSize: height*0.012,
                        color: data['colors'][0],
                      ),),
                      CommonFunctions.blankSpace(width: width*0.03),
                      Image.asset('assets/images/img_11.png',color: data['colors'][0],
                        height: height*0.03,
                      ),
                      CommonFunctions.blankSpace(width: width*0.01),
                      Text('5'+'59'.tr,style: TextStyle(
                        fontFamily: 'articulat-cf',
                        fontSize: height*0.012,
                        color: data['colors'][0],
                      ),),
                      CommonFunctions.blankSpace(width: width*0.03),
                      Image.asset('assets/images/img_12.png',color: data['colors'][0],
                        height: height*0.03,
                      ),
                      CommonFunctions.blankSpace(width: width*0.01),
                      Text('2'+'58'.tr,style: TextStyle(
                        fontFamily: 'articulat-cf',
                        fontSize: height*0.012,
                        color: data['colors'][0],
                      ),),
                    ],
                  ),
                  CommonFunctions.blankSpace(height: height*0.095),
                ],
              ),
            ),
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
                     InkWell(
                       onTap: () {},
                       child: Container(
                         height: height * 0.05,
                         width: height * 0.05,
                         child: Center(child: Text('-', style: TextStyle(
                             fontFamily: 'Urbane',
                             color: data['colors'][0],
                             fontWeight: FontWeight.bold
                         ),)),
                         decoration: BoxDecoration(
                           border: Border.all(
                             width: 2,
                           ),
                           borderRadius: BorderRadius.all(
                               Radius.circular(50)),
                         ),
                       ),
                     ),
                     CommonFunctions.blankSpace(width: width * 0.01),
                     Text(
                       '01', style: TextStyle(
                       fontWeight: FontWeight.bold,
                       fontFamily: 'Urbane',
                       fontSize: height * 0.025,
                       color: data['colors'][0],
                     ),),
                     CommonFunctions.blankSpace(width: width * 0.01),
                     InkWell(
                       onTap: () {},
                       child: Container(
                         height: height * 0.05,
                         width: height * 0.05,
                         child: Center(
                           child: Text('+',
                             textAlign: TextAlign.center,
                             style: TextStyle(
                                 fontFamily: 'Urbane',
                                 color: white,
                                 fontWeight: FontWeight.bold
                             ),),
                         ),
                         decoration: BoxDecoration(
                           color: data['colors'][0],
                           borderRadius: BorderRadius.all(
                               Radius.circular(50)),
                         ),
                       ),
                     ),
                     CommonFunctions.blankSpace(width: width * 0.02),
                     InkWell(
                       onTap: () {
                         Get.toNamed('cart',arguments: data);
                       },
                       child: Container(
                         height: height * 0.07,
                         width: width * 0.27,
                         decoration: BoxDecoration(
                             color: data['colors'][0],
                             borderRadius: lan.initialLan == const Locale('en')
                                 ? BorderRadius.only(
                                 topLeft: Radius.circular(13.89),
                                 bottomLeft: Radius.circular(13.89))
                                 : BorderRadius.only(
                                 topRight: Radius.circular(13.89),
                                 bottomRight: Radius.circular(13.89)
                             )),
                         child: Center(
                           child: Text('61'.tr,
                             textAlign: TextAlign.center,
                             style: TextStyle(
                               color: white,
                               fontSize: 8,
                             ),),
                         ),
                       ),
                     ),
                     CommonFunctions.blankSpace(width: width * 0.005),
                     InkWell(
                       onTap: () {
                         Get.toNamed('confirmOrder', arguments: data);
                       },
                       child: Container(
                         height: height * 0.07,
                         width: width * 0.27,
                         decoration: BoxDecoration(
                           color: data['colors'][0],
                           borderRadius: lan.initialLan== const Locale('en')
                               ? BorderRadius.only(
                             topRight: Radius.circular(13.89),
                             bottomRight: Radius.circular(13.89),)
                               : BorderRadius.only(
                             topLeft: Radius.circular(13.89),
                             bottomLeft: Radius.circular(13.89),),
                         ),
                         child: Center(
                           child: Text('62'.tr,
                             textAlign: TextAlign.center,
                             style: TextStyle(
                               color: white,
                               fontSize: 8,
                             ),),
                         ),
                       ),
                     ),
                   ],
                 ),
                )
          ],
        ),
      ),
    );
  }
}
