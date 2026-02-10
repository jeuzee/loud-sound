// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'like_dislike_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LikeDislikeRequest<T> {

 T get item; UserId get likedBy;
/// Create a copy of LikeDislikeRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LikeDislikeRequestCopyWith<T, LikeDislikeRequest<T>> get copyWith => _$LikeDislikeRequestCopyWithImpl<T, LikeDislikeRequest<T>>(this as LikeDislikeRequest<T>, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LikeDislikeRequest<T>&&const DeepCollectionEquality().equals(other.item, item)&&(identical(other.likedBy, likedBy) || other.likedBy == likedBy));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(item),likedBy);

@override
String toString() {
  return 'LikeDislikeRequest<$T>(item: $item, likedBy: $likedBy)';
}


}

/// @nodoc
abstract mixin class $LikeDislikeRequestCopyWith<T,$Res>  {
  factory $LikeDislikeRequestCopyWith(LikeDislikeRequest<T> value, $Res Function(LikeDislikeRequest<T>) _then) = _$LikeDislikeRequestCopyWithImpl;
@useResult
$Res call({
 T item, UserId likedBy
});




}
/// @nodoc
class _$LikeDislikeRequestCopyWithImpl<T,$Res>
    implements $LikeDislikeRequestCopyWith<T, $Res> {
  _$LikeDislikeRequestCopyWithImpl(this._self, this._then);

  final LikeDislikeRequest<T> _self;
  final $Res Function(LikeDislikeRequest<T>) _then;

/// Create a copy of LikeDislikeRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = freezed,Object? likedBy = null,}) {
  return _then(_self.copyWith(
item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as T,likedBy: null == likedBy ? _self.likedBy : likedBy // ignore: cast_nullable_to_non_nullable
as UserId,
  ));
}

}


/// Adds pattern-matching-related methods to [LikeDislikeRequest].
extension LikeDislikeRequestPatterns<T> on LikeDislikeRequest<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LikeDislikeRequest<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LikeDislikeRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LikeDislikeRequest<T> value)  $default,){
final _that = this;
switch (_that) {
case _LikeDislikeRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LikeDislikeRequest<T> value)?  $default,){
final _that = this;
switch (_that) {
case _LikeDislikeRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( T item,  UserId likedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LikeDislikeRequest() when $default != null:
return $default(_that.item,_that.likedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( T item,  UserId likedBy)  $default,) {final _that = this;
switch (_that) {
case _LikeDislikeRequest():
return $default(_that.item,_that.likedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( T item,  UserId likedBy)?  $default,) {final _that = this;
switch (_that) {
case _LikeDislikeRequest() when $default != null:
return $default(_that.item,_that.likedBy);case _:
  return null;

}
}

}

/// @nodoc


class _LikeDislikeRequest<T> implements LikeDislikeRequest<T> {
  const _LikeDislikeRequest({required this.item, required this.likedBy});
  

@override final  T item;
@override final  UserId likedBy;

/// Create a copy of LikeDislikeRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LikeDislikeRequestCopyWith<T, _LikeDislikeRequest<T>> get copyWith => __$LikeDislikeRequestCopyWithImpl<T, _LikeDislikeRequest<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LikeDislikeRequest<T>&&const DeepCollectionEquality().equals(other.item, item)&&(identical(other.likedBy, likedBy) || other.likedBy == likedBy));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(item),likedBy);

@override
String toString() {
  return 'LikeDislikeRequest<$T>(item: $item, likedBy: $likedBy)';
}


}

/// @nodoc
abstract mixin class _$LikeDislikeRequestCopyWith<T,$Res> implements $LikeDislikeRequestCopyWith<T, $Res> {
  factory _$LikeDislikeRequestCopyWith(_LikeDislikeRequest<T> value, $Res Function(_LikeDislikeRequest<T>) _then) = __$LikeDislikeRequestCopyWithImpl;
@override @useResult
$Res call({
 T item, UserId likedBy
});




}
/// @nodoc
class __$LikeDislikeRequestCopyWithImpl<T,$Res>
    implements _$LikeDislikeRequestCopyWith<T, $Res> {
  __$LikeDislikeRequestCopyWithImpl(this._self, this._then);

  final _LikeDislikeRequest<T> _self;
  final $Res Function(_LikeDislikeRequest<T>) _then;

/// Create a copy of LikeDislikeRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = freezed,Object? likedBy = null,}) {
  return _then(_LikeDislikeRequest<T>(
item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as T,likedBy: null == likedBy ? _self.likedBy : likedBy // ignore: cast_nullable_to_non_nullable
as UserId,
  ));
}


}

// dart format on
