import 'package:flutter/material.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/big_round_icon_button.dart';

class AddIconButton extends StatefulWidget {

  final VoidCallback onPressed;

  const AddIconButton({super.key, required this.onPressed});

  @override
  State<AddIconButton> createState() => _AddIconButtonState();
}

class _AddIconButtonState extends State<AddIconButton> {
  @override
  Widget build(BuildContext context) {
    return BigRoundIconButton(
    onPressed: widget.onPressed,
      iconPath: 'assets/icons/Plus.svg',
    );
  }
}
