import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_effects.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/core/utils/responsive.dart';

class DeskCard extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const DeskCard({
    super.key,
    required this.text,
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        width: 311.w,
        height: 76.h,
        padding: EdgeInsets.all(24.r),
        decoration: BoxDecoration(
          color: AppColors.gray100,
          borderRadius: BorderRadius.circular(24.r),
          boxShadow: [ AppEffects.shadow1
          ],
        ),
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: AppTextStyles.headline1.copyWith(
            color: AppColors.gray800,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
