import 'package:flutter/material.dart';
import 'package:todo_list/core/ui/delete_swipe_button/delete_swipe_button.dart';

class SwipeToDelete extends StatefulWidget {
  final Widget child;
  final VoidCallback? onDelete;

  const SwipeToDelete({
    super.key,
    required this.child,
    this.onDelete,
  });

  @override
  State<SwipeToDelete> createState() => _SwipeToDeleteState();
}

class _SwipeToDeleteState extends State<SwipeToDelete>
    with SingleTickerProviderStateMixin {
  double _dragOffset = 0;
  final double _maxDragOffset = -80.0;

  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _animation = _animationController.drive(Tween<double>(begin: 0, end: 0));
    _animationController.addListener(() {
      setState(() {
        _dragOffset = _animation.value;
      });
    });
  }

  void _runAnimation(double targetOffset, {VoidCallback? onComplete}) {
    _animation = _animationController.drive(
      Tween<double>(begin: _dragOffset, end: targetOffset),
    );
    _animationController.reset();
    if (onComplete != null) {
      _animationController.addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          onComplete();
        }
      });
    }
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final deleteThreshold = -screenWidth * 0.6;

    return Stack(
      children: [
        DeleteSwipeButton(onTap: widget.onDelete),
        GestureDetector(
          onHorizontalDragUpdate: (details) {
            setState(() {
              _dragOffset += details.delta.dx;
              if (_dragOffset > 0) _dragOffset = 0;
            });
          },
          onHorizontalDragEnd: (details) {
            if (_dragOffset < deleteThreshold) {
              _runAnimation(-screenWidth, onComplete: () {
                widget.onDelete?.call();
              });
            } else if (_dragOffset < _maxDragOffset / 2) {
              _runAnimation(_maxDragOffset);
            } else {
              _runAnimation(0);
            }
          },
          child: Transform.translate(
            offset: Offset(_dragOffset, 0),
            child: widget.child,
          ),
        ),
      ],
    );
  }
}
