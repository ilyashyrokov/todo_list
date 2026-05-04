import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/core/theme/app_values.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/small_round_icon_button.dart';

class ExitAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback onPressed;

  const ExitAppBar({super.key, required this.title, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppValues.appBarPadding,
      child: AppBar(
        automaticallyImplyLeading: false, // Отключаем автоматическую стрелку назад
        title: Text(
          title,
          style: AppTextStyles.title2.copyWith(color: AppColors.gray800),
        ),
        centerTitle: false,
        actions: [
          SmallRoundIconButton(
            onPressed: onPressed,
            iconPath: 'assets/icons/Exit.svg',
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
