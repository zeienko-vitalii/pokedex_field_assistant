import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/data/api/open_meteo_api_client.dart';

class _MockDio extends Mock implements Dio {}

void main() {
  late Dio dio;
  late OpenMeteoApiClient client;

  setUp(() {
    dio = _MockDio();
    client = OpenMeteoApiClientImpl(dio);
  });

  test(
    'fetchCurrentWeather requests forecast endpoint and parses data',
    () async {
      const latitude = 41.8967;
      const longitude = 12.4822;
      when(
        () => dio.get<Map<String, dynamic>>(
          '/forecast',
          queryParameters: any(named: 'queryParameters'),
        ),
      ).thenAnswer(
        (_) async => Response<Map<String, dynamic>>(
          requestOptions: RequestOptions(path: '/forecast'),
          data: {
            'current': {
              'temperature_2m': 28.5,
              'wind_speed_10m': 12.0,
              'weather_code': 1,
            },
          },
        ),
      );

      final response = await client.fetchCurrentWeather(
        latitude: latitude,
        longitude: longitude,
      );

      expect(response.current.temperatureCelsius, equals(28.5));
      expect(response.current.windSpeedKmh, equals(12));
      expect(response.current.weatherCode, equals(1));

      final capturedQuery = verify(
        () => dio.get<Map<String, dynamic>>(
          '/forecast',
          queryParameters: captureAny(named: 'queryParameters'),
        ),
      ).captured.single;
      expect(
        capturedQuery,
        equals({
          'latitude': latitude,
          'longitude': longitude,
          'current': 'temperature_2m,wind_speed_10m,weather_code',
          'temperature_unit': 'celsius',
          'wind_speed_unit': 'kmh',
          'timezone': 'auto',
        }),
      );
    },
  );
}
