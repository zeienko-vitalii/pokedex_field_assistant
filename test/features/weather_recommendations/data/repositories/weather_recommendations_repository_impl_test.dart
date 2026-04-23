import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/data/api/open_meteo_api_client.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/data/dtos/open_meteo_current_weather_dto.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/data/dtos/open_meteo_forecast_response_dto.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/data/repositories/weather_recommendations_repository_impl.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/entities/weather_location.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/failures/weather_recommendation_failure.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/repositories/weather_recommendations_repository.dart';

class _MockOpenMeteoApiClient extends Mock implements OpenMeteoApiClient {}

void main() {
  late OpenMeteoApiClient apiClient;
  late WeatherRecommendationsRepository repository;

  setUp(() {
    apiClient = _MockOpenMeteoApiClient();
    repository = WeatherRecommendationsRepositoryImpl(apiClient);
  });

  test('returns a weather recommendation for a location', () async {
    when(
      () => apiClient.fetchCurrentWeather(
        latitude: WeatherLocation.rome.latitude,
        longitude: WeatherLocation.rome.longitude,
      ),
    ).thenAnswer(
      (_) async => const OpenMeteoForecastResponseDto(
        current: OpenMeteoCurrentWeatherDto(
          temperatureCelsius: 28,
          windSpeedKmh: 10,
          weatherCode: 1,
        ),
      ),
    );

    final result = await repository.recommendForLocation(WeatherLocation.rome);

    final recommendation = result.getOrThrow();
    expect(recommendation.location, equals(WeatherLocation.rome));
    expect(recommendation.temperatureCelsius, equals(28));
    expect(recommendation.windSpeedKmh, equals(10));
    expect(recommendation.weatherCode, equals(1));
    expect(recommendation.pokemonType, equals('fire'));
  });

  test('maps api errors to WeatherRecommendationFailure', () async {
    when(
      () => apiClient.fetchCurrentWeather(
        latitude: WeatherLocation.rome.latitude,
        longitude: WeatherLocation.rome.longitude,
      ),
    ).thenThrow(
      DioException(
        requestOptions: RequestOptions(path: '/forecast'),
        type: DioExceptionType.connectionTimeout,
      ),
    );

    final result = await repository.recommendForLocation(WeatherLocation.rome);

    final failure = result.exceptionOrNull();
    expect(failure, isA<WeatherRecommendationFailure>());
    expect(failure?.message, equals('Failed weather recommendation'));
  });
}
