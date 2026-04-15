import 'package:flutter/material.dart';
import 'package:todo_list/core/ui/app_bar/exit_app_bar.dart';

class MyDesk extends StatefulWidget {
  const MyDesk({super.key});

  @override
  State<MyDesk> createState() => _MyDeskState();
}

class _MyDeskState extends State<MyDesk> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ExitAppBar(title: 'My desk', onPressed: () {  },),
    );
  }
}
