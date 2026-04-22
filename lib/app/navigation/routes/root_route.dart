import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:pokedex_field_assistant/app/navigation/app_routes.dart';
import 'package:pokedex_field_assistant/counter/view/counter_page.dart';

part 'root_route.g.dart';

@TypedGoRoute<RootRoute>(
  path: AppRoutes.rootPath,
  name: AppRoutes.rootName,
)
class RootRoute extends GoRouteData with $RootRoute {
  const RootRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const CounterPage();
}
