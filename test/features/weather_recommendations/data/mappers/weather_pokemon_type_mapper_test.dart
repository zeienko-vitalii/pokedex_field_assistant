import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/data/mappers/weather_pokemon_type_mapper.dart';

void main() {
  group('WeatherPokemonTypeMapper', () {
    const cases = [
      (weatherCode: 95, temperature: 20.0, windSpeed: 5.0, type: 'electric'),
      (weatherCode: 61, temperature: 20.0, windSpeed: 5.0, type: 'water'),
      (weatherCode: 73, temperature: 20.0, windSpeed: 5.0, type: 'ice'),
      (weatherCode: 45, temperature: 20.0, windSpeed: 5.0, type: 'ghost'),
      (weatherCode: 3, temperature: 25.0, windSpeed: 5.0, type: 'fire'),
      (weatherCode: 3, temperature: 5.0, windSpeed: 5.0, type: 'ice'),
      (weatherCode: 3, temperature: 15.0, windSpeed: 35.0, type: 'flying'),
      (weatherCode: 0, temperature: 15.0, windSpeed: 5.0, type: 'grass'),
      (weatherCode: 2, temperature: 15.0, windSpeed: 5.0, type: 'flying'),
      (weatherCode: 10, temperature: 15.0, windSpeed: 5.0, type: 'normal'),
    ];

    for (final testCase in cases) {
      test('maps weather code ${testCase.weatherCode} to ${testCase.type}', () {
        final type = WeatherPokemonTypeMapper.map(
          weatherCode: testCase.weatherCode,
          temperatureCelsius: testCase.temperature,
          windSpeedKmh: testCase.windSpeed,
        );

        expect(type, equals(testCase.type));
      });
    }
  });
}
