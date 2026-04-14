import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/core/theme/app_values.dart';
import 'package:todo_list/core/ui/inputs/app_input.dart';
import 'package:todo_list/core/utils/responsive.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  @override
  Widget build(BuildContext context) {
    Responsive.init(context);

    return Scaffold(
      backgroundColor: AppColors.gray200,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/Mask group.png',
              fit: BoxFit.fitWidth,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppValues.containerRadius),
                  topRight: Radius.circular(AppValues.containerRadius),
                ),
              ),
              padding: AppValues.screenPadding,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Registration',
                    style: AppTextStyles.title1.copyWith(
                      color: AppColors.gray800,
                    ),
                    AppInput(type: AppInputType.email,),
                  ),
                  const SizedBox(height: 4),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
