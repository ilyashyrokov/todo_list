enum ButtonSizes {
  small(width: 327.0, height: 54.0),
  medium(width: 295.0, height: 54.0),
  large(width: 147.0, height: 46.0);

  const ButtonSizes({required this.width, required this.height});

  final double width;
  final double height;
}
