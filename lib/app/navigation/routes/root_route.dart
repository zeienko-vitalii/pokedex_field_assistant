import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:pokedex_field_assistant/app/navigation/app_routes.dart';
import 'package:pokedex_field_assistant/features/bookmarks/presentation/screens/bookmarks_screen.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/screens/pokemon_detail_screen.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/screens/pokemon_search_screen.dart';

part 'root_route.g.dart';

@TypedGoRoute<RootRoute>(
  path: AppRoutes.rootPath,
  name: AppRoutes.rootName,
  routes: [
    TypedGoRoute<PokemonDetailsRoute>(
      path: AppRoutes.pokemonDetailsPath,
      name: AppRoutes.pokemonDetailsName,
    ),
    TypedGoRoute<BookmarksRoute>(
      path: AppRoutes.bookmarksPath,
      name: AppRoutes.bookmarksName,
    ),
  ],
)
class RootRoute extends GoRouteData with $RootRoute {
  const RootRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const PokemonSearchScreen();
}

class PokemonDetailsRoute extends GoRouteData with $PokemonDetailsRoute {
  const PokemonDetailsRoute({required this.name});

  final String name;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      PokemonDetailScreen(nameOrId: name);
}

class BookmarksRoute extends GoRouteData with $BookmarksRoute {
  const BookmarksRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const BookmarksScreen();
}
