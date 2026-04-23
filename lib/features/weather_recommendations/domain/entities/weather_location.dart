import 'package:freezed_annotation/freezed_annotation.dart';

part 'weather_location.freezed.dart';

@freezed
abstract class WeatherLocation with _$WeatherLocation {
  const factory WeatherLocation({
    required String name,
    required double latitude,
    required double longitude,
  }) = _WeatherLocation;

  static const rome = WeatherLocation(
    name: 'Rome',
    latitude: 41.8967,
    longitude: 12.4822,
  );
  static const london = WeatherLocation(
    name: 'London',
    latitude: 51.5072,
    longitude: -0.1276,
  );
  static const tokyo = WeatherLocation(
    name: 'Tokyo',
    latitude: 35.6764,
    longitude: 139.65,
  );
  static const List<WeatherLocation> values = [rome, london, tokyo];
}
