import 'package:freezed_annotation/freezed_annotation.dart';

part 'open_meteo_current_weather_dto.freezed.dart';
part 'open_meteo_current_weather_dto.g.dart';

@freezed
abstract class OpenMeteoCurrentWeatherDto with _$OpenMeteoCurrentWeatherDto {
  const factory OpenMeteoCurrentWeatherDto({
    @JsonKey(name: 'temperature_2m') required double temperatureCelsius,
    @JsonKey(name: 'wind_speed_10m') required double windSpeedKmh,
    @JsonKey(name: 'weather_code') required int weatherCode,
  }) = _OpenMeteoCurrentWeatherDto;

  factory OpenMeteoCurrentWeatherDto.fromJson(Map<String, dynamic> json) =>
      _$OpenMeteoCurrentWeatherDtoFromJson(json);
}
