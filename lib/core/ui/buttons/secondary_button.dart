import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/core/theme/button_size.dart';
import 'package:todo_list/core/ui/loaders/rotating_loader.dart';

class SecondaryButton extends StatefulWidget {
  final VoidCallback onPressed;
  final String label;
  final ButtonSize size;
  final bool isDisabled;
  final bool isLoading;
  final Color? textColor;
  final Color? disabledTextColor;

  const SecondaryButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.size = ButtonSize.small,
    this.isDisabled = false,
    this.isLoading = false,
    this.textColor = AppColors.gray800,
    this.disabledTextColor = AppColors.gray600,
  });

  @override
  _SecondaryButtonState createState() => _SecondaryButtonState();
}

class _SecondaryButtonState extends State<SecondaryButton>
    with SingleTickerProviderStateMixin {

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.isDisabled ? null : widget.onPressed,
      style: ButtonStyle(
        elevation: MaterialStateProperty.all(0),
        fixedSize: MaterialStateProperty.all(
          Size(widget.size.responsiveWidth, widget.size.responsiveHeight),
        ),
        backgroundColor: MaterialStateProperty.resolveWith<Color?>((states) {
          if (states.contains(MaterialState.pressed)) {
            return AppColors.gray600;
          } else {
            return AppColors.gray300;
          }
        }),
        shape: MaterialStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),
      child: widget.isLoading
          ? RotatingLoader(assetPath: 'assets/icons/Loading large dark.svg')
          : Text(
              widget.label,
              style: AppTextStyles.body1.copyWith(
                color: widget.isDisabled ? widget.disabledTextColor : widget.textColor,
              ),
            ),
    );
  }

}
