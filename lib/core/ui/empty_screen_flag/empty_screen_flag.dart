import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';

class EmptyScreenFlag extends StatelessWidget {
  final String label;
  final double? distance;

  const EmptyScreenFlag({super.key, required this.label, this.distance = 22});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset('assets/icons/sketch.svg'),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: AppTextStyles.headline3.copyWith(color: AppColors.gray800),
            ),
          ),
          SizedBox(height: distance),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 98),
              child: Transform.rotate(
                angle: math.pi / 18,
                child: SvgPicture.asset('assets/icons/Arrow.svg'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
