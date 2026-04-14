import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_colors.dart';

class TextButton extends StatefulWidget {
  final VoidCallback onPressed;
  final String label;
  final bool isDisabled;
  final Color? textColor;
  final Color? pressedColor;

  const TextButton({
    super.key,
    required this.onPressed,
    required this.label,
    required this.isDisabled,
    this.textColor = AppColors.orangeIndicator,
    this.pressedColor = AppColors.error,
  });

  @override
  State<TextButton> createState() => _TextButtonState();
}

class _TextButtonState extends State<TextButton> {
  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: widget.isDisabled ? null : widget.onPressed, , label: '',
        isDisabled: null);
  }
}
