import 'package:flutter/material.dart';

class CustomMenuItem extends StatelessWidget {
  const CustomMenuItem({Key? key, required this.title, required this.color}) : super(key: key);
 final String title;
 final Color color;
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return InkWell(
      child: Row(
        children: [
          Text(title,style: TextStyle(
            color:color,
            fontSize: width*0.035,
          ),),
         const Spacer(),
          Icon( Icons.navigate_next_outlined,color:color,
            size: height*0.04,
          ),
        ],
      ),
    );
  }
}
