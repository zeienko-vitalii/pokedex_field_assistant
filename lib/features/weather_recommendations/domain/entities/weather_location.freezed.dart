// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weather_location.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WeatherLocation {

 String get name; double get latitude; double get longitude;
/// Create a copy of WeatherLocation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeatherLocationCopyWith<WeatherLocation> get copyWith => _$WeatherLocationCopyWithImpl<WeatherLocation>(this as WeatherLocation, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeatherLocation&&(identical(other.name, name) || other.name == name)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}


@override
int get hashCode => Object.hash(runtimeType,name,latitude,longitude);

@override
String toString() {
  return 'WeatherLocation(name: $name, latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class $WeatherLocationCopyWith<$Res>  {
  factory $WeatherLocationCopyWith(WeatherLocation value, $Res Function(WeatherLocation) _then) = _$WeatherLocationCopyWithImpl;
@useResult
$Res call({
 String name, double latitude, double longitude
});




}
/// @nodoc
class _$WeatherLocationCopyWithImpl<$Res>
    implements $WeatherLocationCopyWith<$Res> {
  _$WeatherLocationCopyWithImpl(this._self, this._then);

  final WeatherLocation _self;
  final $Res Function(WeatherLocation) _then;

/// Create a copy of WeatherLocation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? latitude = null,Object? longitude = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [WeatherLocation].
extension WeatherLocationPatterns on WeatherLocation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeatherLocation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeatherLocation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeatherLocation value)  $default,){
final _that = this;
switch (_that) {
case _WeatherLocation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeatherLocation value)?  $default,){
final _that = this;
switch (_that) {
case _WeatherLocation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  double latitude,  double longitude)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeatherLocation() when $default != null:
return $default(_that.name,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  double latitude,  double longitude)  $default,) {final _that = this;
switch (_that) {
case _WeatherLocation():
return $default(_that.name,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  double latitude,  double longitude)?  $default,) {final _that = this;
switch (_that) {
case _WeatherLocation() when $default != null:
return $default(_that.name,_that.latitude,_that.longitude);case _:
  return null;

}
}

}

/// @nodoc


class _WeatherLocation implements WeatherLocation {
  const _WeatherLocation({required this.name, required this.latitude, required this.longitude});
  

@override final  String name;
@override final  double latitude;
@override final  double longitude;

/// Create a copy of WeatherLocation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeatherLocationCopyWith<_WeatherLocation> get copyWith => __$WeatherLocationCopyWithImpl<_WeatherLocation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherLocation&&(identical(other.name, name) || other.name == name)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}


@override
int get hashCode => Object.hash(runtimeType,name,latitude,longitude);

@override
String toString() {
  return 'WeatherLocation(name: $name, latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class _$WeatherLocationCopyWith<$Res> implements $WeatherLocationCopyWith<$Res> {
  factory _$WeatherLocationCopyWith(_WeatherLocation value, $Res Function(_WeatherLocation) _then) = __$WeatherLocationCopyWithImpl;
@override @useResult
$Res call({
 String name, double latitude, double longitude
});




}
/// @nodoc
class __$WeatherLocationCopyWithImpl<$Res>
    implements _$WeatherLocationCopyWith<$Res> {
  __$WeatherLocationCopyWithImpl(this._self, this._then);

  final _WeatherLocation _self;
  final $Res Function(_WeatherLocation) _then;

/// Create a copy of WeatherLocation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? latitude = null,Object? longitude = null,}) {
  return _then(_WeatherLocation(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
