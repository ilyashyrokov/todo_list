import 'package:flutter/material.dart';
import 'package:todo_list/core/ui/app_bar/back_app_bar.dart';
import 'package:todo_list/core/ui/app_bar/exit_app_bar.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/big_round_icon_button.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/squared_button.dart';
import 'package:todo_list/core/ui/desk_card/desk_card.dart';
import 'package:todo_list/core/ui/inputs/input_without_label.dart';
import 'package:todo_list/core/ui/navigation_app_bar/custom_navigation_app_bar.dart';
import 'package:todo_list/core/utils/responsive.dart';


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
            ExitAppBar(title: 'WW', onPressed: () {  },),
            BackAppBar(title: 'WW', onPressed: () {  },),
            SquaredButton(onPressed: () {}, iconPath: 'assets/icons/Plus.svg',),
            CustomBottomNavBar(currentIndex: 0, onTap: (int p1) {  },),
            DeskCard(text: 'sss',),
            InputWithoutLabel(hintText: 'sdwd', isDisabled: false,),
            InputWithoutLabel(hintText: 'sdwd', isDisabled: true,),
            InputWithoutLabel(hintText: 'sdwd', isDisabled: false,),
          ],
        ),
      ),

    );
  }
}
