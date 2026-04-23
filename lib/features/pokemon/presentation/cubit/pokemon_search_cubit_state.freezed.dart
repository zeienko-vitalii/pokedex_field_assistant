// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_search_cubit_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PokemonSearchCubitState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonSearchCubitState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PokemonSearchCubitState()';
}


}

/// @nodoc
class $PokemonSearchCubitStateCopyWith<$Res>  {
$PokemonSearchCubitStateCopyWith(PokemonSearchCubitState _, $Res Function(PokemonSearchCubitState) __);
}


/// Adds pattern-matching-related methods to [PokemonSearchCubitState].
extension PokemonSearchCubitStatePatterns on PokemonSearchCubitState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _PokemonSearchCubitState value)?  initial,TResult Function( _PokemonSearchCubitStateLoading value)?  loading,TResult Function( _PokemonSearchCubitStateEmpty value)?  empty,TResult Function( _PokemonSearchCubitStateFailure value)?  failure,TResult Function( _PokemonSearchCubitStateSuccess value)?  success,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonSearchCubitState() when initial != null:
return initial(_that);case _PokemonSearchCubitStateLoading() when loading != null:
return loading(_that);case _PokemonSearchCubitStateEmpty() when empty != null:
return empty(_that);case _PokemonSearchCubitStateFailure() when failure != null:
return failure(_that);case _PokemonSearchCubitStateSuccess() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _PokemonSearchCubitState value)  initial,required TResult Function( _PokemonSearchCubitStateLoading value)  loading,required TResult Function( _PokemonSearchCubitStateEmpty value)  empty,required TResult Function( _PokemonSearchCubitStateFailure value)  failure,required TResult Function( _PokemonSearchCubitStateSuccess value)  success,}){
final _that = this;
switch (_that) {
case _PokemonSearchCubitState():
return initial(_that);case _PokemonSearchCubitStateLoading():
return loading(_that);case _PokemonSearchCubitStateEmpty():
return empty(_that);case _PokemonSearchCubitStateFailure():
return failure(_that);case _PokemonSearchCubitStateSuccess():
return success(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _PokemonSearchCubitState value)?  initial,TResult? Function( _PokemonSearchCubitStateLoading value)?  loading,TResult? Function( _PokemonSearchCubitStateEmpty value)?  empty,TResult? Function( _PokemonSearchCubitStateFailure value)?  failure,TResult? Function( _PokemonSearchCubitStateSuccess value)?  success,}){
final _that = this;
switch (_that) {
case _PokemonSearchCubitState() when initial != null:
return initial(_that);case _PokemonSearchCubitStateLoading() when loading != null:
return loading(_that);case _PokemonSearchCubitStateEmpty() when empty != null:
return empty(_that);case _PokemonSearchCubitStateFailure() when failure != null:
return failure(_that);case _PokemonSearchCubitStateSuccess() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  empty,TResult Function( String message)?  failure,TResult Function( String query,  List<PokemonListItem> results,  WeatherRecommendation? recommendation)?  success,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonSearchCubitState() when initial != null:
return initial();case _PokemonSearchCubitStateLoading() when loading != null:
return loading();case _PokemonSearchCubitStateEmpty() when empty != null:
return empty();case _PokemonSearchCubitStateFailure() when failure != null:
return failure(_that.message);case _PokemonSearchCubitStateSuccess() when success != null:
return success(_that.query,_that.results,_that.recommendation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  empty,required TResult Function( String message)  failure,required TResult Function( String query,  List<PokemonListItem> results,  WeatherRecommendation? recommendation)  success,}) {final _that = this;
switch (_that) {
case _PokemonSearchCubitState():
return initial();case _PokemonSearchCubitStateLoading():
return loading();case _PokemonSearchCubitStateEmpty():
return empty();case _PokemonSearchCubitStateFailure():
return failure(_that.message);case _PokemonSearchCubitStateSuccess():
return success(_that.query,_that.results,_that.recommendation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  empty,TResult? Function( String message)?  failure,TResult? Function( String query,  List<PokemonListItem> results,  WeatherRecommendation? recommendation)?  success,}) {final _that = this;
switch (_that) {
case _PokemonSearchCubitState() when initial != null:
return initial();case _PokemonSearchCubitStateLoading() when loading != null:
return loading();case _PokemonSearchCubitStateEmpty() when empty != null:
return empty();case _PokemonSearchCubitStateFailure() when failure != null:
return failure(_that.message);case _PokemonSearchCubitStateSuccess() when success != null:
return success(_that.query,_that.results,_that.recommendation);case _:
  return null;

}
}

}

/// @nodoc


class _PokemonSearchCubitState implements PokemonSearchCubitState {
  const _PokemonSearchCubitState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonSearchCubitState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PokemonSearchCubitState.initial()';
}


}




/// @nodoc


class _PokemonSearchCubitStateLoading implements PokemonSearchCubitState {
  const _PokemonSearchCubitStateLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonSearchCubitStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PokemonSearchCubitState.loading()';
}


}




/// @nodoc


class _PokemonSearchCubitStateEmpty implements PokemonSearchCubitState {
  const _PokemonSearchCubitStateEmpty();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonSearchCubitStateEmpty);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PokemonSearchCubitState.empty()';
}


}




/// @nodoc


class _PokemonSearchCubitStateFailure implements PokemonSearchCubitState {
  const _PokemonSearchCubitStateFailure({required this.message});
  

 final  String message;

/// Create a copy of PokemonSearchCubitState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonSearchCubitStateFailureCopyWith<_PokemonSearchCubitStateFailure> get copyWith => __$PokemonSearchCubitStateFailureCopyWithImpl<_PokemonSearchCubitStateFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonSearchCubitStateFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'PokemonSearchCubitState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class _$PokemonSearchCubitStateFailureCopyWith<$Res> implements $PokemonSearchCubitStateCopyWith<$Res> {
  factory _$PokemonSearchCubitStateFailureCopyWith(_PokemonSearchCubitStateFailure value, $Res Function(_PokemonSearchCubitStateFailure) _then) = __$PokemonSearchCubitStateFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$PokemonSearchCubitStateFailureCopyWithImpl<$Res>
    implements _$PokemonSearchCubitStateFailureCopyWith<$Res> {
  __$PokemonSearchCubitStateFailureCopyWithImpl(this._self, this._then);

  final _PokemonSearchCubitStateFailure _self;
  final $Res Function(_PokemonSearchCubitStateFailure) _then;

/// Create a copy of PokemonSearchCubitState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_PokemonSearchCubitStateFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _PokemonSearchCubitStateSuccess implements PokemonSearchCubitState {
  const _PokemonSearchCubitStateSuccess({required this.query, required final  List<PokemonListItem> results, this.recommendation}): _results = results;
  

 final  String query;
 final  List<PokemonListItem> _results;
 List<PokemonListItem> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}

 final  WeatherRecommendation? recommendation;

/// Create a copy of PokemonSearchCubitState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonSearchCubitStateSuccessCopyWith<_PokemonSearchCubitStateSuccess> get copyWith => __$PokemonSearchCubitStateSuccessCopyWithImpl<_PokemonSearchCubitStateSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonSearchCubitStateSuccess&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other._results, _results)&&(identical(other.recommendation, recommendation) || other.recommendation == recommendation));
}


@override
int get hashCode => Object.hash(runtimeType,query,const DeepCollectionEquality().hash(_results),recommendation);

@override
String toString() {
  return 'PokemonSearchCubitState.success(query: $query, results: $results, recommendation: $recommendation)';
}


}

/// @nodoc
abstract mixin class _$PokemonSearchCubitStateSuccessCopyWith<$Res> implements $PokemonSearchCubitStateCopyWith<$Res> {
  factory _$PokemonSearchCubitStateSuccessCopyWith(_PokemonSearchCubitStateSuccess value, $Res Function(_PokemonSearchCubitStateSuccess) _then) = __$PokemonSearchCubitStateSuccessCopyWithImpl;
@useResult
$Res call({
 String query, List<PokemonListItem> results, WeatherRecommendation? recommendation
});


$WeatherRecommendationCopyWith<$Res>? get recommendation;

}
/// @nodoc
class __$PokemonSearchCubitStateSuccessCopyWithImpl<$Res>
    implements _$PokemonSearchCubitStateSuccessCopyWith<$Res> {
  __$PokemonSearchCubitStateSuccessCopyWithImpl(this._self, this._then);

  final _PokemonSearchCubitStateSuccess _self;
  final $Res Function(_PokemonSearchCubitStateSuccess) _then;

/// Create a copy of PokemonSearchCubitState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,Object? results = null,Object? recommendation = freezed,}) {
  return _then(_PokemonSearchCubitStateSuccess(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<PokemonListItem>,recommendation: freezed == recommendation ? _self.recommendation : recommendation // ignore: cast_nullable_to_non_nullable
as WeatherRecommendation?,
  ));
}

/// Create a copy of PokemonSearchCubitState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WeatherRecommendationCopyWith<$Res>? get recommendation {
    if (_self.recommendation == null) {
    return null;
  }

  return $WeatherRecommendationCopyWith<$Res>(_self.recommendation!, (value) {
    return _then(_self.copyWith(recommendation: value));
  });
}
}

// dart format on
