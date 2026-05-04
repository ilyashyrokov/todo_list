import 'package:flutter/material.dart';
import 'package:todo_list/core/state_management/app_state_provider.dart';
import 'package:todo_list/to_do_list_widget.dart';

import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/presentation/provider/auth_provider.dart';
import 'features/desks/data/repositories/desk_repository_impl.dart';
import 'features/desks/presentation/providers/my_desk_provider.dart';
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
          child: const ToDoList(),
        ),
      ),
    ),
  );
}
