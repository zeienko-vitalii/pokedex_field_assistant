final class PokemonFailure implements Exception {
  const PokemonFailure(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => 'PokemonFailure(message: $message, cause: $cause)';
}
