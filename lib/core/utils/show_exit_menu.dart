import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/features/presentation%20/auth/provider/auth_provider.dart';
import 'package:todo_list/features/presentation%20/auth/screens/login/login_screen.dart';

void showActionSheet(BuildContext context) {
  showCupertinoModalPopup<void>(
    context: context,
    barrierColor: AppColors.gray800.withOpacity(0.5),
    builder: (BuildContext context) => CupertinoTheme(
      data: const CupertinoThemeData(
        brightness: Brightness.dark,
      ),
      child: CupertinoActionSheet(
        title: Text(
          'Are you sure you want to log out?',
          style: AppTextStyles.body4.copyWith(color: AppColors.gray700),
        ),
        actions: <CupertinoActionSheetAction>[
          CupertinoActionSheetAction(
            isDestructiveAction: true,
            onPressed: () async {
              final navigator = Navigator.of(context);

              await context.read<AuthProvider>().logout();

              if (!context.mounted) return;

              navigator.pushReplacement(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
            child: Text(
              'Log out',
              style: AppTextStyles.body1.copyWith(color: AppColors.error),
            ),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(
              'Cancel',
              style: AppTextStyles.body1.copyWith(color: AppColors.gray100),
            ),
          ),
        ],
      ),
    ),
  );
}