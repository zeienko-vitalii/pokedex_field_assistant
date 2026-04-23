// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weather_recommendation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WeatherRecommendation {

 WeatherLocation get location; double get temperatureCelsius; double get windSpeedKmh; int get weatherCode; String get pokemonType;
/// Create a copy of WeatherRecommendation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeatherRecommendationCopyWith<WeatherRecommendation> get copyWith => _$WeatherRecommendationCopyWithImpl<WeatherRecommendation>(this as WeatherRecommendation, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeatherRecommendation&&(identical(other.location, location) || other.location == location)&&(identical(other.temperatureCelsius, temperatureCelsius) || other.temperatureCelsius == temperatureCelsius)&&(identical(other.windSpeedKmh, windSpeedKmh) || other.windSpeedKmh == windSpeedKmh)&&(identical(other.weatherCode, weatherCode) || other.weatherCode == weatherCode)&&(identical(other.pokemonType, pokemonType) || other.pokemonType == pokemonType));
}


@override
int get hashCode => Object.hash(runtimeType,location,temperatureCelsius,windSpeedKmh,weatherCode,pokemonType);

@override
String toString() {
  return 'WeatherRecommendation(location: $location, temperatureCelsius: $temperatureCelsius, windSpeedKmh: $windSpeedKmh, weatherCode: $weatherCode, pokemonType: $pokemonType)';
}


}

/// @nodoc
abstract mixin class $WeatherRecommendationCopyWith<$Res>  {
  factory $WeatherRecommendationCopyWith(WeatherRecommendation value, $Res Function(WeatherRecommendation) _then) = _$WeatherRecommendationCopyWithImpl;
@useResult
$Res call({
 WeatherLocation location, double temperatureCelsius, double windSpeedKmh, int weatherCode, String pokemonType
});


$WeatherLocationCopyWith<$Res> get location;

}
/// @nodoc
class _$WeatherRecommendationCopyWithImpl<$Res>
    implements $WeatherRecommendationCopyWith<$Res> {
  _$WeatherRecommendationCopyWithImpl(this._self, this._then);

  final WeatherRecommendation _self;
  final $Res Function(WeatherRecommendation) _then;

/// Create a copy of WeatherRecommendation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? location = null,Object? temperatureCelsius = null,Object? windSpeedKmh = null,Object? weatherCode = null,Object? pokemonType = null,}) {
  return _then(_self.copyWith(
location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as WeatherLocation,temperatureCelsius: null == temperatureCelsius ? _self.temperatureCelsius : temperatureCelsius // ignore: cast_nullable_to_non_nullable
as double,windSpeedKmh: null == windSpeedKmh ? _self.windSpeedKmh : windSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as int,pokemonType: null == pokemonType ? _self.pokemonType : pokemonType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of WeatherRecommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WeatherLocationCopyWith<$Res> get location {
  
  return $WeatherLocationCopyWith<$Res>(_self.location, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// Adds pattern-matching-related methods to [WeatherRecommendation].
extension WeatherRecommendationPatterns on WeatherRecommendation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeatherRecommendation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeatherRecommendation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeatherRecommendation value)  $default,){
final _that = this;
switch (_that) {
case _WeatherRecommendation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeatherRecommendation value)?  $default,){
final _that = this;
switch (_that) {
case _WeatherRecommendation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WeatherLocation location,  double temperatureCelsius,  double windSpeedKmh,  int weatherCode,  String pokemonType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeatherRecommendation() when $default != null:
return $default(_that.location,_that.temperatureCelsius,_that.windSpeedKmh,_that.weatherCode,_that.pokemonType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WeatherLocation location,  double temperatureCelsius,  double windSpeedKmh,  int weatherCode,  String pokemonType)  $default,) {final _that = this;
switch (_that) {
case _WeatherRecommendation():
return $default(_that.location,_that.temperatureCelsius,_that.windSpeedKmh,_that.weatherCode,_that.pokemonType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WeatherLocation location,  double temperatureCelsius,  double windSpeedKmh,  int weatherCode,  String pokemonType)?  $default,) {final _that = this;
switch (_that) {
case _WeatherRecommendation() when $default != null:
return $default(_that.location,_that.temperatureCelsius,_that.windSpeedKmh,_that.weatherCode,_that.pokemonType);case _:
  return null;

}
}

}

/// @nodoc


class _WeatherRecommendation implements WeatherRecommendation {
  const _WeatherRecommendation({required this.location, required this.temperatureCelsius, required this.windSpeedKmh, required this.weatherCode, required this.pokemonType});
  

@override final  WeatherLocation location;
@override final  double temperatureCelsius;
@override final  double windSpeedKmh;
@override final  int weatherCode;
@override final  String pokemonType;

/// Create a copy of WeatherRecommendation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeatherRecommendationCopyWith<_WeatherRecommendation> get copyWith => __$WeatherRecommendationCopyWithImpl<_WeatherRecommendation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherRecommendation&&(identical(other.location, location) || other.location == location)&&(identical(other.temperatureCelsius, temperatureCelsius) || other.temperatureCelsius == temperatureCelsius)&&(identical(other.windSpeedKmh, windSpeedKmh) || other.windSpeedKmh == windSpeedKmh)&&(identical(other.weatherCode, weatherCode) || other.weatherCode == weatherCode)&&(identical(other.pokemonType, pokemonType) || other.pokemonType == pokemonType));
}


@override
int get hashCode => Object.hash(runtimeType,location,temperatureCelsius,windSpeedKmh,weatherCode,pokemonType);

@override
String toString() {
  return 'WeatherRecommendation(location: $location, temperatureCelsius: $temperatureCelsius, windSpeedKmh: $windSpeedKmh, weatherCode: $weatherCode, pokemonType: $pokemonType)';
}


}

/// @nodoc
abstract mixin class _$WeatherRecommendationCopyWith<$Res> implements $WeatherRecommendationCopyWith<$Res> {
  factory _$WeatherRecommendationCopyWith(_WeatherRecommendation value, $Res Function(_WeatherRecommendation) _then) = __$WeatherRecommendationCopyWithImpl;
@override @useResult
$Res call({
 WeatherLocation location, double temperatureCelsius, double windSpeedKmh, int weatherCode, String pokemonType
});


@override $WeatherLocationCopyWith<$Res> get location;

}
/// @nodoc
class __$WeatherRecommendationCopyWithImpl<$Res>
    implements _$WeatherRecommendationCopyWith<$Res> {
  __$WeatherRecommendationCopyWithImpl(this._self, this._then);

  final _WeatherRecommendation _self;
  final $Res Function(_WeatherRecommendation) _then;

/// Create a copy of WeatherRecommendation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? location = null,Object? temperatureCelsius = null,Object? windSpeedKmh = null,Object? weatherCode = null,Object? pokemonType = null,}) {
  return _then(_WeatherRecommendation(
location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as WeatherLocation,temperatureCelsius: null == temperatureCelsius ? _self.temperatureCelsius : temperatureCelsius // ignore: cast_nullable_to_non_nullable
as double,windSpeedKmh: null == windSpeedKmh ? _self.windSpeedKmh : windSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as int,pokemonType: null == pokemonType ? _self.pokemonType : pokemonType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of WeatherRecommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WeatherLocationCopyWith<$Res> get location {
  
  return $WeatherLocationCopyWith<$Res>(_self.location, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}

// dart format on
