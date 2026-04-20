import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/core/theme/button_size.dart';
import 'package:todo_list/core/ui/loaders/rotating_loader.dart';

class PrimaryButton extends StatefulWidget {
  final VoidCallback onPressed;
  final String label;
  final ButtonSize size;
  final bool isDisabled;
  final bool isExit;
  final bool isLoading;
  final Color? textColor;
  final Color? exitTextColor;

  const PrimaryButton({
    super.key,
    required this.onPressed,
    required this.label,
    required this.size,
    this.isDisabled = false,
    this.isExit = false,
    this.isLoading = false,
    this.textColor = AppColors.gray100,
    this.exitTextColor = AppColors.error,
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.isDisabled ? null : widget.onPressed,
      style: ButtonStyle(
        elevation: WidgetStateProperty.all(0),
        fixedSize: WidgetStateProperty.all(Size(
          widget.size.responsiveWidth,
          widget.size.responsiveHeight,
        )),
        backgroundColor: WidgetStateProperty.resolveWith<Color?>(
              (states) {
            if (states.contains(WidgetState.pressed)) {
              return AppColors.gray700;
            } else if (states.contains(WidgetState.disabled)) {
              return AppColors.gray500;
            }
            return AppColors.gray800;
          },
        ),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),
      child: widget.isLoading
          ? RotatingLoader(assetPath: 'assets/icons/Loading medium white.svg')
          : Text(
        widget.label,
        style: AppTextStyles.body1.copyWith(
          color: widget.isExit ? widget.exitTextColor : widget.textColor,
        ),
      ),
    );
  }
}