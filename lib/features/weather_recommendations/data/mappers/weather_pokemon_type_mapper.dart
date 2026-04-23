final class WeatherPokemonTypeMapper {
  const WeatherPokemonTypeMapper._();

  static String map({
    required int weatherCode,
    required double temperatureCelsius,
    required double windSpeedKmh,
  }) {
    if ({95, 96, 99}.contains(weatherCode)) {
      return 'electric';
    }
    if ((weatherCode >= 51 && weatherCode <= 67) ||
        (weatherCode >= 80 && weatherCode <= 82)) {
      return 'water';
    }
    if ((weatherCode >= 71 && weatherCode <= 77) ||
        {85, 86}.contains(weatherCode)) {
      return 'ice';
    }
    if ({45, 48}.contains(weatherCode)) {
      return 'ghost';
    }
    if (temperatureCelsius >= 25) {
      return 'fire';
    }
    if (temperatureCelsius <= 5) {
      return 'ice';
    }
    if (windSpeedKmh >= 35) {
      return 'flying';
    }
    if ({0, 1}.contains(weatherCode)) {
      return 'grass';
    }
    if ({2, 3}.contains(weatherCode)) {
      return 'flying';
    }

    return 'normal';
  }
}
