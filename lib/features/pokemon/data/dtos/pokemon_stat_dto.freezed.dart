// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_stat_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PokemonStatDto {

@JsonKey(name: 'base_stat') int get baseValue; PokemonNamedResourceDto get stat;
/// Create a copy of PokemonStatDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonStatDtoCopyWith<PokemonStatDto> get copyWith => _$PokemonStatDtoCopyWithImpl<PokemonStatDto>(this as PokemonStatDto, _$identity);

  /// Serializes this PokemonStatDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonStatDto&&(identical(other.baseValue, baseValue) || other.baseValue == baseValue)&&(identical(other.stat, stat) || other.stat == stat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseValue,stat);

@override
String toString() {
  return 'PokemonStatDto(baseValue: $baseValue, stat: $stat)';
}


}

/// @nodoc
abstract mixin class $PokemonStatDtoCopyWith<$Res>  {
  factory $PokemonStatDtoCopyWith(PokemonStatDto value, $Res Function(PokemonStatDto) _then) = _$PokemonStatDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'base_stat') int baseValue, PokemonNamedResourceDto stat
});


$PokemonNamedResourceDtoCopyWith<$Res> get stat;

}
/// @nodoc
class _$PokemonStatDtoCopyWithImpl<$Res>
    implements $PokemonStatDtoCopyWith<$Res> {
  _$PokemonStatDtoCopyWithImpl(this._self, this._then);

  final PokemonStatDto _self;
  final $Res Function(PokemonStatDto) _then;

/// Create a copy of PokemonStatDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseValue = null,Object? stat = null,}) {
  return _then(_self.copyWith(
baseValue: null == baseValue ? _self.baseValue : baseValue // ignore: cast_nullable_to_non_nullable
as int,stat: null == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as PokemonNamedResourceDto,
  ));
}
/// Create a copy of PokemonStatDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonNamedResourceDtoCopyWith<$Res> get stat {
  
  return $PokemonNamedResourceDtoCopyWith<$Res>(_self.stat, (value) {
    return _then(_self.copyWith(stat: value));
  });
}
}


/// Adds pattern-matching-related methods to [PokemonStatDto].
extension PokemonStatDtoPatterns on PokemonStatDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonStatDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonStatDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonStatDto value)  $default,){
final _that = this;
switch (_that) {
case _PokemonStatDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonStatDto value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonStatDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'base_stat')  int baseValue,  PokemonNamedResourceDto stat)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonStatDto() when $default != null:
return $default(_that.baseValue,_that.stat);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'base_stat')  int baseValue,  PokemonNamedResourceDto stat)  $default,) {final _that = this;
switch (_that) {
case _PokemonStatDto():
return $default(_that.baseValue,_that.stat);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'base_stat')  int baseValue,  PokemonNamedResourceDto stat)?  $default,) {final _that = this;
switch (_that) {
case _PokemonStatDto() when $default != null:
return $default(_that.baseValue,_that.stat);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonStatDto implements PokemonStatDto {
  const _PokemonStatDto({@JsonKey(name: 'base_stat') required this.baseValue, required this.stat});
  factory _PokemonStatDto.fromJson(Map<String, dynamic> json) => _$PokemonStatDtoFromJson(json);

@override@JsonKey(name: 'base_stat') final  int baseValue;
@override final  PokemonNamedResourceDto stat;

/// Create a copy of PokemonStatDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonStatDtoCopyWith<_PokemonStatDto> get copyWith => __$PokemonStatDtoCopyWithImpl<_PokemonStatDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonStatDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonStatDto&&(identical(other.baseValue, baseValue) || other.baseValue == baseValue)&&(identical(other.stat, stat) || other.stat == stat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseValue,stat);

@override
String toString() {
  return 'PokemonStatDto(baseValue: $baseValue, stat: $stat)';
}


}

/// @nodoc
abstract mixin class _$PokemonStatDtoCopyWith<$Res> implements $PokemonStatDtoCopyWith<$Res> {
  factory _$PokemonStatDtoCopyWith(_PokemonStatDto value, $Res Function(_PokemonStatDto) _then) = __$PokemonStatDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'base_stat') int baseValue, PokemonNamedResourceDto stat
});


@override $PokemonNamedResourceDtoCopyWith<$Res> get stat;

}
/// @nodoc
class __$PokemonStatDtoCopyWithImpl<$Res>
    implements _$PokemonStatDtoCopyWith<$Res> {
  __$PokemonStatDtoCopyWithImpl(this._self, this._then);

  final _PokemonStatDto _self;
  final $Res Function(_PokemonStatDto) _then;

/// Create a copy of PokemonStatDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseValue = null,Object? stat = null,}) {
  return _then(_PokemonStatDto(
baseValue: null == baseValue ? _self.baseValue : baseValue // ignore: cast_nullable_to_non_nullable
as int,stat: null == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as PokemonNamedResourceDto,
  ));
}

/// Create a copy of PokemonStatDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonNamedResourceDtoCopyWith<$Res> get stat {
  
  return $PokemonNamedResourceDtoCopyWith<$Res>(_self.stat, (value) {
    return _then(_self.copyWith(stat: value));
  });
}
}

// dart format on
