// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_details.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PokemonDetails {

 int get id; String get name; int get height; int get weight; String? get spriteUrl; List<String> get types; List<String> get abilities; List<PokemonStat> get stats;
/// Create a copy of PokemonDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonDetailsCopyWith<PokemonDetails> get copyWith => _$PokemonDetailsCopyWithImpl<PokemonDetails>(this as PokemonDetails, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonDetails&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.spriteUrl, spriteUrl) || other.spriteUrl == spriteUrl)&&const DeepCollectionEquality().equals(other.types, types)&&const DeepCollectionEquality().equals(other.abilities, abilities)&&const DeepCollectionEquality().equals(other.stats, stats));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,height,weight,spriteUrl,const DeepCollectionEquality().hash(types),const DeepCollectionEquality().hash(abilities),const DeepCollectionEquality().hash(stats));

@override
String toString() {
  return 'PokemonDetails(id: $id, name: $name, height: $height, weight: $weight, spriteUrl: $spriteUrl, types: $types, abilities: $abilities, stats: $stats)';
}


}

/// @nodoc
abstract mixin class $PokemonDetailsCopyWith<$Res>  {
  factory $PokemonDetailsCopyWith(PokemonDetails value, $Res Function(PokemonDetails) _then) = _$PokemonDetailsCopyWithImpl;
@useResult
$Res call({
 int id, String name, int height, int weight, String? spriteUrl, List<String> types, List<String> abilities, List<PokemonStat> stats
});




}
/// @nodoc
class _$PokemonDetailsCopyWithImpl<$Res>
    implements $PokemonDetailsCopyWith<$Res> {
  _$PokemonDetailsCopyWithImpl(this._self, this._then);

  final PokemonDetails _self;
  final $Res Function(PokemonDetails) _then;

/// Create a copy of PokemonDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? height = null,Object? weight = null,Object? spriteUrl = freezed,Object? types = null,Object? abilities = null,Object? stats = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,spriteUrl: freezed == spriteUrl ? _self.spriteUrl : spriteUrl // ignore: cast_nullable_to_non_nullable
as String?,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as List<String>,abilities: null == abilities ? _self.abilities : abilities // ignore: cast_nullable_to_non_nullable
as List<String>,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as List<PokemonStat>,
  ));
}

}


/// Adds pattern-matching-related methods to [PokemonDetails].
extension PokemonDetailsPatterns on PokemonDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonDetails value)  $default,){
final _that = this;
switch (_that) {
case _PokemonDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonDetails value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  int height,  int weight,  String? spriteUrl,  List<String> types,  List<String> abilities,  List<PokemonStat> stats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonDetails() when $default != null:
return $default(_that.id,_that.name,_that.height,_that.weight,_that.spriteUrl,_that.types,_that.abilities,_that.stats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  int height,  int weight,  String? spriteUrl,  List<String> types,  List<String> abilities,  List<PokemonStat> stats)  $default,) {final _that = this;
switch (_that) {
case _PokemonDetails():
return $default(_that.id,_that.name,_that.height,_that.weight,_that.spriteUrl,_that.types,_that.abilities,_that.stats);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  int height,  int weight,  String? spriteUrl,  List<String> types,  List<String> abilities,  List<PokemonStat> stats)?  $default,) {final _that = this;
switch (_that) {
case _PokemonDetails() when $default != null:
return $default(_that.id,_that.name,_that.height,_that.weight,_that.spriteUrl,_that.types,_that.abilities,_that.stats);case _:
  return null;

}
}

}

/// @nodoc


class _PokemonDetails implements PokemonDetails {
  const _PokemonDetails({required this.id, required this.name, required this.height, required this.weight, required this.spriteUrl, required final  List<String> types, required final  List<String> abilities, required final  List<PokemonStat> stats}): _types = types,_abilities = abilities,_stats = stats;
  

@override final  int id;
@override final  String name;
@override final  int height;
@override final  int weight;
@override final  String? spriteUrl;
 final  List<String> _types;
@override List<String> get types {
  if (_types is EqualUnmodifiableListView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_types);
}

 final  List<String> _abilities;
@override List<String> get abilities {
  if (_abilities is EqualUnmodifiableListView) return _abilities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_abilities);
}

 final  List<PokemonStat> _stats;
@override List<PokemonStat> get stats {
  if (_stats is EqualUnmodifiableListView) return _stats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stats);
}


/// Create a copy of PokemonDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonDetailsCopyWith<_PokemonDetails> get copyWith => __$PokemonDetailsCopyWithImpl<_PokemonDetails>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonDetails&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.spriteUrl, spriteUrl) || other.spriteUrl == spriteUrl)&&const DeepCollectionEquality().equals(other._types, _types)&&const DeepCollectionEquality().equals(other._abilities, _abilities)&&const DeepCollectionEquality().equals(other._stats, _stats));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,height,weight,spriteUrl,const DeepCollectionEquality().hash(_types),const DeepCollectionEquality().hash(_abilities),const DeepCollectionEquality().hash(_stats));

@override
String toString() {
  return 'PokemonDetails(id: $id, name: $name, height: $height, weight: $weight, spriteUrl: $spriteUrl, types: $types, abilities: $abilities, stats: $stats)';
}


}

/// @nodoc
abstract mixin class _$PokemonDetailsCopyWith<$Res> implements $PokemonDetailsCopyWith<$Res> {
  factory _$PokemonDetailsCopyWith(_PokemonDetails value, $Res Function(_PokemonDetails) _then) = __$PokemonDetailsCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, int height, int weight, String? spriteUrl, List<String> types, List<String> abilities, List<PokemonStat> stats
});




}
/// @nodoc
class __$PokemonDetailsCopyWithImpl<$Res>
    implements _$PokemonDetailsCopyWith<$Res> {
  __$PokemonDetailsCopyWithImpl(this._self, this._then);

  final _PokemonDetails _self;
  final $Res Function(_PokemonDetails) _then;

/// Create a copy of PokemonDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? height = null,Object? weight = null,Object? spriteUrl = freezed,Object? types = null,Object? abilities = null,Object? stats = null,}) {
  return _then(_PokemonDetails(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,spriteUrl: freezed == spriteUrl ? _self.spriteUrl : spriteUrl // ignore: cast_nullable_to_non_nullable
as String?,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as List<String>,abilities: null == abilities ? _self._abilities : abilities // ignore: cast_nullable_to_non_nullable
as List<String>,stats: null == stats ? _self._stats : stats // ignore: cast_nullable_to_non_nullable
as List<PokemonStat>,
  ));
}


}

// dart format on
