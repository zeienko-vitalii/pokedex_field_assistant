// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'open_meteo_forecast_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OpenMeteoForecastResponseDto {

 OpenMeteoCurrentWeatherDto get current;
/// Create a copy of OpenMeteoForecastResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenMeteoForecastResponseDtoCopyWith<OpenMeteoForecastResponseDto> get copyWith => _$OpenMeteoForecastResponseDtoCopyWithImpl<OpenMeteoForecastResponseDto>(this as OpenMeteoForecastResponseDto, _$identity);

  /// Serializes this OpenMeteoForecastResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenMeteoForecastResponseDto&&(identical(other.current, current) || other.current == current));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,current);

@override
String toString() {
  return 'OpenMeteoForecastResponseDto(current: $current)';
}


}

/// @nodoc
abstract mixin class $OpenMeteoForecastResponseDtoCopyWith<$Res>  {
  factory $OpenMeteoForecastResponseDtoCopyWith(OpenMeteoForecastResponseDto value, $Res Function(OpenMeteoForecastResponseDto) _then) = _$OpenMeteoForecastResponseDtoCopyWithImpl;
@useResult
$Res call({
 OpenMeteoCurrentWeatherDto current
});


$OpenMeteoCurrentWeatherDtoCopyWith<$Res> get current;

}
/// @nodoc
class _$OpenMeteoForecastResponseDtoCopyWithImpl<$Res>
    implements $OpenMeteoForecastResponseDtoCopyWith<$Res> {
  _$OpenMeteoForecastResponseDtoCopyWithImpl(this._self, this._then);

  final OpenMeteoForecastResponseDto _self;
  final $Res Function(OpenMeteoForecastResponseDto) _then;

/// Create a copy of OpenMeteoForecastResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? current = null,}) {
  return _then(_self.copyWith(
current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as OpenMeteoCurrentWeatherDto,
  ));
}
/// Create a copy of OpenMeteoForecastResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpenMeteoCurrentWeatherDtoCopyWith<$Res> get current {
  
  return $OpenMeteoCurrentWeatherDtoCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}
}


/// Adds pattern-matching-related methods to [OpenMeteoForecastResponseDto].
extension OpenMeteoForecastResponseDtoPatterns on OpenMeteoForecastResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpenMeteoForecastResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpenMeteoForecastResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpenMeteoForecastResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _OpenMeteoForecastResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpenMeteoForecastResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _OpenMeteoForecastResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OpenMeteoCurrentWeatherDto current)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpenMeteoForecastResponseDto() when $default != null:
return $default(_that.current);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OpenMeteoCurrentWeatherDto current)  $default,) {final _that = this;
switch (_that) {
case _OpenMeteoForecastResponseDto():
return $default(_that.current);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OpenMeteoCurrentWeatherDto current)?  $default,) {final _that = this;
switch (_that) {
case _OpenMeteoForecastResponseDto() when $default != null:
return $default(_that.current);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OpenMeteoForecastResponseDto implements OpenMeteoForecastResponseDto {
  const _OpenMeteoForecastResponseDto({required this.current});
  factory _OpenMeteoForecastResponseDto.fromJson(Map<String, dynamic> json) => _$OpenMeteoForecastResponseDtoFromJson(json);

@override final  OpenMeteoCurrentWeatherDto current;

/// Create a copy of OpenMeteoForecastResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenMeteoForecastResponseDtoCopyWith<_OpenMeteoForecastResponseDto> get copyWith => __$OpenMeteoForecastResponseDtoCopyWithImpl<_OpenMeteoForecastResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OpenMeteoForecastResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenMeteoForecastResponseDto&&(identical(other.current, current) || other.current == current));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,current);

@override
String toString() {
  return 'OpenMeteoForecastResponseDto(current: $current)';
}


}

/// @nodoc
abstract mixin class _$OpenMeteoForecastResponseDtoCopyWith<$Res> implements $OpenMeteoForecastResponseDtoCopyWith<$Res> {
  factory _$OpenMeteoForecastResponseDtoCopyWith(_OpenMeteoForecastResponseDto value, $Res Function(_OpenMeteoForecastResponseDto) _then) = __$OpenMeteoForecastResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 OpenMeteoCurrentWeatherDto current
});


@override $OpenMeteoCurrentWeatherDtoCopyWith<$Res> get current;

}
/// @nodoc
class __$OpenMeteoForecastResponseDtoCopyWithImpl<$Res>
    implements _$OpenMeteoForecastResponseDtoCopyWith<$Res> {
  __$OpenMeteoForecastResponseDtoCopyWithImpl(this._self, this._then);

  final _OpenMeteoForecastResponseDto _self;
  final $Res Function(_OpenMeteoForecastResponseDto) _then;

/// Create a copy of OpenMeteoForecastResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? current = null,}) {
  return _then(_OpenMeteoForecastResponseDto(
current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as OpenMeteoCurrentWeatherDto,
  ));
}

/// Create a copy of OpenMeteoForecastResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpenMeteoCurrentWeatherDtoCopyWith<$Res> get current {
  
  return $OpenMeteoCurrentWeatherDtoCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}
}

// dart format on
