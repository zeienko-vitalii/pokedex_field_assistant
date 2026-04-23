import 'package:injectable/injectable.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/data/api/open_meteo_api_client.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/data/mappers/weather_pokemon_type_mapper.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/entities/weather_location.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/entities/weather_recommendation.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/failures/weather_recommendation_failure.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/domain/repositories/weather_recommendations_repository.dart';
import 'package:result_dart/result_dart.dart';

@LazySingleton(as: WeatherRecommendationsRepository)
final class WeatherRecommendationsRepositoryImpl
    implements WeatherRecommendationsRepository {
  WeatherRecommendationsRepositoryImpl(this._apiClient);

  final OpenMeteoApiClient _apiClient;

  @override
  Future<ResultDart<WeatherRecommendation, WeatherRecommendationFailure>>
  recommendForLocation(WeatherLocation location) async {
    try {
      final response = await _apiClient.fetchCurrentWeather(
        latitude: location.latitude,
        longitude: location.longitude,
      );
      final current = response.current;
      final pokemonType = WeatherPokemonTypeMapper.map(
        weatherCode: current.weatherCode,
        temperatureCelsius: current.temperatureCelsius,
        windSpeedKmh: current.windSpeedKmh,
      );

      return Success(
        WeatherRecommendation(
          location: location,
          temperatureCelsius: current.temperatureCelsius,
          windSpeedKmh: current.windSpeedKmh,
          weatherCode: current.weatherCode,
          pokemonType: pokemonType,
        ),
      );
    } on Object catch (error) {
      return Failure(
        WeatherRecommendationFailure(
          'Failed weather recommendation',
          cause: error,
        ),
      );
    }
  }
}
