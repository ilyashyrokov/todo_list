import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';

class InputWithoutLabel extends StatefulWidget {
  final String hintText;
  final bool isDisabled;
  final TextEditingController? controller; // Параметр для передачи контроллера извне

  const InputWithoutLabel({
    super.key,
    required this.hintText,
    required this.isDisabled,
    this.controller, // Теперь контроллер можно передавать извне
  });

  @override
  State<InputWithoutLabel> createState() => _InputWithoutLabelState();
}

class _InputWithoutLabelState extends State<InputWithoutLabel> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    // Используем переданный контроллер, если он есть, или создаем новый
    _controller = widget.controller ?? TextEditingController();
  }

  @override
  void dispose() {
    // Не нужно освобождать контроллер, если он был передан извне
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: TextField(
        controller: _controller,
        cursorColor: AppColors.error,
        autofocus: true,
        decoration: InputDecoration(
          disabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.gray500)),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.gray600),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.gray800),
          ),
          hintText: widget.hintText,
          hintStyle: AppTextStyles.body2.copyWith(color: widget.isDisabled ? AppColors.gray600 : AppColors.gray600),
        ),
      ),
    );
  }
}