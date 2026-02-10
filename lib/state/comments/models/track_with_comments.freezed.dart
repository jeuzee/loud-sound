// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'track_with_comments.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrackWithComments {

 Track get track; Iterable<Comment> get comments;
/// Create a copy of TrackWithComments
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackWithCommentsCopyWith<TrackWithComments> get copyWith => _$TrackWithCommentsCopyWithImpl<TrackWithComments>(this as TrackWithComments, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackWithComments&&(identical(other.track, track) || other.track == track)&&const DeepCollectionEquality().equals(other.comments, comments));
}


@override
int get hashCode => Object.hash(runtimeType,track,const DeepCollectionEquality().hash(comments));

@override
String toString() {
  return 'TrackWithComments(track: $track, comments: $comments)';
}


}

/// @nodoc
abstract mixin class $TrackWithCommentsCopyWith<$Res>  {
  factory $TrackWithCommentsCopyWith(TrackWithComments value, $Res Function(TrackWithComments) _then) = _$TrackWithCommentsCopyWithImpl;
@useResult
$Res call({
 Track track, Iterable<Comment> comments
});


$TrackCopyWith<$Res> get track;

}
/// @nodoc
class _$TrackWithCommentsCopyWithImpl<$Res>
    implements $TrackWithCommentsCopyWith<$Res> {
  _$TrackWithCommentsCopyWithImpl(this._self, this._then);

  final TrackWithComments _self;
  final $Res Function(TrackWithComments) _then;

/// Create a copy of TrackWithComments
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? track = null,Object? comments = null,}) {
  return _then(_self.copyWith(
track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as Track,comments: null == comments ? _self.comments : comments // ignore: cast_nullable_to_non_nullable
as Iterable<Comment>,
  ));
}
/// Create a copy of TrackWithComments
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackCopyWith<$Res> get track {
  
  return $TrackCopyWith<$Res>(_self.track, (value) {
    return _then(_self.copyWith(track: value));
  });
}
}


/// Adds pattern-matching-related methods to [TrackWithComments].
extension TrackWithCommentsPatterns on TrackWithComments {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackWithComments value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackWithComments() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackWithComments value)  $default,){
final _that = this;
switch (_that) {
case _TrackWithComments():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackWithComments value)?  $default,){
final _that = this;
switch (_that) {
case _TrackWithComments() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Track track,  Iterable<Comment> comments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackWithComments() when $default != null:
return $default(_that.track,_that.comments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Track track,  Iterable<Comment> comments)  $default,) {final _that = this;
switch (_that) {
case _TrackWithComments():
return $default(_that.track,_that.comments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Track track,  Iterable<Comment> comments)?  $default,) {final _that = this;
switch (_that) {
case _TrackWithComments() when $default != null:
return $default(_that.track,_that.comments);case _:
  return null;

}
}

}

/// @nodoc


class _TrackWithComments implements TrackWithComments {
  const _TrackWithComments({required this.track, required this.comments});
  

@override final  Track track;
@override final  Iterable<Comment> comments;

/// Create a copy of TrackWithComments
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackWithCommentsCopyWith<_TrackWithComments> get copyWith => __$TrackWithCommentsCopyWithImpl<_TrackWithComments>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackWithComments&&(identical(other.track, track) || other.track == track)&&const DeepCollectionEquality().equals(other.comments, comments));
}


@override
int get hashCode => Object.hash(runtimeType,track,const DeepCollectionEquality().hash(comments));

@override
String toString() {
  return 'TrackWithComments(track: $track, comments: $comments)';
}


}

/// @nodoc
abstract mixin class _$TrackWithCommentsCopyWith<$Res> implements $TrackWithCommentsCopyWith<$Res> {
  factory _$TrackWithCommentsCopyWith(_TrackWithComments value, $Res Function(_TrackWithComments) _then) = __$TrackWithCommentsCopyWithImpl;
@override @useResult
$Res call({
 Track track, Iterable<Comment> comments
});


@override $TrackCopyWith<$Res> get track;

}
/// @nodoc
class __$TrackWithCommentsCopyWithImpl<$Res>
    implements _$TrackWithCommentsCopyWith<$Res> {
  __$TrackWithCommentsCopyWithImpl(this._self, this._then);

  final _TrackWithComments _self;
  final $Res Function(_TrackWithComments) _then;

/// Create a copy of TrackWithComments
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? track = null,Object? comments = null,}) {
  return _then(_TrackWithComments(
track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as Track,comments: null == comments ? _self.comments : comments // ignore: cast_nullable_to_non_nullable
as Iterable<Comment>,
  ));
}

/// Create a copy of TrackWithComments
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackCopyWith<$Res> get track {
  
  return $TrackCopyWith<$Res>(_self.track, (value) {
    return _then(_self.copyWith(track: value));
  });
}
}

// dart format on
