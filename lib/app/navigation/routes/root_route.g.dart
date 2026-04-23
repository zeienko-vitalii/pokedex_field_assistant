// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'root_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$rootRoute];

RouteBase get $rootRoute => GoRouteData.$route(
  path: '/',
  name: 'root',
  factory: $RootRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: 'pokemon/:name',
      name: 'pokemon-details',
      factory: $PokemonDetailsRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'bookmarks',
      name: 'bookmarks',
      factory: $BookmarksRoute._fromState,
    ),
  ],
);

mixin $RootRoute on GoRouteData {
  static RootRoute _fromState(GoRouterState state) => const RootRoute();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $PokemonDetailsRoute on GoRouteData {
  static PokemonDetailsRoute _fromState(GoRouterState state) =>
      PokemonDetailsRoute(name: state.pathParameters['name']!);

  PokemonDetailsRoute get _self => this as PokemonDetailsRoute;

  @override
  String get location =>
      GoRouteData.$location('/pokemon/${Uri.encodeComponent(_self.name)}');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $BookmarksRoute on GoRouteData {
  static BookmarksRoute _fromState(GoRouterState state) =>
      const BookmarksRoute();

  @override
  String get location => GoRouteData.$location('/bookmarks');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
