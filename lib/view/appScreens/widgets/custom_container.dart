import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mad_apps/constant/common_functions.dart';
import 'package:mad_apps/utils/color.dart';

class CustomContainer extends StatelessWidget {
   CustomContainer(
      {Key? key,
      required this.tabBarIndex,
      required this.tabColors,
      required this.tabImages,
      required this.tabIcons, required this.browseIcons,
        required this.tabBarWidgetsTitle})
      : super(key: key);
  final int tabBarIndex;
  final List<List<Color>> tabColors;
  final Map<int, List<String>> tabImages;
  final Map<int, List<List<String>>> tabIcons;
  final Map<int, List<List<String>>> browseIcons;
 final List<String>tabBarTitle=['30'.tr, '31'.tr, '32'.tr];
 final  Map<int,List<String>>tabBarWidgetsTitle;
  @override
  Widget build(BuildContext context) {
    Color color1 = tabColors[tabBarIndex][0];
    Color color2 = tabColors[tabBarIndex][1];
    Color color3 = tabColors[tabBarIndex][2];
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: width * 0.08, vertical: height * 0.03),
      width: width,
      color: white,
      child: Column(
        children: [
          Row(
            children: [
              Text(
                '33'.tr,
                style: TextStyle(
                  fontFamily: 'articulat-cf',
                  fontSize: width * 0.04,
                  color: color1,
                ),
              ),
              const Spacer(),
              InkWell(
                child: Row(
                  children: [
                    Text(
                      '34'.tr,
                      style: TextStyle(
                          fontFamily: 'articulat-cf',
                          color: color1, fontSize: width * 0.04),
                    ),
                    const Icon(Icons.navigate_next_outlined)
                  ],
                ),
              )
            ],
          ),
          CommonFunctions.blankSpace(height: height * 0.02),
          InkWell(
            onTap: (){
              Get.toNamed('detailsPage',arguments: {
                'colors': [color1,color2,color3,tabColors[tabBarIndex][3],tabColors[tabBarIndex][4]],
                'images':  tabImages[tabBarIndex]![0],
                'title': tabBarTitle[tabBarIndex],
                'widgetTitle':tabBarWidgetsTitle[tabBarIndex],
              });
            },
            child: SizedBox(
              height: height * 0.51,
              width: width * 0.9,
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Row(
                    children: [
                      Container(
                        width: width * 0.8,
                        decoration: BoxDecoration(
                            color: Color(0xfff1f4ff),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(20)),
                            border: Border(
                              left: BorderSide(
                                color: tabColors[tabBarIndex][0],
                                width: 3,
                              ),
                              bottom: BorderSide(
                                color: tabColors[tabBarIndex][0],
                                width: 3,
                              ),
                            )),
                        child: Column(
                          children: [
                            Image.asset(
                              tabImages[tabBarIndex]![0],
                              fit: BoxFit.fill,
                              height: height * 0.2,
                              width: width,
                            ),
                            CommonFunctions.blankSpace(height: height * 0.01),
                            Container(
                              padding:
                                  EdgeInsets.symmetric(horizontal: width * 0.04),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    tabBarWidgetsTitle[tabBarIndex]![0],
                                    style: TextStyle(
                                        color: tabColors[tabBarIndex][0],
                                        fontWeight: FontWeight.w600),
                                  ),
                                  CommonFunctions.blankSpace(
                                      height: height * 0.01),
                                  Text(
                                    tabBarWidgetsTitle[tabBarIndex]![1],
                                    style: TextStyle(
                                        color: tabColors[tabBarIndex][2]),
                                  ),
                                  Container(
                                    height: height*0.15,
                                  ),
                                  SizedBox(
                                    height: height*0.05,
                                    width: width,
                                    child: ListView.separated(
                                        scrollDirection: Axis.horizontal,
                                        itemBuilder: (context, index) {
                                          return Row(
                                            children: [
                                              Image.asset(
                                                tabIcons[tabBarIndex]![index][0],
                                                width: 18,
                                                height: 18,
                                              ),
                                              CommonFunctions.blankSpace(
                                                  width: width * 0.01),
                                              Text(tabIcons[tabBarIndex]![index][1],style: TextStyle(
                                                fontSize: height*0.015,
                                                color: tabColors[tabBarIndex][0],
                                              ),),
                                              CommonFunctions.blankSpace(
                                                  width: width * 0.01)
                                            ],
                                          );
                                        },
                                        separatorBuilder: (context, index) =>
                                            CommonFunctions.blankSpace(
                                                width: width * 0.01),
                                            itemCount: 2),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      CommonFunctions.blankSpace(width: width * 0.03)
                    ],
                  );
                },
                itemCount: 10,
              ),
            ),
          ),
          CommonFunctions.blankSpace(height: height*0.04),
          Row(
            children: [
              Text(
                '40'.tr,
                style: TextStyle(
                  fontFamily: 'articulat-cf',
                  fontSize: width * 0.04,
                  color: color1,
                ),
              ),
              const Spacer(),
              InkWell(
                child: Row(
                  children: [
                    Text(
                      '34'.tr,
                      style: TextStyle(
                          fontFamily: 'articulat-cf',
                          color: color1, fontSize: width * 0.04),
                    ),
                    const Icon(Icons.navigate_next_outlined)
                  ],
                ),
              )
            ],
          ),
          CommonFunctions.blankSpace(height: height*0.03),
          Container(
            height: height*0.15,
            child: ListView.builder(
              physics:const BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context,index)=> Row(
                children: [
                  Column(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children:[ Container(
                          width: width*0.2,
                          height: height*0.1,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color:const Color(0xfff1f4ff),
                          ),
                        ),
                      Image.asset(browseIcons[tabBarIndex]![index][0],width: 35.65,height: 35.65,),
                        ]
                      ),
                      CommonFunctions.blankSpace(height: height*0.01),
                      Text(browseIcons[tabBarIndex]![index][1],style:const TextStyle(fontSize: 10),)
                    ],
                  ),
                  CommonFunctions.blankSpace(width: width*0.02),
                ],

              ),
              itemCount: 4,
            ),
          ),
        ],
      ),
    );
  }
}
