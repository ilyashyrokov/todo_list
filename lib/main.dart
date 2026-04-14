import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/button_size.dart';
import 'package:todo_list/core/ui/buttons/custom_text_button.dart';
import 'package:todo_list/core/ui/buttons/primary_button.dart';
import 'package:todo_list/core/ui/inputs/app_input.dart';
import 'package:todo_list/core/utils/responsive.dart';
import 'package:todo_list/features/presentation/login/login_screen.dart';
import 'package:todo_list/features/presentation/registration/registration_screen.dart';

import 'core/ui/buttons/secondary_button.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginScreen(),
    );
  }
}

