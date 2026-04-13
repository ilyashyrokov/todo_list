import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_gradients.dart';

class AppColors {
  const AppColors._();

  //Grayscale
  static const Color gray800 = Color(0xFF2A2A2A);
  static const Color gray700 = Color(0xFF696969);
  static const Color gray600 = Color(0xFFCFCFCF);
  static const Color gray500 = Color(0xFFEBEBEB);
  static const Color gray400 = Color(0xFFF2F2F2);
  static const Color gray300 = Color(0xFFF5F5F5);
  static const Color gray200 = Color(0xFFFBFBFB);
  static const Color gray100 = Color(0xFFFFFFFF);

  //Additional
  static const Color error = Color(0xFFC2534C);
  static const Color success = Color(0xFF39C622);

  //Card indicators
  static const Color orangeIndicator = Color(0xFFDE6352);
  static const Color blueIndicator = Color(0xFF4757B0);
  static const Color yellowIndicator = Color(0x08FFF500);
}

//Gradient
//Orange Gradient
final orangeGradient = AppLinearGradient(
  startColor: Color(0xFFFE650F),
  endColor: Color(0xFFF5F500),
  // Color(0x08FFF500)
);