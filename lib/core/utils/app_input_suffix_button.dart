import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:todo_list/core/theme/app_colors.dart';

class AppInputSuffixIcon extends StatelessWidget {
  final bool disabled;
  final bool isPassword;
  final bool isObscured;
  final bool showSuccess;
  final Color color;
  final VoidCallback onToggleVisibility;

  const AppInputSuffixIcon({
    super.key,
    required this.disabled,
    required this.isPassword,
    required this.isObscured,
    required this.showSuccess,
    required this.color,
    required this.onToggleVisibility,
  });

  @override
  Widget build(BuildContext context) {
    if (disabled) return const SizedBox.shrink();

    final List<Widget> icons = [];

    if (isPassword) {
      icons.add(
        GestureDetector(
          onTap: onToggleVisibility,
          child: SvgPicture.asset(
            isObscured
                ? 'assets/icons/eye open.svg'
                : 'assets/icons/eye closed.svg',
            width: 20,
            height: 20,
            colorFilter: ColorFilter.mode(AppColors.gray600, BlendMode.srcIn),
          ),
        ),
      );
    }

    if (showSuccess) {
      if (icons.isNotEmpty) {
        icons.add(const SizedBox(width: 8));
      }

      icons.add(
        SvgPicture.asset(
          'assets/icons/Check.svg',
          width: 20,
          height: 20,
        ),
      );
    }

    if (icons.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: icons,
      ),
    );
  }
}