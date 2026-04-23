final class BookmarkFailure implements Exception {
  const BookmarkFailure(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => 'BookmarkFailure(message: $message, cause: $cause)';
}
