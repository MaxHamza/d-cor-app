import 'package:flutter/material.dart';
class SignInUpClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height * 0.05);
    path.quadraticBezierTo(size.width * 0.1, size.height * 0.05, size.width * 0.25, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width, size.height*0.83);
    path.quadraticBezierTo(
      size.width*0.85, size.height*0.85,
      size.width *0.97, size.height,
    );
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}