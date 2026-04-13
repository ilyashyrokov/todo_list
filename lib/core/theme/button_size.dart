import 'package:todo_list/core/utils/responsive.dart';

enum ButtonSize {
  large(width: 327.0, height: 54.0),
  medium(width: 295.0, height: 54.0),
  small(width: 147.0, height: 46.0);

  const ButtonSize({required this.width, required this.height});

  final double width;
  final double height;

  double get responsiveWidth => width.w;
  double get responsiveHeight => height.h;
}