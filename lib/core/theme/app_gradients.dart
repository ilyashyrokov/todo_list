import 'package:flutter/material.dart';

class AppLinearGradient {
  final LinearGradient linearGradient;

  AppLinearGradient({
    required Color startColor,
    required Color endColor,
  }) : linearGradient = LinearGradient(
    begin: Alignment(0.0, -1.0),
    end: Alignment(0.0, 1.0),
    colors: [startColor, endColor],
    stops: [0.0, 1.0],
  );
}