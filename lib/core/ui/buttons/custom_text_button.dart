import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';

class CustomTextButton extends StatefulWidget {
  final VoidCallback onPressed;
  final String label;
  final bool isDisabled;
  final Color? textColor;
  final Color? pressedColor;
  final Color? disabledColor;

  const CustomTextButton({
    super.key,
    required this.onPressed,
    required this.label,
    required this.isDisabled,
    this.textColor = AppColors.orangeIndicator,
    this.pressedColor = AppColors.error,
    this.disabledColor = AppColors.gray600,
  });

  @override
  State<CustomTextButton> createState() => _CustomTextButtonState();
}

class _CustomTextButtonState extends State<CustomTextButton> {
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: widget.isDisabled ? null : widget.onPressed,
      style: ButtonStyle(
        splashFactory: NoSplash.splashFactory,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        padding: WidgetStateProperty.all(EdgeInsets.zero),
        minimumSize: WidgetStateProperty.all(Size.zero),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        foregroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.disabled)) {
            return widget.disabledColor;
          }
          if (states.contains(WidgetState.pressed)) {
            return widget.pressedColor;
          }
          return widget.textColor;
        }),
      ),
      child: Text(
        widget.label,
        style: AppTextStyles
            .body1,
      ),
    );
  }
}