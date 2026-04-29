import 'package:flutter/material.dart';

class StateProvider<T extends Listenable> extends InheritedNotifier<T> {
  const StateProvider({
    super.key,
    required T super.notifier,
    required super.child,
  });

  static T watch<T extends Listenable>(BuildContext context) {
    final provider = context.dependOnInheritedWidgetOfExactType<StateProvider<T>>();
    if (provider == null) {
      throw FlutterError('StateProvider<$T> not found in context');
    }
    return provider.notifier!;
  }

  static T read<T extends Listenable>(BuildContext context) {
    final element = context.getElementForInheritedWidgetOfExactType<StateProvider<T>>();
    final provider = element?.widget as StateProvider<T>?;
    if (provider == null) {
      throw FlutterError('StateProvider<$T> not found in context');
    }
    return provider.notifier!;
  }
}
