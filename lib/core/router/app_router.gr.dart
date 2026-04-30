// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i6;
import 'package:flutter/material.dart' as _i7;
import 'package:todo_list/features/auth/presentation/pages/login/login_screen.dart'
    as _i2;
import 'package:todo_list/features/auth/presentation/pages/registration/get_started_screen.dart'
    as _i1;
import 'package:todo_list/features/auth/presentation/pages/registration/registration_screen.dart'
    as _i5;
import 'package:todo_list/features/main_screen/presentation/pages/main_screen.dart'
    as _i3;
import 'package:todo_list/features/prayers/presentation/pages/prayer_screen.dart'
    as _i4;

/// generated route for
/// [_i1.GetStartedScreen]
class GetStartedRoute extends _i6.PageRouteInfo<void> {
  const GetStartedRoute({List<_i6.PageRouteInfo>? children})
    : super(GetStartedRoute.name, initialChildren: children);

  static const String name = 'GetStartedRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i1.GetStartedScreen();
    },
  );
}

/// generated route for
/// [_i2.LoginScreen]
class LoginRoute extends _i6.PageRouteInfo<void> {
  const LoginRoute({List<_i6.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i2.LoginScreen();
    },
  );
}

/// generated route for
/// [_i3.MainScreen]
class MainRoute extends _i6.PageRouteInfo<void> {
  const MainRoute({List<_i6.PageRouteInfo>? children})
    : super(MainRoute.name, initialChildren: children);

  static const String name = 'MainRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i3.MainScreen();
    },
  );
}

/// generated route for
/// [_i4.PrayersScreen]
class PrayersRoute extends _i6.PageRouteInfo<PrayersRouteArgs> {
  PrayersRoute({
    _i7.Key? key,
    required String title,
    required String deskId,
    List<_i6.PageRouteInfo>? children,
  }) : super(
         PrayersRoute.name,
         args: PrayersRouteArgs(key: key, title: title, deskId: deskId),
         initialChildren: children,
       );

  static const String name = 'PrayersRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PrayersRouteArgs>();
      return _i4.PrayersScreen(
        key: args.key,
        title: args.title,
        deskId: args.deskId,
      );
    },
  );
}

class PrayersRouteArgs {
  const PrayersRouteArgs({this.key, required this.title, required this.deskId});

  final _i7.Key? key;

  final String title;

  final String deskId;

  @override
  String toString() {
    return 'PrayersRouteArgs{key: $key, title: $title, deskId: $deskId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PrayersRouteArgs) return false;
    return key == other.key && title == other.title && deskId == other.deskId;
  }

  @override
  int get hashCode => key.hashCode ^ title.hashCode ^ deskId.hashCode;
}

/// generated route for
/// [_i5.RegistrationScreen]
class RegistrationRoute extends _i6.PageRouteInfo<void> {
  const RegistrationRoute({List<_i6.PageRouteInfo>? children})
    : super(RegistrationRoute.name, initialChildren: children);

  static const String name = 'RegistrationRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i5.RegistrationScreen();
    },
  );
}
