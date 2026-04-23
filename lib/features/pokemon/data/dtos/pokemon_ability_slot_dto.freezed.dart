// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_ability_slot_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PokemonAbilitySlotDto {

 PokemonNamedResourceDto get ability; int get slot;
/// Create a copy of PokemonAbilitySlotDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonAbilitySlotDtoCopyWith<PokemonAbilitySlotDto> get copyWith => _$PokemonAbilitySlotDtoCopyWithImpl<PokemonAbilitySlotDto>(this as PokemonAbilitySlotDto, _$identity);

  /// Serializes this PokemonAbilitySlotDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonAbilitySlotDto&&(identical(other.ability, ability) || other.ability == ability)&&(identical(other.slot, slot) || other.slot == slot));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ability,slot);

@override
String toString() {
  return 'PokemonAbilitySlotDto(ability: $ability, slot: $slot)';
}


}

/// @nodoc
abstract mixin class $PokemonAbilitySlotDtoCopyWith<$Res>  {
  factory $PokemonAbilitySlotDtoCopyWith(PokemonAbilitySlotDto value, $Res Function(PokemonAbilitySlotDto) _then) = _$PokemonAbilitySlotDtoCopyWithImpl;
@useResult
$Res call({
 PokemonNamedResourceDto ability, int slot
});


$PokemonNamedResourceDtoCopyWith<$Res> get ability;

}
/// @nodoc
class _$PokemonAbilitySlotDtoCopyWithImpl<$Res>
    implements $PokemonAbilitySlotDtoCopyWith<$Res> {
  _$PokemonAbilitySlotDtoCopyWithImpl(this._self, this._then);

  final PokemonAbilitySlotDto _self;
  final $Res Function(PokemonAbilitySlotDto) _then;

/// Create a copy of PokemonAbilitySlotDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ability = null,Object? slot = null,}) {
  return _then(_self.copyWith(
ability: null == ability ? _self.ability : ability // ignore: cast_nullable_to_non_nullable
as PokemonNamedResourceDto,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of PokemonAbilitySlotDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonNamedResourceDtoCopyWith<$Res> get ability {
  
  return $PokemonNamedResourceDtoCopyWith<$Res>(_self.ability, (value) {
    return _then(_self.copyWith(ability: value));
  });
}
}


/// Adds pattern-matching-related methods to [PokemonAbilitySlotDto].
extension PokemonAbilitySlotDtoPatterns on PokemonAbilitySlotDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonAbilitySlotDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonAbilitySlotDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonAbilitySlotDto value)  $default,){
final _that = this;
switch (_that) {
case _PokemonAbilitySlotDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonAbilitySlotDto value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonAbilitySlotDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PokemonNamedResourceDto ability,  int slot)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonAbilitySlotDto() when $default != null:
return $default(_that.ability,_that.slot);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PokemonNamedResourceDto ability,  int slot)  $default,) {final _that = this;
switch (_that) {
case _PokemonAbilitySlotDto():
return $default(_that.ability,_that.slot);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PokemonNamedResourceDto ability,  int slot)?  $default,) {final _that = this;
switch (_that) {
case _PokemonAbilitySlotDto() when $default != null:
return $default(_that.ability,_that.slot);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonAbilitySlotDto implements PokemonAbilitySlotDto {
  const _PokemonAbilitySlotDto({required this.ability, required this.slot});
  factory _PokemonAbilitySlotDto.fromJson(Map<String, dynamic> json) => _$PokemonAbilitySlotDtoFromJson(json);

@override final  PokemonNamedResourceDto ability;
@override final  int slot;

/// Create a copy of PokemonAbilitySlotDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonAbilitySlotDtoCopyWith<_PokemonAbilitySlotDto> get copyWith => __$PokemonAbilitySlotDtoCopyWithImpl<_PokemonAbilitySlotDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonAbilitySlotDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonAbilitySlotDto&&(identical(other.ability, ability) || other.ability == ability)&&(identical(other.slot, slot) || other.slot == slot));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ability,slot);

@override
String toString() {
  return 'PokemonAbilitySlotDto(ability: $ability, slot: $slot)';
}


}

/// @nodoc
abstract mixin class _$PokemonAbilitySlotDtoCopyWith<$Res> implements $PokemonAbilitySlotDtoCopyWith<$Res> {
  factory _$PokemonAbilitySlotDtoCopyWith(_PokemonAbilitySlotDto value, $Res Function(_PokemonAbilitySlotDto) _then) = __$PokemonAbilitySlotDtoCopyWithImpl;
@override @useResult
$Res call({
 PokemonNamedResourceDto ability, int slot
});


@override $PokemonNamedResourceDtoCopyWith<$Res> get ability;

}
/// @nodoc
class __$PokemonAbilitySlotDtoCopyWithImpl<$Res>
    implements _$PokemonAbilitySlotDtoCopyWith<$Res> {
  __$PokemonAbilitySlotDtoCopyWithImpl(this._self, this._then);

  final _PokemonAbilitySlotDto _self;
  final $Res Function(_PokemonAbilitySlotDto) _then;

/// Create a copy of PokemonAbilitySlotDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ability = null,Object? slot = null,}) {
  return _then(_PokemonAbilitySlotDto(
ability: null == ability ? _self.ability : ability // ignore: cast_nullable_to_non_nullable
as PokemonNamedResourceDto,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of PokemonAbilitySlotDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonNamedResourceDtoCopyWith<$Res> get ability {
  
  return $PokemonNamedResourceDtoCopyWith<$Res>(_self.ability, (value) {
    return _then(_self.copyWith(ability: value));
  });
}
}

// dart format on
