import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';

import '../../../../../core/utils/responsive.dart';

class ModalInput extends StatefulWidget {
  final String hintText;

  const ModalInput({super.key, required this.hintText});

  @override
  State<ModalInput> createState() => _ModalInputState();
}

class _ModalInputState extends State<ModalInput> {
  late TextEditingController _controller;
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 295.w,
      child: TextField(
        controller: _controller,
        autofocus: true,
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: AppTextStyles.body2,
        ),
      ),
    );
  }
}
