import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:todo_list/core/theme/app_colors.dart';

class DeleteSwipeButton extends StatelessWidget {
  final VoidCallback? onTap;

  const DeleteSwipeButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 16),
          decoration: BoxDecoration(
            color: AppColors.error,
            borderRadius: BorderRadius.circular(24),
          ),
          child: SvgPicture.asset(
            'assets/icons/Trash.svg',
            width: 20,
            height: 20,
            colorFilter: ColorFilter.mode(AppColors.gray100, BlendMode.srcIn),
          ),
        ),
      ),
    );
  }
}
