import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_field_assistant/core/network/api_constants.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/data/dtos/open_meteo_forecast_response_dto.dart';

// Kept as an interface for DI and a mockable Open-Meteo boundary.
// ignore: one_member_abstracts
abstract interface class OpenMeteoApiClient {
  Future<OpenMeteoForecastResponseDto> fetchCurrentWeather({
    required double latitude,
    required double longitude,
  });
}

@LazySingleton(as: OpenMeteoApiClient)
final class OpenMeteoApiClientImpl implements OpenMeteoApiClient {
  OpenMeteoApiClientImpl(@Named(ApiConstants.openMeteoApiName) this._dio);

  static const _currentVariables = 'temperature_2m,wind_speed_10m,weather_code';

  final Dio _dio;

  @override
  Future<OpenMeteoForecastResponseDto> fetchCurrentWeather({
    required double latitude,
    required double longitude,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/forecast',
      queryParameters: {
        'latitude': latitude,
        'longitude': longitude,
        'current': _currentVariables,
        'temperature_unit': 'celsius',
        'wind_speed_unit': 'kmh',
        'timezone': 'auto',
      },
    );

    final data = response.data;
    if (data == null) {
      throw const FormatException('Open-Meteo returned empty weather data.');
    }

    return OpenMeteoForecastResponseDto.fromJson(data);
  }
}
