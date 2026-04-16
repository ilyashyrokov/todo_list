import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/extra_small_round_icon_button.dart';
import 'package:todo_list/core/utils/responsive.dart';

class ColumnModal extends StatefulWidget {
  final String title;
  final String hintText;
  final String buttonText;
  final VoidCallback onPressed;

  const ColumnModal({
    super.key,
    required this.title,
    required this.hintText,
    required this.buttonText,
    required this.onPressed,
  });

  @override
  State<ColumnModal> createState() => _ColumnModalState();
}

class _ColumnModalState extends State<ColumnModal> {
  late TextEditingController _controller;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28.r)),
      child: Padding(
        padding: EdgeInsetsGeometry.fromLTRB(24.w, 32.h, 24.w, 40.h),
        child: Form(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  Text(
                    widget.title,
                    style: AppTextStyles.title2.copyWith(
                      color: AppColors.gray800,
                    ),
                  ),
                  ExtraSmallRoundIconButton(
                    onPressed: () {},
                    iconPath: 'assets/icons/Close.svg',
                  ),
                ],
              ),
              SizedBox(height: 28),
              SizedBox(width: double.infinity, child: TextField(
                controller: _controller,

              )),
            ],
          ),
        ),
      ),
    );
  }
}
