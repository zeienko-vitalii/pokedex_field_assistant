// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_type_slot_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PokemonTypeSlotDto {

 int get slot; PokemonNamedResourceDto get type;
/// Create a copy of PokemonTypeSlotDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonTypeSlotDtoCopyWith<PokemonTypeSlotDto> get copyWith => _$PokemonTypeSlotDtoCopyWithImpl<PokemonTypeSlotDto>(this as PokemonTypeSlotDto, _$identity);

  /// Serializes this PokemonTypeSlotDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonTypeSlotDto&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slot,type);

@override
String toString() {
  return 'PokemonTypeSlotDto(slot: $slot, type: $type)';
}


}

/// @nodoc
abstract mixin class $PokemonTypeSlotDtoCopyWith<$Res>  {
  factory $PokemonTypeSlotDtoCopyWith(PokemonTypeSlotDto value, $Res Function(PokemonTypeSlotDto) _then) = _$PokemonTypeSlotDtoCopyWithImpl;
@useResult
$Res call({
 int slot, PokemonNamedResourceDto type
});


$PokemonNamedResourceDtoCopyWith<$Res> get type;

}
/// @nodoc
class _$PokemonTypeSlotDtoCopyWithImpl<$Res>
    implements $PokemonTypeSlotDtoCopyWith<$Res> {
  _$PokemonTypeSlotDtoCopyWithImpl(this._self, this._then);

  final PokemonTypeSlotDto _self;
  final $Res Function(PokemonTypeSlotDto) _then;

/// Create a copy of PokemonTypeSlotDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slot = null,Object? type = null,}) {
  return _then(_self.copyWith(
slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PokemonNamedResourceDto,
  ));
}
/// Create a copy of PokemonTypeSlotDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonNamedResourceDtoCopyWith<$Res> get type {
  
  return $PokemonNamedResourceDtoCopyWith<$Res>(_self.type, (value) {
    return _then(_self.copyWith(type: value));
  });
}
}


/// Adds pattern-matching-related methods to [PokemonTypeSlotDto].
extension PokemonTypeSlotDtoPatterns on PokemonTypeSlotDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonTypeSlotDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonTypeSlotDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonTypeSlotDto value)  $default,){
final _that = this;
switch (_that) {
case _PokemonTypeSlotDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonTypeSlotDto value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonTypeSlotDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int slot,  PokemonNamedResourceDto type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonTypeSlotDto() when $default != null:
return $default(_that.slot,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int slot,  PokemonNamedResourceDto type)  $default,) {final _that = this;
switch (_that) {
case _PokemonTypeSlotDto():
return $default(_that.slot,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int slot,  PokemonNamedResourceDto type)?  $default,) {final _that = this;
switch (_that) {
case _PokemonTypeSlotDto() when $default != null:
return $default(_that.slot,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonTypeSlotDto implements PokemonTypeSlotDto {
  const _PokemonTypeSlotDto({required this.slot, required this.type});
  factory _PokemonTypeSlotDto.fromJson(Map<String, dynamic> json) => _$PokemonTypeSlotDtoFromJson(json);

@override final  int slot;
@override final  PokemonNamedResourceDto type;

/// Create a copy of PokemonTypeSlotDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonTypeSlotDtoCopyWith<_PokemonTypeSlotDto> get copyWith => __$PokemonTypeSlotDtoCopyWithImpl<_PokemonTypeSlotDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonTypeSlotDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonTypeSlotDto&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slot,type);

@override
String toString() {
  return 'PokemonTypeSlotDto(slot: $slot, type: $type)';
}


}

/// @nodoc
abstract mixin class _$PokemonTypeSlotDtoCopyWith<$Res> implements $PokemonTypeSlotDtoCopyWith<$Res> {
  factory _$PokemonTypeSlotDtoCopyWith(_PokemonTypeSlotDto value, $Res Function(_PokemonTypeSlotDto) _then) = __$PokemonTypeSlotDtoCopyWithImpl;
@override @useResult
$Res call({
 int slot, PokemonNamedResourceDto type
});


@override $PokemonNamedResourceDtoCopyWith<$Res> get type;

}
/// @nodoc
class __$PokemonTypeSlotDtoCopyWithImpl<$Res>
    implements _$PokemonTypeSlotDtoCopyWith<$Res> {
  __$PokemonTypeSlotDtoCopyWithImpl(this._self, this._then);

  final _PokemonTypeSlotDto _self;
  final $Res Function(_PokemonTypeSlotDto) _then;

/// Create a copy of PokemonTypeSlotDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slot = null,Object? type = null,}) {
  return _then(_PokemonTypeSlotDto(
slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PokemonNamedResourceDto,
  ));
}

/// Create a copy of PokemonTypeSlotDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonNamedResourceDtoCopyWith<$Res> get type {
  
  return $PokemonNamedResourceDtoCopyWith<$Res>(_self.type, (value) {
    return _then(_self.copyWith(type: value));
  });
}
}

// dart format on
