import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';

class EmptyScreenFlag extends StatelessWidget {
  final String label;

  const EmptyScreenFlag({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 143),
          SvgPicture.asset('assets/icons/sketch.svg'),
          const SizedBox(height: 20),
          Text(
            label,
            style: AppTextStyles.headline3.copyWith(color: AppColors.gray800),
          ),
          const SizedBox(height: 22),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 106),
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
