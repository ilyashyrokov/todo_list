import 'package:auto_route/auto_route.dart';
import 'package:todo_list/core/router/app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: GetStartedRoute.page),
    AutoRoute(page: LoginRoute.page, initial: true),
    AutoRoute(page: RegistrationRoute.page),
    AutoRoute(page: MainRoute.page),
    AutoRoute(page: PrayersRoute.page),
  ];
}
