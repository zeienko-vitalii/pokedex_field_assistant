import 'package:pokedex_field_assistant/features/weather_recommendations/domain/entities/weather_location.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/entities/weather_recommendation.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/failures/weather_recommendation_failure.dart';
import 'package:result_dart/result_dart.dart';

// Kept as an interface so presentation depends on a mockable domain boundary.
// ignore: one_member_abstracts
abstract interface class WeatherRecommendationsRepository {
  Future<ResultDart<WeatherRecommendation, WeatherRecommendationFailure>>
  recommendForLocation(WeatherLocation location);
}
