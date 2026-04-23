class WeatherRecommendationFailure implements Exception {
  const WeatherRecommendationFailure(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => message;
}
