import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_effects.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/features/presentation%20/desks/ui/delete_swipe_button/delete_swipe_button.dart';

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
    required this.controller,
    required this.isDisabled,
    required this.cardKey,
    this.onDelete,
    required this.isAutofocused,
    this.onSubmitted,
  });

  @override
  State<DeskCard> createState() => _DeskCardState();
}

class _DeskCardState extends State<DeskCard>
    with SingleTickerProviderStateMixin {
  late TextEditingController _controller;
  double _dragOffset = 0;
  final double _maxDragOffset = -80.0;

  late AnimationController _animationController;
  late Animation<double> _animation;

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
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _animation = _animationController.drive(Tween<double>(begin: 0, end: 0));

    if (widget.controller != null) {
      _controller = widget.controller!;
      if (_controller.text.isEmpty && widget.text.isNotEmpty) {
        _controller.text = widget.text;
      }
    } else {
      _controller = TextEditingController(text: widget.text);
    }
  }

  void _runAnimation(double targetOffset) {
    _animation = _animationController.drive(
      Tween<double>(begin: _dragOffset, end: targetOffset),
    );
    _animationController.reset();
    _animationController.forward();
    _animationController.addListener(() {
      setState(() {
        _dragOffset = _animation.value;
      });
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        DeleteSwipeButton(onTap: widget.onDelete),
        GestureDetector(
          onHorizontalDragUpdate: (details) {
            setState(() {
              _dragOffset += details.delta.dx;
              if (_dragOffset > 0) _dragOffset = 0;
              if (_dragOffset < _maxDragOffset - 20) {
                _dragOffset = _maxDragOffset - 20;
              }
            });
          },
          onHorizontalDragEnd: (details) {
            if (_dragOffset < _maxDragOffset / 2) {
              _runAnimation(_maxDragOffset);
            } else {
              _runAnimation(0);
            }
          },
          child: Transform.translate(
            offset: Offset(_dragOffset, 0),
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
          ),
        ),
      ],
    );
  }
}
