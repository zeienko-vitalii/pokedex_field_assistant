// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_meteo_current_weather_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OpenMeteoCurrentWeatherDto _$OpenMeteoCurrentWeatherDtoFromJson(
  Map<String, dynamic> json,
) => _OpenMeteoCurrentWeatherDto(
  temperatureCelsius: (json['temperature_2m'] as num).toDouble(),
  windSpeedKmh: (json['wind_speed_10m'] as num).toDouble(),
  weatherCode: (json['weather_code'] as num).toInt(),
);

Map<String, dynamic> _$OpenMeteoCurrentWeatherDtoToJson(
  _OpenMeteoCurrentWeatherDto instance,
) => <String, dynamic>{
  'temperature_2m': instance.temperatureCelsius,
  'wind_speed_10m': instance.windSpeedKmh,
  'weather_code': instance.weatherCode,
};
