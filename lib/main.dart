import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/button_size.dart';
import 'package:todo_list/core/ui/buttons/custom_text_button.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/big_round_icon_button.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/medium_round_icon_button.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/small_round_icon_button.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/squared_button.dart';
import 'package:todo_list/core/ui/buttons/primary_button.dart';
import 'package:todo_list/core/ui/inputs/app_input.dart';
import 'package:todo_list/core/utils/responsive.dart';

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
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    Responsive.init(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme
            .of(context)
            .colorScheme
            .inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BigRoundIconButton(onPressed: () {},
              iconPath: 'assets/icons/Plus.svg',
              isLoading: true,),
            SquaredButton(onPressed: () {}, iconPath: 'assets/icons/Plus.svg',),
            MediumRoundIconButton(
              onPressed: () {},
              iconPath: 'assets/icons/Plus.svg',
              isBackgroundGray: true,),
            MediumRoundIconButton(
              onPressed: () {},
              iconPath: 'assets/icons/Plus.svg',
              isBackgroundGray: false,),
            SmallRoundIconButton(onPressed: (){}, iconPath: 'assets/icons/Back.svg')
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
