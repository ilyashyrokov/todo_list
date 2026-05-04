import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_values.dart';
import 'package:todo_list/core/ui/app_bar/exit_app_bar.dart';
import 'package:todo_list/core/ui/navigation_app_bar/custom_navigation_app_bar.dart';
import 'package:todo_list/core/utils/show_exit_menu.dart';
import 'package:todo_list/features/desks/presentation/pages/my_desk.dart';
import 'package:todo_list/features/desks/users_desk/users_desk.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const MyDesk(),
    const UsersDesk(),
    const Center(
      child: Text('Followed Screen', style: TextStyle(fontSize: 24)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: ExitAppBar(
          title: CustomBottomNavBar.labels[_currentIndex],
          onPressed: () async {
            showActionSheet(context);
          },
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: AppValues.screenPadding,
          child: IndexedStack(index: _currentIndex, children: _screens),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (index == 0) {
            setState(() {
              _currentIndex = index;
            });
          } else {
            showActionSheet(context);
          }
        },
      ),
    );
  }
}
