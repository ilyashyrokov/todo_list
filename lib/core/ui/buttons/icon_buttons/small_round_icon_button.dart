import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_effects.dart';
import 'package:todo_list/core/ui/loaders/rotating_loader.dart';

class SmallRoundIconButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String iconPath;
  final bool isLoading;
  final bool isDisabled;

  const SmallRoundIconButton({
    super.key,
    required this.onPressed,
    required this.iconPath,
    this.isLoading = false,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 42,
        height: 42,
        child: Container(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [AppEffects.shadow1],
          ),
          child: ElevatedButton(
            onPressed: (isDisabled || isLoading) ? null : onPressed,
            style: ButtonStyle(
              elevation: WidgetStateProperty.all(0),
              padding: WidgetStateProperty.all(EdgeInsets.zero),
              minimumSize: WidgetStateProperty.all(Size.zero),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              backgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
                if (isDisabled) {
                  return AppColors.gray300;
                }
                if (states.contains(WidgetState.pressed)) {
                  return AppColors.gray500;
                }
                return AppColors.gray100;
              }),
              shape: WidgetStateProperty.all(const CircleBorder()),
              splashFactory: NoSplash.splashFactory,
              overlayColor: WidgetStateProperty.all(Colors.transparent),
            ),
            child: isLoading
                ? const RotatingLoader(
                    assetPath: 'assets/icons/Loading medium dark.svg',
                    size: 18,
                  )
                : SvgPicture.asset(iconPath, width: 18, height: 18),
          ),
        ),
      ),
    );
  }
}
