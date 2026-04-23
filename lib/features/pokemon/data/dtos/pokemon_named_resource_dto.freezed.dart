// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_named_resource_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PokemonNamedResourceDto {

 String get name; String get url;
/// Create a copy of PokemonNamedResourceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonNamedResourceDtoCopyWith<PokemonNamedResourceDto> get copyWith => _$PokemonNamedResourceDtoCopyWithImpl<PokemonNamedResourceDto>(this as PokemonNamedResourceDto, _$identity);

  /// Serializes this PokemonNamedResourceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonNamedResourceDto&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,url);

@override
String toString() {
  return 'PokemonNamedResourceDto(name: $name, url: $url)';
}


}

/// @nodoc
abstract mixin class $PokemonNamedResourceDtoCopyWith<$Res>  {
  factory $PokemonNamedResourceDtoCopyWith(PokemonNamedResourceDto value, $Res Function(PokemonNamedResourceDto) _then) = _$PokemonNamedResourceDtoCopyWithImpl;
@useResult
$Res call({
 String name, String url
});




}
/// @nodoc
class _$PokemonNamedResourceDtoCopyWithImpl<$Res>
    implements $PokemonNamedResourceDtoCopyWith<$Res> {
  _$PokemonNamedResourceDtoCopyWithImpl(this._self, this._then);

  final PokemonNamedResourceDto _self;
  final $Res Function(PokemonNamedResourceDto) _then;

/// Create a copy of PokemonNamedResourceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? url = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PokemonNamedResourceDto].
extension PokemonNamedResourceDtoPatterns on PokemonNamedResourceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonNamedResourceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonNamedResourceDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonNamedResourceDto value)  $default,){
final _that = this;
switch (_that) {
case _PokemonNamedResourceDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonNamedResourceDto value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonNamedResourceDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonNamedResourceDto() when $default != null:
return $default(_that.name,_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String url)  $default,) {final _that = this;
switch (_that) {
case _PokemonNamedResourceDto():
return $default(_that.name,_that.url);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String url)?  $default,) {final _that = this;
switch (_that) {
case _PokemonNamedResourceDto() when $default != null:
return $default(_that.name,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonNamedResourceDto implements PokemonNamedResourceDto {
  const _PokemonNamedResourceDto({required this.name, required this.url});
  factory _PokemonNamedResourceDto.fromJson(Map<String, dynamic> json) => _$PokemonNamedResourceDtoFromJson(json);

@override final  String name;
@override final  String url;

/// Create a copy of PokemonNamedResourceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonNamedResourceDtoCopyWith<_PokemonNamedResourceDto> get copyWith => __$PokemonNamedResourceDtoCopyWithImpl<_PokemonNamedResourceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonNamedResourceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonNamedResourceDto&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,url);

@override
String toString() {
  return 'PokemonNamedResourceDto(name: $name, url: $url)';
}


}

/// @nodoc
abstract mixin class _$PokemonNamedResourceDtoCopyWith<$Res> implements $PokemonNamedResourceDtoCopyWith<$Res> {
  factory _$PokemonNamedResourceDtoCopyWith(_PokemonNamedResourceDto value, $Res Function(_PokemonNamedResourceDto) _then) = __$PokemonNamedResourceDtoCopyWithImpl;
@override @useResult
$Res call({
 String name, String url
});




}
/// @nodoc
class __$PokemonNamedResourceDtoCopyWithImpl<$Res>
    implements _$PokemonNamedResourceDtoCopyWith<$Res> {
  __$PokemonNamedResourceDtoCopyWithImpl(this._self, this._then);

  final _PokemonNamedResourceDto _self;
  final $Res Function(_PokemonNamedResourceDto) _then;

/// Create a copy of PokemonNamedResourceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? url = null,}) {
  return _then(_PokemonNamedResourceDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
