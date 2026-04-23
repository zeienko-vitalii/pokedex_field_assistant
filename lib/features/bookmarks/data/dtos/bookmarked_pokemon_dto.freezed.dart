// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bookmarked_pokemon_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookmarkedPokemonDto {

 int get id; String get name; String? get spriteUrl; String get primaryType; DateTime get bookmarkedAt;
/// Create a copy of BookmarkedPokemonDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookmarkedPokemonDtoCopyWith<BookmarkedPokemonDto> get copyWith => _$BookmarkedPokemonDtoCopyWithImpl<BookmarkedPokemonDto>(this as BookmarkedPokemonDto, _$identity);

  /// Serializes this BookmarkedPokemonDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookmarkedPokemonDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.spriteUrl, spriteUrl) || other.spriteUrl == spriteUrl)&&(identical(other.primaryType, primaryType) || other.primaryType == primaryType)&&(identical(other.bookmarkedAt, bookmarkedAt) || other.bookmarkedAt == bookmarkedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,spriteUrl,primaryType,bookmarkedAt);

@override
String toString() {
  return 'BookmarkedPokemonDto(id: $id, name: $name, spriteUrl: $spriteUrl, primaryType: $primaryType, bookmarkedAt: $bookmarkedAt)';
}


}

/// @nodoc
abstract mixin class $BookmarkedPokemonDtoCopyWith<$Res>  {
  factory $BookmarkedPokemonDtoCopyWith(BookmarkedPokemonDto value, $Res Function(BookmarkedPokemonDto) _then) = _$BookmarkedPokemonDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? spriteUrl, String primaryType, DateTime bookmarkedAt
});




}
/// @nodoc
class _$BookmarkedPokemonDtoCopyWithImpl<$Res>
    implements $BookmarkedPokemonDtoCopyWith<$Res> {
  _$BookmarkedPokemonDtoCopyWithImpl(this._self, this._then);

  final BookmarkedPokemonDto _self;
  final $Res Function(BookmarkedPokemonDto) _then;

/// Create a copy of BookmarkedPokemonDto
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


/// Adds pattern-matching-related methods to [BookmarkedPokemonDto].
extension BookmarkedPokemonDtoPatterns on BookmarkedPokemonDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookmarkedPokemonDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookmarkedPokemonDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookmarkedPokemonDto value)  $default,){
final _that = this;
switch (_that) {
case _BookmarkedPokemonDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookmarkedPokemonDto value)?  $default,){
final _that = this;
switch (_that) {
case _BookmarkedPokemonDto() when $default != null:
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
case _BookmarkedPokemonDto() when $default != null:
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
case _BookmarkedPokemonDto():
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
case _BookmarkedPokemonDto() when $default != null:
return $default(_that.id,_that.name,_that.spriteUrl,_that.primaryType,_that.bookmarkedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookmarkedPokemonDto implements BookmarkedPokemonDto {
  const _BookmarkedPokemonDto({required this.id, required this.name, required this.spriteUrl, required this.primaryType, required this.bookmarkedAt});
  factory _BookmarkedPokemonDto.fromJson(Map<String, dynamic> json) => _$BookmarkedPokemonDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  String? spriteUrl;
@override final  String primaryType;
@override final  DateTime bookmarkedAt;

/// Create a copy of BookmarkedPokemonDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookmarkedPokemonDtoCopyWith<_BookmarkedPokemonDto> get copyWith => __$BookmarkedPokemonDtoCopyWithImpl<_BookmarkedPokemonDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookmarkedPokemonDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookmarkedPokemonDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.spriteUrl, spriteUrl) || other.spriteUrl == spriteUrl)&&(identical(other.primaryType, primaryType) || other.primaryType == primaryType)&&(identical(other.bookmarkedAt, bookmarkedAt) || other.bookmarkedAt == bookmarkedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,spriteUrl,primaryType,bookmarkedAt);

@override
String toString() {
  return 'BookmarkedPokemonDto(id: $id, name: $name, spriteUrl: $spriteUrl, primaryType: $primaryType, bookmarkedAt: $bookmarkedAt)';
}


}

/// @nodoc
abstract mixin class _$BookmarkedPokemonDtoCopyWith<$Res> implements $BookmarkedPokemonDtoCopyWith<$Res> {
  factory _$BookmarkedPokemonDtoCopyWith(_BookmarkedPokemonDto value, $Res Function(_BookmarkedPokemonDto) _then) = __$BookmarkedPokemonDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? spriteUrl, String primaryType, DateTime bookmarkedAt
});




}
/// @nodoc
class __$BookmarkedPokemonDtoCopyWithImpl<$Res>
    implements _$BookmarkedPokemonDtoCopyWith<$Res> {
  __$BookmarkedPokemonDtoCopyWithImpl(this._self, this._then);

  final _BookmarkedPokemonDto _self;
  final $Res Function(_BookmarkedPokemonDto) _then;

/// Create a copy of BookmarkedPokemonDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? spriteUrl = freezed,Object? primaryType = null,Object? bookmarkedAt = null,}) {
  return _then(_BookmarkedPokemonDto(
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
