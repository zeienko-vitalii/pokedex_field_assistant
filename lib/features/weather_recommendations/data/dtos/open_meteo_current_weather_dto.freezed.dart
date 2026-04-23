// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'open_meteo_current_weather_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OpenMeteoCurrentWeatherDto {

@JsonKey(name: 'temperature_2m') double get temperatureCelsius;@JsonKey(name: 'wind_speed_10m') double get windSpeedKmh;@JsonKey(name: 'weather_code') int get weatherCode;
/// Create a copy of OpenMeteoCurrentWeatherDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenMeteoCurrentWeatherDtoCopyWith<OpenMeteoCurrentWeatherDto> get copyWith => _$OpenMeteoCurrentWeatherDtoCopyWithImpl<OpenMeteoCurrentWeatherDto>(this as OpenMeteoCurrentWeatherDto, _$identity);

  /// Serializes this OpenMeteoCurrentWeatherDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenMeteoCurrentWeatherDto&&(identical(other.temperatureCelsius, temperatureCelsius) || other.temperatureCelsius == temperatureCelsius)&&(identical(other.windSpeedKmh, windSpeedKmh) || other.windSpeedKmh == windSpeedKmh)&&(identical(other.weatherCode, weatherCode) || other.weatherCode == weatherCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,temperatureCelsius,windSpeedKmh,weatherCode);

@override
String toString() {
  return 'OpenMeteoCurrentWeatherDto(temperatureCelsius: $temperatureCelsius, windSpeedKmh: $windSpeedKmh, weatherCode: $weatherCode)';
}


}

/// @nodoc
abstract mixin class $OpenMeteoCurrentWeatherDtoCopyWith<$Res>  {
  factory $OpenMeteoCurrentWeatherDtoCopyWith(OpenMeteoCurrentWeatherDto value, $Res Function(OpenMeteoCurrentWeatherDto) _then) = _$OpenMeteoCurrentWeatherDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'temperature_2m') double temperatureCelsius,@JsonKey(name: 'wind_speed_10m') double windSpeedKmh,@JsonKey(name: 'weather_code') int weatherCode
});




}
/// @nodoc
class _$OpenMeteoCurrentWeatherDtoCopyWithImpl<$Res>
    implements $OpenMeteoCurrentWeatherDtoCopyWith<$Res> {
  _$OpenMeteoCurrentWeatherDtoCopyWithImpl(this._self, this._then);

  final OpenMeteoCurrentWeatherDto _self;
  final $Res Function(OpenMeteoCurrentWeatherDto) _then;

/// Create a copy of OpenMeteoCurrentWeatherDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? temperatureCelsius = null,Object? windSpeedKmh = null,Object? weatherCode = null,}) {
  return _then(_self.copyWith(
temperatureCelsius: null == temperatureCelsius ? _self.temperatureCelsius : temperatureCelsius // ignore: cast_nullable_to_non_nullable
as double,windSpeedKmh: null == windSpeedKmh ? _self.windSpeedKmh : windSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OpenMeteoCurrentWeatherDto].
extension OpenMeteoCurrentWeatherDtoPatterns on OpenMeteoCurrentWeatherDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpenMeteoCurrentWeatherDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpenMeteoCurrentWeatherDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpenMeteoCurrentWeatherDto value)  $default,){
final _that = this;
switch (_that) {
case _OpenMeteoCurrentWeatherDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpenMeteoCurrentWeatherDto value)?  $default,){
final _that = this;
switch (_that) {
case _OpenMeteoCurrentWeatherDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'temperature_2m')  double temperatureCelsius, @JsonKey(name: 'wind_speed_10m')  double windSpeedKmh, @JsonKey(name: 'weather_code')  int weatherCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpenMeteoCurrentWeatherDto() when $default != null:
return $default(_that.temperatureCelsius,_that.windSpeedKmh,_that.weatherCode);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'temperature_2m')  double temperatureCelsius, @JsonKey(name: 'wind_speed_10m')  double windSpeedKmh, @JsonKey(name: 'weather_code')  int weatherCode)  $default,) {final _that = this;
switch (_that) {
case _OpenMeteoCurrentWeatherDto():
return $default(_that.temperatureCelsius,_that.windSpeedKmh,_that.weatherCode);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'temperature_2m')  double temperatureCelsius, @JsonKey(name: 'wind_speed_10m')  double windSpeedKmh, @JsonKey(name: 'weather_code')  int weatherCode)?  $default,) {final _that = this;
switch (_that) {
case _OpenMeteoCurrentWeatherDto() when $default != null:
return $default(_that.temperatureCelsius,_that.windSpeedKmh,_that.weatherCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OpenMeteoCurrentWeatherDto implements OpenMeteoCurrentWeatherDto {
  const _OpenMeteoCurrentWeatherDto({@JsonKey(name: 'temperature_2m') required this.temperatureCelsius, @JsonKey(name: 'wind_speed_10m') required this.windSpeedKmh, @JsonKey(name: 'weather_code') required this.weatherCode});
  factory _OpenMeteoCurrentWeatherDto.fromJson(Map<String, dynamic> json) => _$OpenMeteoCurrentWeatherDtoFromJson(json);

@override@JsonKey(name: 'temperature_2m') final  double temperatureCelsius;
@override@JsonKey(name: 'wind_speed_10m') final  double windSpeedKmh;
@override@JsonKey(name: 'weather_code') final  int weatherCode;

/// Create a copy of OpenMeteoCurrentWeatherDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenMeteoCurrentWeatherDtoCopyWith<_OpenMeteoCurrentWeatherDto> get copyWith => __$OpenMeteoCurrentWeatherDtoCopyWithImpl<_OpenMeteoCurrentWeatherDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OpenMeteoCurrentWeatherDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenMeteoCurrentWeatherDto&&(identical(other.temperatureCelsius, temperatureCelsius) || other.temperatureCelsius == temperatureCelsius)&&(identical(other.windSpeedKmh, windSpeedKmh) || other.windSpeedKmh == windSpeedKmh)&&(identical(other.weatherCode, weatherCode) || other.weatherCode == weatherCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,temperatureCelsius,windSpeedKmh,weatherCode);

@override
String toString() {
  return 'OpenMeteoCurrentWeatherDto(temperatureCelsius: $temperatureCelsius, windSpeedKmh: $windSpeedKmh, weatherCode: $weatherCode)';
}


}

/// @nodoc
abstract mixin class _$OpenMeteoCurrentWeatherDtoCopyWith<$Res> implements $OpenMeteoCurrentWeatherDtoCopyWith<$Res> {
  factory _$OpenMeteoCurrentWeatherDtoCopyWith(_OpenMeteoCurrentWeatherDto value, $Res Function(_OpenMeteoCurrentWeatherDto) _then) = __$OpenMeteoCurrentWeatherDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'temperature_2m') double temperatureCelsius,@JsonKey(name: 'wind_speed_10m') double windSpeedKmh,@JsonKey(name: 'weather_code') int weatherCode
});




}
/// @nodoc
class __$OpenMeteoCurrentWeatherDtoCopyWithImpl<$Res>
    implements _$OpenMeteoCurrentWeatherDtoCopyWith<$Res> {
  __$OpenMeteoCurrentWeatherDtoCopyWithImpl(this._self, this._then);

  final _OpenMeteoCurrentWeatherDto _self;
  final $Res Function(_OpenMeteoCurrentWeatherDto) _then;

/// Create a copy of OpenMeteoCurrentWeatherDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? temperatureCelsius = null,Object? windSpeedKmh = null,Object? weatherCode = null,}) {
  return _then(_OpenMeteoCurrentWeatherDto(
temperatureCelsius: null == temperatureCelsius ? _self.temperatureCelsius : temperatureCelsius // ignore: cast_nullable_to_non_nullable
as double,windSpeedKmh: null == windSpeedKmh ? _self.windSpeedKmh : windSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
