import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_effects.dart';
import 'package:todo_list/core/ui/loaders/rotating_loader.dart';
import 'package:todo_list/core/utils/responsive.dart';

class ExtraSmallRoundIconButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String iconPath;
  final bool isLoading;
  final bool isDisabled;

  const ExtraSmallRoundIconButton({
    super.key,
    required this.onPressed,
    required this.iconPath,
    this.isLoading = false,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [AppEffects.shadow1],
      ),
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
            return AppColors.gray400 ;
          }),
          shape: MaterialStateProperty.all(const CircleBorder()),
          splashFactory: NoSplash.splashFactory,
          overlayColor: MaterialStateProperty.all(Colors.transparent),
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
