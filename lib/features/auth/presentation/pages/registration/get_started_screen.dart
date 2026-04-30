import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:todo_list/core/router/app_router.gr.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/core/theme/app_values.dart';
import 'package:todo_list/core/theme/button_size.dart';
import 'package:todo_list/core/ui/buttons/primary_button.dart';

@RoutePage()
class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: AppValues.authScreenPadding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset('assets/icons/Frame 1.svg'),
                const SizedBox(height: 20),
                Text(
                  'You have been registered!',
                  style: AppTextStyles.headline1.copyWith(
                    color: AppColors.gray800,
                  ),
                ),
              ],
            ),
            Center(
              child: PrimaryButton(
                onPressed: () {
                  context.router.replaceAll([const MainRoute()]);
                },
                label: 'Get started',
                size: ButtonSize.large,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
