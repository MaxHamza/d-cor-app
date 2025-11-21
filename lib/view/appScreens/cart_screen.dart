import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constant/common_functions.dart';
import '../../utils/color.dart';

class CartScreen extends StatelessWidget {
   CartScreen({Key? key}) : super(key: key);
  final Map<String,dynamic>data=Get.arguments;
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: width,
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.05, vertical: height * 0.03),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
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
                    CommonFunctions.blankSpace(width:width*0.03),
                    SizedBox(
                      width:width*0.6 ,
                      child: Text(
                        textAlign: TextAlign.center,
                        '96'.tr,style: TextStyle(
                          color: data['colors'][0],
                          fontFamily: 'articulat-cf',
                          fontSize: height*0.03,
                          fontWeight: FontWeight.bold
                      ),),
                    )
                  ],
                ),
                CommonFunctions.blankSpace(height: height*0.02),
                Container(
                  padding: EdgeInsets.symmetric(vertical: height*0.005,horizontal: width*0.02),
                  width: width*0.46,
                  height: height*0.26,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(35)),
                      boxShadow: [
                      BoxShadow(
                      blurRadius: 3,
                      color: data['colors'][0],
                      blurStyle: BlurStyle.outer
                  ),
                      ],
                    border: Border(
                      bottom: BorderSide(
                        width: 5,
                       color: data['colors'][0],
                      ),
                      top: BorderSide(
                        width: 1,
                        color: data['colors'][0],
                      ),
                      left: BorderSide(
                        width: 2,
                        color: data['colors'][0],
                      ),
                      right: BorderSide(
                        width: 2,
                        color: data['colors'][0],
                      ),
                    )
                  ),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: Icon(Icons.cancel,
                          color: data['colors'][0],
                        ),
                      ),
                        CircleAvatar(
                          radius: height*0.04,
                          child: Image.asset('assets/images/img_18.png',
                          ),
                        ),
                      CommonFunctions.blankSpace(height: height*0.01),
                     Text(data['widgetTitle'][0],style: TextStyle(
                       fontFamily: 'articulat-cf',
                     ),),
                      CommonFunctions.blankSpace(height: height*0.01),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('69'.tr +'50x200',
                            style: TextStyle(
                                fontFamily: 'articulat-cf',
                              color: Color(0xff566084)
                            ),
                          ),
                          CommonFunctions.blankSpace(width: width*0.02),
                          Container(
                            decoration: BoxDecoration(
                              color: data['colors'][0],
                                borderRadius:
                                BorderRadius.all(Radius.circular(4.84)),),
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: Text(
                                '54'.tr,
                                style: TextStyle(
                                  fontFamily: 'articulat-cf',
                                  fontSize: height*0.016,
                                  color: white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      CommonFunctions.blankSpace(height: height*0.01),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          InkWell(
                            onTap: () {},
                            child: Container(
                              height: height * 0.04,
                              width: height * 0.04,
                              child: Center(child: Text('-', style: TextStyle(
                                  fontFamily: 'articulat-cf',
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
                            fontFamily: 'articulat-cf',
                            fontWeight: FontWeight.bold,
                            fontSize: height * 0.025,
                            color: data['colors'][0],
                          ),),
                          CommonFunctions.blankSpace(width: width * 0.01),
                          InkWell(
                            onTap: () {},
                            child: Container(
                              height: height * 0.04,
                              width: height * 0.04,
                              decoration: BoxDecoration(
                                color: data['colors'][0],
                                borderRadius:const BorderRadius.all(
                                    Radius.circular(50)),
                              ),
                              child: Center(
                                child: Text('+',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontFamily: 'articulat-cf',
                                      color: white,
                                      fontWeight: FontWeight.bold
                                  ),),
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
            ),
          Spacer(),
          Container(
              padding: EdgeInsets.symmetric(horizontal: width*0.04,),
              height:height*0.2,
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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: width*0.3,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('68'.tr,style: TextStyle(
                            fontFamily: 'articulat-cf',
                            fontSize: height*0.025,
                            color: data['colors'][0],
                            fontWeight: FontWeight.w500
                        ),),
                        CommonFunctions.blankSpace(height: height*0.005),
                        Text('700\$',style: TextStyle(
                            color: data['colors'][0],
                            fontFamily: 'Urbane',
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
                    child: MaterialButton(onPressed: (){},
                      color:data['colors'][0],
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10))
                      ),
                      child: Text('97'.tr,style: TextStyle(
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
    );
  }
}
