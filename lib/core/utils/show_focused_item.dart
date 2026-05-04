import 'package:flutter/material.dart';

void showFocusedItem(
  BuildContext context,
  BuildContext itemContext,
  Widget itemWidget, {
  VoidCallback? onTapOutside,
}) {
  final renderBox = itemContext.findRenderObject() as RenderBox;

  final position = renderBox.localToGlobal(Offset.zero);
  final size = renderBox.size;

  Navigator.of(context).push(
    PageRouteBuilder(
      opaque: false,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      pageBuilder: (context, animation, secondaryAnimation) {
        return FadeTransition(
          opacity: animation,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: Stack(
              children: [
                GestureDetector(
                  onTap: onTapOutside ?? () => Navigator.pop(context),
                  child: Container(color: Colors.transparent),
                ),
                Positioned(
                  left: position.dx,
                  top: position.dy,
                  width: size.width,
                  height: size.height,
                  child: Material(color: Colors.transparent, child: itemWidget),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
