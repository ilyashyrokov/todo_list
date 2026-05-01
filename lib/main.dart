import 'package:flutter/material.dart';
import 'package:todo_list/core/state_management/app_state_provider.dart';

import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/presentation/pages/login/login_screen.dart';
import 'features/auth/presentation/provider/auth_provider.dart';
import 'features/desks/data/repositories/desk_repository_impl.dart';
import 'features/desks/presentation/providers/my_desk_provider.dart';
import 'features/main_screen/presentation/pages/main_screen.dart';
import 'features/prayers/data/repositories/prayer_repository_impl.dart';
import 'features/prayers/presentation/providers/prayer_provider.dart';

void main() {
  final authProvider = AuthProvider(AuthRepositoryImpl());
  final deskProvider = DeskProvider(DeskRepositoryImpl());
  final prayerProvider = PrayerProvider(PrayerRepositoryImpl());

  runApp(
    StateProvider<AuthProvider>(
      notifier: authProvider,
      child: StateProvider<DeskProvider>(
        notifier: deskProvider,
        child: StateProvider<PrayerProvider>(
          notifier: prayerProvider,
          child: const MyApp(),
        ),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = StateProvider.read<AuthProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FutureBuilder(
        future: authProvider.loadLoginState(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final currentAuth = StateProvider.watch<AuthProvider>(context);
          if (currentAuth.isLoggedIn) {
            return const MainScreen();
          } else {
            return const LoginScreen();
          }
        },
      ),
    );
  }
}
