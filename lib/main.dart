import 'package:flutter/material.dart';
import 'package:todo_list/core/utils/responsive.dart';
import 'package:todo_list/features/presentation%20/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo List',
      debugShowCheckedModeBanner: false,
      home: const MainScreen(),
    );
  }
}
