import 'package:flutter/material.dart';
import 'package:todo_list/core/ui/app_bar/exit_app_bar.dart';
import 'package:todo_list/core/ui/navigation_app_bar/custom_navigation_app_bar.dart';
import 'package:todo_list/features/presentation%20/desks/my_desk/screens/my_desk.dart';
import 'package:todo_list/features/presentation%20/desks/users_desk/users_desk.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const MyDeskContent(),
    const UsersDeskContent(),
    const Center(child: Text('Followed Screen')), // Заглушка для Followed
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ExitAppBar(
        title: CustomBottomNavBar.labels[_currentIndex],
        onPressed: () {
          // Логика выхода
        },
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}

// Выносим контент экранов в отдельные виджеты, чтобы не дублировать Scaffold
class MyDeskContent extends StatelessWidget {
  const MyDeskContent({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: Text('My Desk Content'));
}

class UsersDeskContent extends StatelessWidget {
  const UsersDeskContent({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: Text('Users Desks Content'));
}
