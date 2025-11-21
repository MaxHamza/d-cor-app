import 'package:flutter/material.dart';
import 'package:mad_apps/constant/common_functions.dart';
import 'package:mad_apps/utils/color.dart';

class CustomTextFormField extends StatelessWidget {
   CustomTextFormField({Key? key,required this.controller,required this.onChanged,this.keyboardType,required this.space,this.validator,this.hintText,required this.color,this.enBorder}) : super(key: key);
  final TextEditingController controller;
 final void Function(String)? onChanged;
 double space;
 String?hintText;
 Color color;
 bool ?enBorder=false;
 TextInputType? keyboardType;
   String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    double height=MediaQuery.of(context).size.height;
    double width=MediaQuery.of(context).size.width;
    return Column(
      children: [
        Container(
          width: space,
          height: 64,
          child: TextFormField(
            validator: validator,
            onChanged: onChanged,
            controller:controller,
            onTap: (){},
            keyboardType:keyboardType ,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w500
              ),
              filled: true,
              fillColor: Color(0xfff1f4ff),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                borderSide: BorderSide(
                  color: color,
                ),
              ),
              disabledBorder:  OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                borderSide:enBorder==true?BorderSide(color: color,width: 2):BorderSide.none,
              ),
              enabledBorder:  OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                borderSide: enBorder==true?BorderSide(color: color,width: 2):BorderSide.none
              ),
            ),
          ),
        ),

      ],
    );
  }
}
