import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_list/core/theme/app_values.dart';
import 'package:todo_list/core/ui/app_bar/exit_app_bar.dart';
import 'package:todo_list/core/ui/navigation_app_bar/custom_navigation_app_bar.dart';
import 'package:todo_list/core/utils/responsive.dart';
import 'package:todo_list/features/presentation%20/auth/provider/auth_provider.dart';
import 'package:todo_list/features/presentation%20/auth/screens/login/login_screen.dart';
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
    const MyDesk(),
    const UsersDesk(),
    const Center(
      child: Text('Followed Screen', style: TextStyle(fontSize: 24)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    Responsive.init(context);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: ExitAppBar(
          title: CustomBottomNavBar.labels[_currentIndex],
          onPressed: () async {
            await context.read<AuthProvider>().logout();

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
            );
          },
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: AppValues.screenPadding,
          child: IndexedStack(
            index: _currentIndex,
            children: _screens,
          ),
        ),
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