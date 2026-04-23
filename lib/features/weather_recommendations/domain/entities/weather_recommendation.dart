import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/entities/weather_location.dart';

part 'weather_recommendation.freezed.dart';

@freezed
abstract class WeatherRecommendation with _$WeatherRecommendation {
  const factory WeatherRecommendation({
    required WeatherLocation location,
    required double temperatureCelsius,
    required double windSpeedKmh,
    required int weatherCode,
    required String pokemonType,
  }) = _WeatherRecommendation;
}
