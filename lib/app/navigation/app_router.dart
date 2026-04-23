import 'package:go_router/go_router.dart';
import 'package:pokedex_field_assistant/app/navigation/routes/error_page_builder.dart';
import 'package:pokedex_field_assistant/app/navigation/routes/root_route.dart';

/// Provides app routing configuration.
///
/// The route tree is now completely auto-generated from the @TypedGoRoute
/// annotations in the individual route files. Adding a new route is as simple
/// as creating a new route file with the annotation.
abstract class AppRouter {
  /// The main router instance
  static GoRouter router = createRouter();

  static GoRouter createRouter({String? initialLocation}) {
    return GoRouter(
      initialLocation: initialLocation,
      routes: [$rootRoute],
      errorBuilder: ErrorPageBuilder.buildErrorPage,
    );
  }
}
