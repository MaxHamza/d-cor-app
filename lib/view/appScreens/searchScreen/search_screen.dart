import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mad_apps/constant/common_functions.dart';
import 'package:mad_apps/controllers/filter_controller.dart';
import 'package:mad_apps/widgets/custom_text_form_field.dart';
import '../../../utils/color.dart';


class SearchScreen extends StatelessWidget {
  SearchScreen({Key? key}) : super(key: key);

  Map<String, dynamic> data = Get.arguments;

  TextEditingController controller = TextEditingController();

  Map<String,dynamic>filters={
    '86'.tr:true,
    '87'.tr:false,
    '88'.tr:false,
    '89'.tr:false,
    '90'.tr:false,
    '91'.tr:false,
    '92'.tr:false,
    '93'.tr:false,
  };

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: const Color(0xfff1f4ff),
      body: SingleChildScrollView(
        physics:const NeverScrollableScrollPhysics(),
        child: Container(
          height: height,
          width: width,
          padding: EdgeInsets.symmetric(horizontal: width * 0.02).copyWith(top: height * 0.1),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    height: height*0.05,
                    width: 36,
                    decoration: BoxDecoration(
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
                  CommonFunctions.blankSpace(width: width * 0.02),
                  Text(
                    '45'.tr,
                    style: TextStyle(
                      color: data['colors'][0],
                      fontWeight: FontWeight.bold,
                      fontSize: height * 0.04,
                    ),
                  ),
                ],
              ),
              CommonFunctions.blankSpace(height: height * 0.02),
              InkWell(
                onTap: (){},
                child: Container(
                    width: width * 0.8,
                    height: height*0.08,
                    child: TextField(
                      decoration: InputDecoration(
                        suffixIcon:Container(
                          height: 12,
                          width: 18,
                          alignment: Alignment.center,
                          child: InkWell(
                            onTap: (){
                              showModalBottomSheet(context: context, builder: (context){
                                return Container(
                                  padding: EdgeInsets.symmetric(horizontal: width*0.02,vertical: height*0.04),
                                  width: width,
                                  decoration: BoxDecoration(
                                    color: white,
                                    borderRadius: BorderRadius.only(topRight:Radius.circular(50) ,
                                        topLeft: Radius.circular(50),),
                                  ),
                                  child: SingleChildScrollView(
                                    physics:const BouncingScrollPhysics(),
                                    child: Column(
                                      children: [
                                     Text('85'.tr,
                                     style: TextStyle(
                                       color: Colors.black,
                                       fontWeight: FontWeight.w500,
                                       fontSize: 32
                                     ),
                                     ),
                                        CommonFunctions.blankSpace(height: height*0.02),
                                      GetBuilder<FilterController>(builder:(value){
                                        return    Column(children:  filters.entries.map((entry) {
                                          return CheckboxListTile(
                                            title: Text(entry.key),
                                            controlAffinity: ListTileControlAffinity.leading,
                                            activeColor: Colors.purple,
                                            checkColor: white,
                                            //     shape: CircleBorder(), // لجعل خلفية التحديد دائرية
                                            selectedTileColor: Colors.grey.shade200,
                                            value: entry.value,
                                            onChanged: (newValue) {
                                              value.changeMark(newValue!);
                                                filters[entry.key] = value.checked.value;

                                            },
                                          );
                                        }).toList());
                                      })
                                  ])
                                  ),
                                );
                              });
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CommonFunctions.blankSpace(height: height*0.015),
                                Container(
                                  height: 2,
                                  width: 25,
                                  color: Colors.black,
                                ),
                                CommonFunctions.blankSpace(height: height*0.008),
                                Container(
                                  height: 2,
                                  width: 15,
                                  color: Colors.black,
                                ),
                                CommonFunctions.blankSpace(height: height*0.008),
                                Container(
                                  height: 2,
                                  width: 8,
                                  color: Colors.black,
                                ),
                              ],
                            ),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(5)),
                          borderSide: BorderSide(
                            color: data['colors'][0],
                            width: 2,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(5)),
                          borderSide: BorderSide(
                            color: data['colors'][0],
                            width: 2,
                          ),
                        ),
                        hintText: '29'.tr,
                        contentPadding: EdgeInsets.all(10),
                        hintStyle: TextStyle(
                          color: data['colors'][0],
                        ),
                        fillColor: white,
                        filled: true,
                      ),
                    )),
              ),
              Container(
                width: width,
                height: height*0.7,
                child: GridView.builder(
                  physics: BouncingScrollPhysics(),
                  itemCount: 30,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3, crossAxisSpacing: width * 0.02,mainAxisSpacing: height*0.02),
                    itemBuilder: (context, index) {
                     return Container(
                       width: width*0.07,
                       height: 106,
                       decoration:  BoxDecoration(
                         image: DecorationImage(image: AssetImage('assets/images/img_15.png',))
                       ),
                     );
                    }),
              )
            ],
          ),
        ),
      ),
    );
  }
}
