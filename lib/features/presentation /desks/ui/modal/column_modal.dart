import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/core/theme/button_size.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/extra_small_round_icon_button.dart';
import 'package:todo_list/core/ui/buttons/primary_button.dart';
import 'package:todo_list/core/ui/inputs/input_without_label.dart';
import 'package:todo_list/core/utils/responsive.dart';

class ColumnModal extends StatefulWidget {
  final String title;
  final String hintText;
  final String buttonText;
  final VoidCallback onPressed;
  final TextEditingController controller;

  const ColumnModal({
    super.key,
    required this.title,
    required this.hintText,
    required this.buttonText,
    required this.onPressed,
    required this.controller,
  });

  @override
  State<ColumnModal> createState() => _ColumnModalState();
}


class _ColumnModalState extends State<ColumnModal> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.gray100,
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28.r)),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(24.w),
        child: Form(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: AppTextStyles.title2.copyWith(
                        color: AppColors.gray800,
                      ),
                    ),
                  ),
                  ExtraSmallRoundIconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    iconPath: 'assets/icons/Close.svg',
                  ),
                ],
              ),
              SizedBox(height: 28.h),
              InputWithoutLabel(
                hintText: widget.hintText,
                isDisabled: false,
                controller: widget.controller,
              ),
              SizedBox(height: 28.h),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: widget.controller,
                builder: (context, value, child) {
                  return SizedBox(
                    width: double.infinity,
                    child: PrimaryButton(
                      onPressed: () {
                        widget.onPressed();
                      },
                      label: widget.buttonText,
                      size: ButtonSize.medium,
                      isDisabled: value.text.isEmpty,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}