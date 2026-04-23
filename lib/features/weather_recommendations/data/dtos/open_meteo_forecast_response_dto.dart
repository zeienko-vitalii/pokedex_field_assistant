import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pokedex_field_assistant/features/weather_recommendations/data/dtos/open_meteo_current_weather_dto.dart';

part 'open_meteo_forecast_response_dto.freezed.dart';
part 'open_meteo_forecast_response_dto.g.dart';

@freezed
abstract class OpenMeteoForecastResponseDto
    with _$OpenMeteoForecastResponseDto {
  const factory OpenMeteoForecastResponseDto({
    required OpenMeteoCurrentWeatherDto current,
  }) = _OpenMeteoForecastResponseDto;

  factory OpenMeteoForecastResponseDto.fromJson(Map<String, dynamic> json) =>
      _$OpenMeteoForecastResponseDtoFromJson(json);
}
