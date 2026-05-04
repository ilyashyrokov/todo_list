import 'package:flutter/material.dart';
import 'package:todo_list/core/state_management/app_state_provider.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/features/auth/presentation/pages/login/login_screen.dart';
import 'package:todo_list/features/auth/presentation/provider/auth_provider.dart';
import 'package:todo_list/features/main_screen/presentation/pages/main_screen.dart';

class ToDoList extends StatelessWidget {
  const ToDoList({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = StateProvider.read<AuthProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.gray200,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.gray200,
          elevation: 0,
          surfaceTintColor: AppColors.gray200,
        ),
      ),
      home: FutureBuilder(
        future: authProvider.loadLoginState(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final currentAuth = StateProvider.watch<AuthProvider>(context);
          if (currentAuth.isLoggedIn) {
            return const MainScreen();
          } else {
            return const LoginScreen();
          }
        },
      ),
    );
  }
}
