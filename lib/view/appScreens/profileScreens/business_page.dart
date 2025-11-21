import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mad_apps/language/locale_controller.dart';
import 'package:mad_apps/utils/color.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import '../../../constant/common_functions.dart';

class BusinessPage extends StatelessWidget {
   BusinessPage({Key? key}) : super(key: key);

  List<String>btnNav=['home','search','profile'];

  Map<String,dynamic>data=Get.arguments;
  LocaleController con=Get.find();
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
                data['index']=index;
                if(data['index']==1){}
                else if(data['index']==index){
                  Get.back();
                }
                else{
                  Get.toNamed(btnNav[data['index']] );
                }
            },
            items: [
              SalomonBottomBarItem(icon:const Icon(Icons.home_max), title: Text('44'.tr,style: TextStyle(
                fontSize: height*0.011,
              ),),
                selectedColor: white,
                unselectedColor: white,
              ),
              SalomonBottomBarItem(icon:const Icon(Icons.search), title: Text('45'.tr,style: TextStyle(
                fontSize: height*0.011,
              ),),
                selectedColor: white,
                unselectedColor: white,
              ),
              SalomonBottomBarItem(icon:const Icon(Icons.person), title: Text('46'.tr,style: TextStyle(
                fontSize: height*0.011,
              ),),
                selectedColor: white,
                unselectedColor: white,
              ),
            ]),
      ) ,
      backgroundColor: primaryColor2,
      body: Container(
        padding: EdgeInsets.symmetric(
          horizontal: width*0.05,
          vertical: height*0.04,
        ),
        child: SingleChildScrollView(
          physics:const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(onPressed: (){
                    Get.back();
                  }, icon: Icon(con.initialLan==Locale('en')?Icons.navigate_before:Icons.navigate_next_outlined,color:white,
                    size: height*0.045,
                  ),),
                  CommonFunctions.blankSpace(width: width*0.01),
                  Text('83'.tr,
                    style: TextStyle(
                        color: white,
                        fontSize: height*0.03,
                    ),
                  )
                ],
              ),
              CommonFunctions.blankSpace(height: height*0.03),
              Row(
                children: [
                  Text('33'.tr,style: TextStyle(
                    color: white,
                  ),),
             const Spacer(),
                  Text('34'.tr,style: TextStyle(
                    color: Color(0xff1cdddd),
                  ),),
                  Icon(Icons.navigate_next_outlined,
                  color: Color(0xff1cdddd),
                  )
                ],
              ),
              CommonFunctions.blankSpace(height: height*0.02),
              Container(
                width: width,
                height: height*0.25,
                child: ListView.builder(
                  physics:const BouncingScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    itemCount: 3,
                    itemBuilder: (context,index){
                  return Row(
                    children: [
                      Image.asset('assets/images/img_15.png',
                      height: height*0.2,
                        fit: BoxFit.fill,
                        width: width*0.5,
                      ),
                      CommonFunctions.blankSpace(width: width*0.06),
                    ],
                  );
                }),
              ),
              CommonFunctions.blankSpace(height: height*0.02),
              Container(
                width: width*0.7,
                height: 3,
                color: white,
              ),
              CommonFunctions.blankSpace(height: height*0.04),
              Align(
                alignment: Alignment.center,
                child: Container(
                  height: height*0.3,
                  width: width*0.8,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/images/img_16.png',
                      width: 40,
                        height: 30,
                      ),
                      CommonFunctions.blankSpace(width: width*0.03),
                      Text('84'.tr,
                      style: TextStyle(
                        color: white
                      ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
