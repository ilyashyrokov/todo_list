import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';

class ColumnStatistics extends StatelessWidget {
  final String label;
  final String count;

  const ColumnStatistics({super.key, required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$label ',
            style: AppTextStyles.body4.copyWith(color: AppColors.gray700),
          ),
          TextSpan(
            text: '$count ',
            style: AppTextStyles.body3.copyWith(color: AppColors.gray800),
          ),
        ],
      ),
    );
  }
}
