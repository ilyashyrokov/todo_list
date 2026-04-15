import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/ui/loaders/rotating_loader.dart';
import 'package:todo_list/core/utils/responsive.dart';

class MediumRoundIconButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String iconPath;
  final bool isLoading;
  final bool isDisabled;
  final bool isBackgroundGray;

  const MediumRoundIconButton({
    super.key,
    required this.onPressed,
    required this.iconPath,
    this.isLoading = false,
    this.isDisabled = false,
    required this.isBackgroundGray,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 46,
      height: 46,
      child: ElevatedButton(
        onPressed: (isDisabled || isLoading) ? null : onPressed,
        style: ButtonStyle(
          elevation: MaterialStateProperty.all(0),
          padding: MaterialStateProperty.all(EdgeInsets.zero),
          backgroundColor: MaterialStateProperty.resolveWith<Color?>((states) {
            if (isDisabled) {
              return AppColors.gray300;
            }
            if (states.contains(MaterialState.pressed)) {
              return AppColors.gray500;
            }
            return isBackgroundGray? AppColors.gray300 : AppColors.gray100 ;
          }),
          shape: MaterialStateProperty.all(const CircleBorder()),
        ),
        child: isLoading
            ? const RotatingLoader(
                assetPath: 'assets/icons/Loading medium dark.svg',
                size: 18,
              )
            : SvgPicture.asset(iconPath, width: 18.w, height: 18.h),
      ),
    );
  }
}
