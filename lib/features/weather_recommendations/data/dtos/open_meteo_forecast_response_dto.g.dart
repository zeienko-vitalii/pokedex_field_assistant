// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_meteo_forecast_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OpenMeteoForecastResponseDto _$OpenMeteoForecastResponseDtoFromJson(
  Map<String, dynamic> json,
) => _OpenMeteoForecastResponseDto(
  current: OpenMeteoCurrentWeatherDto.fromJson(
    json['current'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$OpenMeteoForecastResponseDtoToJson(
  _OpenMeteoForecastResponseDto instance,
) => <String, dynamic>{'current': instance.current};
