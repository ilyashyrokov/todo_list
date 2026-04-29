import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todo_list/core/state_management/app_state_provider.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/features/auth/presentation/pages/login/login_screen.dart';
import 'package:todo_list/features/auth/presentation/provider/auth_provider.dart';

void showActionSheet(BuildContext context) {
  showCupertinoModalPopup<void>(
    context: context,
    barrierColor: AppColors.gray800.withValues(alpha: 0.5),
    builder: (BuildContext dialogContext) => CupertinoTheme(
      data: const CupertinoThemeData(brightness: Brightness.dark),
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

              // Use context from which showActionSheet was called, 
              // because dialogContext might not have the provider if it's not a child of StateProvider
              await StateProvider.read<AuthProvider>(context).logout();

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
              Navigator.pop(dialogContext);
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
