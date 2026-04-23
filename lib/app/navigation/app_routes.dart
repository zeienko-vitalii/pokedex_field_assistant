/// Centralized route path constants for the application.
///
/// This ensures consistent route paths across the app and tests,
/// eliminating magic strings and making route changes easier to manage.
abstract class AppRoutes {
  static const String rootPath = '/';
  static const String rootName = 'root';

  static const String pokemonDetailsPath = 'pokemon/:name';
  static const String pokemonDetailsName = 'pokemon-details';

  static const String bookmarksPath = 'bookmarks';
  static const String bookmarksName = 'bookmarks';
}
