import 'package:auto_route/auto_route.dart';

import 'app_route.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends RootStackRouter {
  static const String timeTable = '/time_table';

  @override
  List<AutoRoute> get routes => [
    AutoRoute(path: timeTable, page: TimeTableRoute.page, initial: true),
  ];
}
