import 'package:flutter/material.dart';

class Responsive {
  static late double _screenWidth;
  static late double _screenHeight;

  static const double _designHeight = 812.0;
  static const double _designWidth = 375.0;

  static void init(BuildContext context) {
    _screenWidth = MediaQuery.of(context).size.width;
    _screenHeight = MediaQuery.of(context).size.height;
  }


  static double h(double height) => height * (_screenHeight / _designHeight);
  static double w(double width) => width * (_screenWidth / _designWidth);
  static double sp(double fontSize) => fontSize * (_screenWidth / _designWidth);
  static double r(double radius) => radius * (_screenWidth / _designWidth);
}

extension ResponsiveExtension on num {
  double get h => Responsive.h(toDouble());
  double get w => Responsive.w(toDouble());
  double get sp => Responsive.sp(toDouble());
  double get r => Responsive.r(toDouble());
}