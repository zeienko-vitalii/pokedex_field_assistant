// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bookmarked_pokemon.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookmarkedPokemon {

 int get id; String get name; String? get spriteUrl; String get primaryType; DateTime get bookmarkedAt;
/// Create a copy of BookmarkedPokemon
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookmarkedPokemonCopyWith<BookmarkedPokemon> get copyWith => _$BookmarkedPokemonCopyWithImpl<BookmarkedPokemon>(this as BookmarkedPokemon, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookmarkedPokemon&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.spriteUrl, spriteUrl) || other.spriteUrl == spriteUrl)&&(identical(other.primaryType, primaryType) || other.primaryType == primaryType)&&(identical(other.bookmarkedAt, bookmarkedAt) || other.bookmarkedAt == bookmarkedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,spriteUrl,primaryType,bookmarkedAt);

@override
String toString() {
  return 'BookmarkedPokemon(id: $id, name: $name, spriteUrl: $spriteUrl, primaryType: $primaryType, bookmarkedAt: $bookmarkedAt)';
}


}

/// @nodoc
abstract mixin class $BookmarkedPokemonCopyWith<$Res>  {
  factory $BookmarkedPokemonCopyWith(BookmarkedPokemon value, $Res Function(BookmarkedPokemon) _then) = _$BookmarkedPokemonCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? spriteUrl, String primaryType, DateTime bookmarkedAt
});




}
/// @nodoc
class _$BookmarkedPokemonCopyWithImpl<$Res>
    implements $BookmarkedPokemonCopyWith<$Res> {
  _$BookmarkedPokemonCopyWithImpl(this._self, this._then);

  final BookmarkedPokemon _self;
  final $Res Function(BookmarkedPokemon) _then;

/// Create a copy of BookmarkedPokemon
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? spriteUrl = freezed,Object? primaryType = null,Object? bookmarkedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,spriteUrl: freezed == spriteUrl ? _self.spriteUrl : spriteUrl // ignore: cast_nullable_to_non_nullable
as String?,primaryType: null == primaryType ? _self.primaryType : primaryType // ignore: cast_nullable_to_non_nullable
as String,bookmarkedAt: null == bookmarkedAt ? _self.bookmarkedAt : bookmarkedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [BookmarkedPokemon].
extension BookmarkedPokemonPatterns on BookmarkedPokemon {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookmarkedPokemon value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookmarkedPokemon() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookmarkedPokemon value)  $default,){
final _that = this;
switch (_that) {
case _BookmarkedPokemon():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookmarkedPokemon value)?  $default,){
final _that = this;
switch (_that) {
case _BookmarkedPokemon() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? spriteUrl,  String primaryType,  DateTime bookmarkedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookmarkedPokemon() when $default != null:
return $default(_that.id,_that.name,_that.spriteUrl,_that.primaryType,_that.bookmarkedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? spriteUrl,  String primaryType,  DateTime bookmarkedAt)  $default,) {final _that = this;
switch (_that) {
case _BookmarkedPokemon():
return $default(_that.id,_that.name,_that.spriteUrl,_that.primaryType,_that.bookmarkedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? spriteUrl,  String primaryType,  DateTime bookmarkedAt)?  $default,) {final _that = this;
switch (_that) {
case _BookmarkedPokemon() when $default != null:
return $default(_that.id,_that.name,_that.spriteUrl,_that.primaryType,_that.bookmarkedAt);case _:
  return null;

}
}

}

/// @nodoc


class _BookmarkedPokemon implements BookmarkedPokemon {
  const _BookmarkedPokemon({required this.id, required this.name, required this.spriteUrl, required this.primaryType, required this.bookmarkedAt});
  

@override final  int id;
@override final  String name;
@override final  String? spriteUrl;
@override final  String primaryType;
@override final  DateTime bookmarkedAt;

/// Create a copy of BookmarkedPokemon
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookmarkedPokemonCopyWith<_BookmarkedPokemon> get copyWith => __$BookmarkedPokemonCopyWithImpl<_BookmarkedPokemon>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookmarkedPokemon&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.spriteUrl, spriteUrl) || other.spriteUrl == spriteUrl)&&(identical(other.primaryType, primaryType) || other.primaryType == primaryType)&&(identical(other.bookmarkedAt, bookmarkedAt) || other.bookmarkedAt == bookmarkedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,spriteUrl,primaryType,bookmarkedAt);

@override
String toString() {
  return 'BookmarkedPokemon(id: $id, name: $name, spriteUrl: $spriteUrl, primaryType: $primaryType, bookmarkedAt: $bookmarkedAt)';
}


}

/// @nodoc
abstract mixin class _$BookmarkedPokemonCopyWith<$Res> implements $BookmarkedPokemonCopyWith<$Res> {
  factory _$BookmarkedPokemonCopyWith(_BookmarkedPokemon value, $Res Function(_BookmarkedPokemon) _then) = __$BookmarkedPokemonCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? spriteUrl, String primaryType, DateTime bookmarkedAt
});




}
/// @nodoc
class __$BookmarkedPokemonCopyWithImpl<$Res>
    implements _$BookmarkedPokemonCopyWith<$Res> {
  __$BookmarkedPokemonCopyWithImpl(this._self, this._then);

  final _BookmarkedPokemon _self;
  final $Res Function(_BookmarkedPokemon) _then;

/// Create a copy of BookmarkedPokemon
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? spriteUrl = freezed,Object? primaryType = null,Object? bookmarkedAt = null,}) {
  return _then(_BookmarkedPokemon(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,spriteUrl: freezed == spriteUrl ? _self.spriteUrl : spriteUrl // ignore: cast_nullable_to_non_nullable
as String?,primaryType: null == primaryType ? _self.primaryType : primaryType // ignore: cast_nullable_to_non_nullable
as String,bookmarkedAt: null == bookmarkedAt ? _self.bookmarkedAt : bookmarkedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
