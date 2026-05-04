import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_effects.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/core/utils/swipe_to_delete.dart';

class DeskCard extends StatefulWidget {
  final String text;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final TextEditingController? controller;
  final bool isDisabled;
  final bool isAutofocused;
  final Key cardKey;
  final VoidCallback? onDelete;
  final ValueChanged<String>? onSubmitted;

  const DeskCard({
    super.key,
    required this.text,
    this.onTap,
    this.onLongPress,
    this.controller,
    required this.isDisabled,
    required this.cardKey,
    this.onDelete,
    required this.isAutofocused,
    this.onSubmitted,
  });

  @override
  State<DeskCard> createState() => _DeskCardState();
}

class _DeskCardState extends State<DeskCard> {
  late TextEditingController _controller;

  @override
  void didUpdateWidget(covariant DeskCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.text != oldWidget.text) {
      _controller.text = widget.text;
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.controller != null) {
      _controller = widget.controller!;
      if (_controller.text.isEmpty && widget.text.isNotEmpty) {
        _controller.text = widget.text;
      }
    } else {
      _controller = TextEditingController(text: widget.text);
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SwipeToDelete(
      onDelete: widget.onDelete,
      child: GestureDetector(
        onTap: widget.onTap,
        onLongPress: widget.onLongPress,
        child: Container(
          width: double.infinity,
          height: 76,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.gray100,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [AppEffects.shadow1],
          ),
          alignment: Alignment.centerLeft,
          child: TextField(
            controller: _controller,
            autofocus: widget.isAutofocused,
            textInputAction: TextInputAction.done,
            onSubmitted: widget.onSubmitted,
            decoration: const InputDecoration(border: InputBorder.none),
            cursorColor: AppColors.error,
            enabled: !widget.isDisabled,
            style: AppTextStyles.headline1.copyWith(
              color: AppColors.gray800,
            ),
          ),
        ),
      ),
    );
  }
}
