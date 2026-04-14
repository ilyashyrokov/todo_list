import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_list/features/presentation/auth/provider/auth_provider.dart';
import 'package:todo_list/features/presentation/auth/repositories/auth_repository_impl.dart';
import 'package:todo_list/features/presentation/auth/screens/login/login_screen.dart';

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
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
