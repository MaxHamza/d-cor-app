import 'package:flutter/material.dart';
class CommonFunctions {
  static blankSpace({
    double? height,
    double? width,
  }) {
    return SizedBox(
      height: height ?? 0,
      width: width ?? 0,
    );
  }

  static customElevatedBtn(
      {required BuildContext context,
        required double elvBtnWidth,
        required void Function()? onPressed,
      required Color color,
        required String name,
      })  {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final textTheme = Theme.of(context).textTheme;
    return ElevatedButton(
      onPressed:  onPressed,
      style: ElevatedButton.styleFrom(
        fixedSize: Size(width * elvBtnWidth, 60),
        backgroundColor: color,
          shape:RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10))
          ) 
      ),
      child: Text(name,
        style: textTheme.titleLarge!.copyWith(
          color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w500,
          fontFamily: 'Urbane'
        ),
      ),
    );
  }
  static divider(){
    return  Divider(
      color: Colors.black,
      height: 0,
      thickness: 1,
    );
  }
}
