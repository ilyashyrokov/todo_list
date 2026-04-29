import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/presentation/pages/login/login_screen.dart';
import 'features/auth/presentation/provider/auth_provider.dart';
import 'features/desks/presentation/providers/my_desk_provider.dart';
import 'features/main_screen/presentation/pages/main_screen.dart';
import 'features/prayers/presentation/providers/prayer_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(AuthRepositoryImpl()),
        ),
        ChangeNotifierProvider(create: (_) => DeskProvider()),
        ChangeNotifierProvider(create: (_) => PrayerProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FutureBuilder(
        future: context.read<AuthProvider>().loadLoginState(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          return Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              if (authProvider.isLoggedIn) {
                return const MainScreen();
              } else {
                return const LoginScreen();
              }
            },
          );
        },
      ),
    );
  }
}
