// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_details_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PokemonDetailsDto {

 int get id; String get name; int get height; int get weight; PokemonSpritesDto get sprites; List<PokemonTypeSlotDto> get types; List<PokemonAbilitySlotDto> get abilities; List<PokemonStatDto> get stats;
/// Create a copy of PokemonDetailsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonDetailsDtoCopyWith<PokemonDetailsDto> get copyWith => _$PokemonDetailsDtoCopyWithImpl<PokemonDetailsDto>(this as PokemonDetailsDto, _$identity);

  /// Serializes this PokemonDetailsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonDetailsDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.sprites, sprites) || other.sprites == sprites)&&const DeepCollectionEquality().equals(other.types, types)&&const DeepCollectionEquality().equals(other.abilities, abilities)&&const DeepCollectionEquality().equals(other.stats, stats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,height,weight,sprites,const DeepCollectionEquality().hash(types),const DeepCollectionEquality().hash(abilities),const DeepCollectionEquality().hash(stats));

@override
String toString() {
  return 'PokemonDetailsDto(id: $id, name: $name, height: $height, weight: $weight, sprites: $sprites, types: $types, abilities: $abilities, stats: $stats)';
}


}

/// @nodoc
abstract mixin class $PokemonDetailsDtoCopyWith<$Res>  {
  factory $PokemonDetailsDtoCopyWith(PokemonDetailsDto value, $Res Function(PokemonDetailsDto) _then) = _$PokemonDetailsDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, int height, int weight, PokemonSpritesDto sprites, List<PokemonTypeSlotDto> types, List<PokemonAbilitySlotDto> abilities, List<PokemonStatDto> stats
});


$PokemonSpritesDtoCopyWith<$Res> get sprites;

}
/// @nodoc
class _$PokemonDetailsDtoCopyWithImpl<$Res>
    implements $PokemonDetailsDtoCopyWith<$Res> {
  _$PokemonDetailsDtoCopyWithImpl(this._self, this._then);

  final PokemonDetailsDto _self;
  final $Res Function(PokemonDetailsDto) _then;

/// Create a copy of PokemonDetailsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? height = null,Object? weight = null,Object? sprites = null,Object? types = null,Object? abilities = null,Object? stats = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,sprites: null == sprites ? _self.sprites : sprites // ignore: cast_nullable_to_non_nullable
as PokemonSpritesDto,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as List<PokemonTypeSlotDto>,abilities: null == abilities ? _self.abilities : abilities // ignore: cast_nullable_to_non_nullable
as List<PokemonAbilitySlotDto>,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as List<PokemonStatDto>,
  ));
}
/// Create a copy of PokemonDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonSpritesDtoCopyWith<$Res> get sprites {
  
  return $PokemonSpritesDtoCopyWith<$Res>(_self.sprites, (value) {
    return _then(_self.copyWith(sprites: value));
  });
}
}


/// Adds pattern-matching-related methods to [PokemonDetailsDto].
extension PokemonDetailsDtoPatterns on PokemonDetailsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonDetailsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonDetailsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonDetailsDto value)  $default,){
final _that = this;
switch (_that) {
case _PokemonDetailsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonDetailsDto value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonDetailsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  int height,  int weight,  PokemonSpritesDto sprites,  List<PokemonTypeSlotDto> types,  List<PokemonAbilitySlotDto> abilities,  List<PokemonStatDto> stats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonDetailsDto() when $default != null:
return $default(_that.id,_that.name,_that.height,_that.weight,_that.sprites,_that.types,_that.abilities,_that.stats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  int height,  int weight,  PokemonSpritesDto sprites,  List<PokemonTypeSlotDto> types,  List<PokemonAbilitySlotDto> abilities,  List<PokemonStatDto> stats)  $default,) {final _that = this;
switch (_that) {
case _PokemonDetailsDto():
return $default(_that.id,_that.name,_that.height,_that.weight,_that.sprites,_that.types,_that.abilities,_that.stats);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  int height,  int weight,  PokemonSpritesDto sprites,  List<PokemonTypeSlotDto> types,  List<PokemonAbilitySlotDto> abilities,  List<PokemonStatDto> stats)?  $default,) {final _that = this;
switch (_that) {
case _PokemonDetailsDto() when $default != null:
return $default(_that.id,_that.name,_that.height,_that.weight,_that.sprites,_that.types,_that.abilities,_that.stats);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonDetailsDto implements PokemonDetailsDto {
  const _PokemonDetailsDto({required this.id, required this.name, required this.height, required this.weight, required this.sprites, required final  List<PokemonTypeSlotDto> types, required final  List<PokemonAbilitySlotDto> abilities, required final  List<PokemonStatDto> stats}): _types = types,_abilities = abilities,_stats = stats;
  factory _PokemonDetailsDto.fromJson(Map<String, dynamic> json) => _$PokemonDetailsDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  int height;
@override final  int weight;
@override final  PokemonSpritesDto sprites;
 final  List<PokemonTypeSlotDto> _types;
@override List<PokemonTypeSlotDto> get types {
  if (_types is EqualUnmodifiableListView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_types);
}

 final  List<PokemonAbilitySlotDto> _abilities;
@override List<PokemonAbilitySlotDto> get abilities {
  if (_abilities is EqualUnmodifiableListView) return _abilities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_abilities);
}

 final  List<PokemonStatDto> _stats;
@override List<PokemonStatDto> get stats {
  if (_stats is EqualUnmodifiableListView) return _stats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stats);
}


/// Create a copy of PokemonDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonDetailsDtoCopyWith<_PokemonDetailsDto> get copyWith => __$PokemonDetailsDtoCopyWithImpl<_PokemonDetailsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonDetailsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonDetailsDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.sprites, sprites) || other.sprites == sprites)&&const DeepCollectionEquality().equals(other._types, _types)&&const DeepCollectionEquality().equals(other._abilities, _abilities)&&const DeepCollectionEquality().equals(other._stats, _stats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,height,weight,sprites,const DeepCollectionEquality().hash(_types),const DeepCollectionEquality().hash(_abilities),const DeepCollectionEquality().hash(_stats));

@override
String toString() {
  return 'PokemonDetailsDto(id: $id, name: $name, height: $height, weight: $weight, sprites: $sprites, types: $types, abilities: $abilities, stats: $stats)';
}


}

/// @nodoc
abstract mixin class _$PokemonDetailsDtoCopyWith<$Res> implements $PokemonDetailsDtoCopyWith<$Res> {
  factory _$PokemonDetailsDtoCopyWith(_PokemonDetailsDto value, $Res Function(_PokemonDetailsDto) _then) = __$PokemonDetailsDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, int height, int weight, PokemonSpritesDto sprites, List<PokemonTypeSlotDto> types, List<PokemonAbilitySlotDto> abilities, List<PokemonStatDto> stats
});


@override $PokemonSpritesDtoCopyWith<$Res> get sprites;

}
/// @nodoc
class __$PokemonDetailsDtoCopyWithImpl<$Res>
    implements _$PokemonDetailsDtoCopyWith<$Res> {
  __$PokemonDetailsDtoCopyWithImpl(this._self, this._then);

  final _PokemonDetailsDto _self;
  final $Res Function(_PokemonDetailsDto) _then;

/// Create a copy of PokemonDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? height = null,Object? weight = null,Object? sprites = null,Object? types = null,Object? abilities = null,Object? stats = null,}) {
  return _then(_PokemonDetailsDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,sprites: null == sprites ? _self.sprites : sprites // ignore: cast_nullable_to_non_nullable
as PokemonSpritesDto,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as List<PokemonTypeSlotDto>,abilities: null == abilities ? _self._abilities : abilities // ignore: cast_nullable_to_non_nullable
as List<PokemonAbilitySlotDto>,stats: null == stats ? _self._stats : stats // ignore: cast_nullable_to_non_nullable
as List<PokemonStatDto>,
  ));
}

/// Create a copy of PokemonDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonSpritesDtoCopyWith<$Res> get sprites {
  
  return $PokemonSpritesDtoCopyWith<$Res>(_self.sprites, (value) {
    return _then(_self.copyWith(sprites: value));
  });
}
}

// dart format on
