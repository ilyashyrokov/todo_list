import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class RotatingLoader extends StatefulWidget {
  final double size;
  final String assetPath;

  const RotatingLoader({
    Key? key,
    this.size = 22.0,
    required this.assetPath,
  }) : super(key: key);

  @override
  _RotatingLoaderState createState() => _RotatingLoaderState();
}

class _RotatingLoaderState extends State<RotatingLoader> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
    _rotationAnimation = Tween(begin: 0.0, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _rotationAnimation,
        builder: (context, child) {
          return Transform.rotate(
            angle: _rotationAnimation.value * 2 * 3.14159,
            child: child,
          );
        },
        child: SvgPicture.asset(
          widget.assetPath,
        ),
      ),
    );
  }
}