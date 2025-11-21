import 'package:flutter/material.dart';

class CustomDetailsContainer extends StatelessWidget {
  const CustomDetailsContainer({Key? key, required this.color, required this.title}) : super(key: key);
  final Color color;
  final  String title;
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return  Container(
      height: height*0.05,
      width: width*0.25,
      child: Text(
        textAlign: TextAlign.center,
        title,style: TextStyle(
          fontFamily: 'articulat-cf',
        fontSize: height*0.0117
      ),),
      padding: EdgeInsets.all(height*0.0125),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(6.87)),
        color: color,
      ),
    );
  }
}
