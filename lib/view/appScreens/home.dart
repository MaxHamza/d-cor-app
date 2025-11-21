import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mad_apps/constant/common_functions.dart';
import 'package:mad_apps/utils/color.dart';
import 'package:mad_apps/view/appScreens/widgets/custom_container.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin{
  late TabController _tabController;
  @override
  void initState() {
    _tabController=TabController(length: 3, vsync: this);
    super.initState();
  }
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
   List<List<Color>>tabColors=[
    [const Color(0xff0d1c4f),const Color(0xff01AAD5),const Color(0xff9FB4FC),const Color(0xffe9edf9),const Color(0xff868da6)],
     [const Color(0xff0D4F28),const Color(0xff01D56B),const Color(0xff89B89D),const Color(0xffe6e6e6),const Color(0xff86a693)],
     [const Color(0xff0D4F28),const Color(0xff01D56B),const Color(0xff89B89D),const Color(0xffe6e6e6),const Color(0xff868da6)]
   ];
  List<String>profileImages=['assets/images/img_7.png','assets/images/img_13.png'];
  Map<int,List<String>>tabImages={
     0:['assets/images/img_8.png'],
     1:['assets/images/img_9.png'],
  };
  Map<int,List<List<String>>>tabDetailsIcon={
    0:[['assets/icons/img.png','37'.tr],['assets/icons/img_1.png','38'.tr],['assets/icons/img_2.png','39'.tr]],
    1:[['assets/icons/img_3.png','49'.tr],['assets/icons/img_4.png','50'.tr]]
  };
  Map<int,List<List<String>>>browseMoreIcons={
    0:[['assets/icons/img_5.png','41'.tr],['assets/icons/img_6.png','42'.tr],['assets/icons/img_7.png','43'.tr],['assets/icons/img_8.png','41'.tr]],
    1:[['assets/icons/img_9.png','51'.tr],['assets/icons/img_10.png','53'.tr],['assets/icons/img_11.png','52'.tr],['assets/icons/img_9.png','51'.tr]]
  };
  Map<int,List<String>>tabBarTitle={
    0:['35'.tr,'36'.tr],
    1:['47'.tr,'48'.tr],
    2:['Zoning For Activities','Maximize your limites space by designating specific spaces '],
  };
  List<String>btnNav=['home','search','profile'];
  int _btnNavIndex=0;
  double sliderValue=0;
  int tabBarIndex=0;
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor:white,
      bottomNavigationBar:Container(
        width: width*0.8,
        decoration: BoxDecoration(
          color:tabColors[tabBarIndex][0],
          borderRadius:BorderRadius.all(Radius.circular(18)),
        ),
        child: SalomonBottomBar(
            currentIndex: _btnNavIndex,
            backgroundColor: Colors.transparent,
            onTap: (index){
              setState(() {
                _btnNavIndex=index;
                 Get.toNamed(btnNav[_btnNavIndex],arguments:{
                   'colors': [tabColors[tabBarIndex][0],tabColors[tabBarIndex][1],tabColors[tabBarIndex][2],
                     tabColors[tabBarIndex][3],tabColors[tabBarIndex][4]],
                   'images':  tabImages[tabBarIndex]![0],
                   'index':_btnNavIndex,
                 } );
              });
            },
            items: [
             SalomonBottomBarItem(icon: Icon(Icons.home_max), title: Text('44'.tr,style: TextStyle(
               fontFamily: 'Figtree',
               fontSize: height*0.02,
             ),),
               selectedColor: white,
               unselectedColor: white,
             ),
              SalomonBottomBarItem(icon: Icon(Icons.search), title: Text('45'.tr,style: TextStyle(
                fontSize: height*0.02,
                fontFamily: 'Figtree',
              )),
                selectedColor: white,
                unselectedColor: white,
              ),
              SalomonBottomBarItem(icon: Icon(Icons.person), title: Text('46'.tr,style: TextStyle(
                fontSize: height*0.02,
                fontFamily: 'Figtree',
              )),
                selectedColor: white,
                unselectedColor: white,
              ),
             ]),
      ) ,
      body: SingleChildScrollView(
        physics:const BouncingScrollPhysics(),
        child: Container(
          width: width,
          color:   tabColors[tabBarIndex][0],
          child: Column(
            children: [
              CommonFunctions.blankSpace(height: height * 0.02),
              Padding(
                padding: EdgeInsets.symmetric(
                    vertical: height * 0.02,horizontal: width*0.03),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Spacer(),
                  Container(
                    width: width * 0.6,
                    height: 42,
                    child: Opacity(
                      opacity: 0.5,
                      child: TextField(
                        keyboardType: TextInputType.text,
                        textAlign: TextAlign.start,
                        decoration: InputDecoration(
                            contentPadding: EdgeInsets.all(10),
                            fillColor: white,
                            hintText: '29'.tr,
                            hintStyle: TextStyle(
                              color: Color(0xff0d1c4f),
                            ),
                            filled: true,
                            suffixIcon: Icon(
                              Icons.search,
                              color: Color(0xff0d1c4f),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            )),
                      ),
                    ),
                  ),
                 const Spacer(),
                  InkWell(
                    onTap: (){
                      Get.toNamed('profile',arguments:{
                        'colors': [tabColors[tabBarIndex][0],tabColors[tabBarIndex][1],tabColors[tabBarIndex][2],
                          tabColors[tabBarIndex][3],tabColors[tabBarIndex][4]],
                        'images':  tabImages[tabBarIndex]![0],
                        'index':_btnNavIndex,
                      } );
                    },
                    child: Image.asset(
                      profileImages[tabBarIndex],
                      width: width*0.12,
                      height: height*0.1,
                    ),
                  ),
                ]),
              ),
              CommonFunctions.blankSpace(height: height*0.03),
               TabBar(
                   controller: _tabController,
                   tabs: [
                     Center(child: Text('30'.tr,style: TextStyle(
                       fontFamily: 'Rowdies'
                     ),),),
                     Center(child: Text('31'.tr,style: TextStyle(fontFamily: 'Rowdies'),),),
                     Center(child: Text('32'.tr,style: TextStyle(fontFamily: 'Rowdies'),),)
              ],
               physics:const BouncingScrollPhysics(),
                indicatorColor: tabColors[tabBarIndex][1],
                 unselectedLabelColor:tabColors[tabBarIndex][2] ,
                 labelColor: Colors.white,
                 dividerColor: Colors.transparent,
                 onTap: (index){
                 tabBarIndex=index;
                 setState(() {});
                 },
                 labelStyle: TextStyle(fontSize:12, ),
                 unselectedLabelStyle: TextStyle(fontSize: 8,),
               ),
              CustomContainer(tabBarIndex: tabBarIndex,tabColors: tabColors,tabImages: tabImages,
                tabIcons: tabDetailsIcon,browseIcons: browseMoreIcons, tabBarWidgetsTitle:tabBarTitle,),
            ],
          ),
        ),
      ),
    );
  }
}
