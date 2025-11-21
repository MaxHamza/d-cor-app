import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mad_apps/constant/common_functions.dart';
import 'package:mad_apps/view/appScreens/profileScreens/widgets/custom_menu_item.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

import '../../../utils/color.dart';

class ProfileScreen extends StatefulWidget {
   ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
    Map<String,dynamic>data=Get.arguments;
  List<String>btnNav=['home','search','profile'];
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      bottomNavigationBar:Container(
        width: width,
        decoration: BoxDecoration(
          color:data['colors'][0],
          borderRadius:const BorderRadius.all(Radius.circular(18)),
        ),
        child: SalomonBottomBar(
            currentIndex: data['index'],
            backgroundColor: Colors.transparent,
            onTap: (index){
              setState(() {
                data['index']=index;
                if(data['index']!=1){
                  Get.toNamed(btnNav[data['index']] );}
              });
            },
            items: [
              SalomonBottomBarItem(icon: Icon(Icons.home_max), title: Text('44'.tr,style: TextStyle(
                fontSize: height*0.01,
              ),),
                selectedColor: white,
                unselectedColor: white,
              ),
              SalomonBottomBarItem(icon: Icon(Icons.search), title: Text('45'.tr,style: TextStyle(
              fontSize: height*0.01,
              )),
                selectedColor: white,
                unselectedColor: white,
              ),
              SalomonBottomBarItem(icon: Icon(Icons.person), title: Text('46'.tr,style: TextStyle(
                fontSize: height*0.01,
              )),
                selectedColor: white,
                unselectedColor: white,
              ),
            ]),
      ) ,
      body: Container(
        padding: EdgeInsets.symmetric(
          horizontal: width*0.05,
        vertical: height*0.03,
        ),
        child:SingleChildScrollView(
          physics:const BouncingScrollPhysics(),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(onPressed: (){
                    Get.back();
                  }, icon: Icon(Icons.navigate_before,color:data['colors'][0],
                  size: height*0.045,
                  ),),
                  CommonFunctions.blankSpace(width: width*0.01),
                  Text('46'.tr,
                  style: TextStyle(
                    color: data['colors'][0],
                    fontSize: height*0.04
                  ),
                  )
                ],
              ),
              CommonFunctions.blankSpace(height: height*0.03),
              Container(
                width: width,
                height: height*0.15,
                decoration: BoxDecoration(
                   color: data['colors'][0],
                  borderRadius:const BorderRadius.all(Radius.circular(15)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/img_14.png',
                    height: height*0.07,
                      width: height*0.07,
                    ),
                    CommonFunctions.blankSpace(width: width*0.02),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('77'.tr,style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: white
                        ),),
                        CommonFunctions.blankSpace(height: height*0.02),
                        Row(
                          children: [
                            Icon(Icons.location_on,color: white,),
                            CommonFunctions.blankSpace(width: width*0.01),
                            Text('18'.tr,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                              color: white
                            ),),
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),
              CommonFunctions.blankSpace(height: height*0.1),
              CustomMenuItem(title: '78'.tr, color: data['colors'][0]),
              CommonFunctions.blankSpace(height: height*0.02),
              CustomMenuItem(title: '79'.tr, color: data['colors'][0]),
              CommonFunctions.blankSpace(height: height*0.02),
              CustomMenuItem(title: '80'.tr, color: data['colors'][0]),
              CommonFunctions.blankSpace(height: height*0.02),
              CustomMenuItem(title: '81'.tr, color: data['colors'][0]),
              CommonFunctions.blankSpace(height: height*0.21),
              Row(
                children: [
                  TextButton(onPressed: (){
                    Get.toNamed('business',arguments: data);
                  }, child: Text('83'.tr,
                  style: TextStyle(
                    decoration: TextDecoration.underline,
                    fontSize: width*0.035,
                    ),
                  )),
                  TextButton(onPressed: (){}, child: Text('82'.tr,
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      fontSize: width*0.035,
                    ),
                  )),
                  TextButton(onPressed: (){}, child: Text('7'.tr,
                    style: TextStyle(
                      fontSize: width*0.035,
                      decoration: TextDecoration.underline,
                    ),
                  )),
                ],
              )
            ],
          ),
        ) ,
      ),
    );
  }
}
