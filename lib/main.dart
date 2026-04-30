import 'package:flutter/material.dart';
import 'package:todo_list/core/router/app_router.dart';
import 'package:todo_list/core/state_management/app_state_provider.dart';

import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/presentation/provider/auth_provider.dart';
import 'features/desks/presentation/providers/my_desk_provider.dart';
import 'features/prayers/presentation/providers/prayer_provider.dart';

void main() {
  final authProvider = AuthProvider(AuthRepositoryImpl());
  final deskProvider = DeskProvider();
  final prayerProvider = PrayerProvider();

  runApp(
    StateProvider<AuthProvider>(
      notifier: authProvider,
      child: StateProvider<DeskProvider>(
        notifier: deskProvider,
        child: StateProvider<PrayerProvider>(
          notifier: prayerProvider,
          child: MyApp(),
        ),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: _appRouter.config(),
    );
  }
}
