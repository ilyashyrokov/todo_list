import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/ui/loaders/rotating_loader.dart';
import 'package:todo_list/core/utils/responsive.dart';

class SquaredButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String iconPath;
  final bool isLoading;
  final bool isDisabled;

  const SquaredButton({
    super.key,
    required this.onPressed,
    required this.iconPath,
    this.isLoading = false,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      height: 48,
      child: ElevatedButton(
        onPressed: (isDisabled || isLoading) ? null : onPressed,
        style: ButtonStyle(
          elevation: MaterialStateProperty.all(0),
          padding: MaterialStateProperty.all(EdgeInsets.zero),
          backgroundColor: MaterialStateProperty.resolveWith<Color?>(
                (states) {
              if (isDisabled) {
                return AppColors.gray500;
              }
              if (states.contains(MaterialState.pressed)) {
                return AppColors.gray700;
              }
              return AppColors.gray800;
            },
          ),
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
          ),
        ),
        child: isLoading
            ? const RotatingLoader(
          assetPath: 'assets/icons/Loading large white.svg',
          size: 24,
        )
            : SvgPicture.asset(
          iconPath,
          width: 24.w,
          height: 24.h,
        ),
      ),
    );
  }
}
