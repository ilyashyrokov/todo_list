import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_list/features/presentation%20/auth/provider/auth_provider.dart';
import 'package:todo_list/features/presentation%20/auth/repositories/auth_repository_impl.dart';
import 'package:todo_list/features/presentation%20/auth/screens/login/login_screen.dart';
import 'package:todo_list/features/presentation%20/auth/screens/registration/get_started_screen.dart';
import 'package:todo_list/features/presentation%20/main_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(AuthRepositoryImpl()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FutureBuilder(
        future: context.read<AuthProvider>().loadLoginState(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          return Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              if (authProvider.isLoggedIn) {
                return const GetStartedScreen();
              } else {
                return const LoginScreen();
              }
            },
          );
        },
      ),
    );
  }
}