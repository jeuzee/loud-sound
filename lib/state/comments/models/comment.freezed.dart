// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Comment {

@JsonKey(name: CommentKey.commentId) CommentId get commentId; String get comment;@JsonKey(name: CommentKey.createdAt)@ServerTimestampConverter() DateTime? get createdAt;@JsonKey(name: CommentKey.userId) UserId get fromUserId;@JsonKey(name: CommentKey.trackId) TrackId get onTrackId;
/// Create a copy of Comment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommentCopyWith<Comment> get copyWith => _$CommentCopyWithImpl<Comment>(this as Comment, _$identity);

  /// Serializes this Comment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Comment&&(identical(other.commentId, commentId) || other.commentId == commentId)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.fromUserId, fromUserId) || other.fromUserId == fromUserId)&&(identical(other.onTrackId, onTrackId) || other.onTrackId == onTrackId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,commentId,comment,createdAt,fromUserId,onTrackId);

@override
String toString() {
  return 'Comment(commentId: $commentId, comment: $comment, createdAt: $createdAt, fromUserId: $fromUserId, onTrackId: $onTrackId)';
}


}

/// @nodoc
abstract mixin class $CommentCopyWith<$Res>  {
  factory $CommentCopyWith(Comment value, $Res Function(Comment) _then) = _$CommentCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: CommentKey.commentId) CommentId commentId, String comment,@JsonKey(name: CommentKey.createdAt)@ServerTimestampConverter() DateTime? createdAt,@JsonKey(name: CommentKey.userId) UserId fromUserId,@JsonKey(name: CommentKey.trackId) TrackId onTrackId
});




}
/// @nodoc
class _$CommentCopyWithImpl<$Res>
    implements $CommentCopyWith<$Res> {
  _$CommentCopyWithImpl(this._self, this._then);

  final Comment _self;
  final $Res Function(Comment) _then;

/// Create a copy of Comment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? commentId = null,Object? comment = null,Object? createdAt = freezed,Object? fromUserId = null,Object? onTrackId = null,}) {
  return _then(_self.copyWith(
commentId: null == commentId ? _self.commentId : commentId // ignore: cast_nullable_to_non_nullable
as CommentId,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,fromUserId: null == fromUserId ? _self.fromUserId : fromUserId // ignore: cast_nullable_to_non_nullable
as UserId,onTrackId: null == onTrackId ? _self.onTrackId : onTrackId // ignore: cast_nullable_to_non_nullable
as TrackId,
  ));
}

}


/// Adds pattern-matching-related methods to [Comment].
extension CommentPatterns on Comment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Comment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Comment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Comment value)  $default,){
final _that = this;
switch (_that) {
case _Comment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Comment value)?  $default,){
final _that = this;
switch (_that) {
case _Comment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: CommentKey.commentId)  CommentId commentId,  String comment, @JsonKey(name: CommentKey.createdAt)@ServerTimestampConverter()  DateTime? createdAt, @JsonKey(name: CommentKey.userId)  UserId fromUserId, @JsonKey(name: CommentKey.trackId)  TrackId onTrackId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Comment() when $default != null:
return $default(_that.commentId,_that.comment,_that.createdAt,_that.fromUserId,_that.onTrackId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: CommentKey.commentId)  CommentId commentId,  String comment, @JsonKey(name: CommentKey.createdAt)@ServerTimestampConverter()  DateTime? createdAt, @JsonKey(name: CommentKey.userId)  UserId fromUserId, @JsonKey(name: CommentKey.trackId)  TrackId onTrackId)  $default,) {final _that = this;
switch (_that) {
case _Comment():
return $default(_that.commentId,_that.comment,_that.createdAt,_that.fromUserId,_that.onTrackId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: CommentKey.commentId)  CommentId commentId,  String comment, @JsonKey(name: CommentKey.createdAt)@ServerTimestampConverter()  DateTime? createdAt, @JsonKey(name: CommentKey.userId)  UserId fromUserId, @JsonKey(name: CommentKey.trackId)  TrackId onTrackId)?  $default,) {final _that = this;
switch (_that) {
case _Comment() when $default != null:
return $default(_that.commentId,_that.comment,_that.createdAt,_that.fromUserId,_that.onTrackId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Comment implements Comment {
  const _Comment({@JsonKey(name: CommentKey.commentId) required this.commentId, required this.comment, @JsonKey(name: CommentKey.createdAt)@ServerTimestampConverter() this.createdAt, @JsonKey(name: CommentKey.userId) required this.fromUserId, @JsonKey(name: CommentKey.trackId) required this.onTrackId});
  factory _Comment.fromJson(Map<String, dynamic> json) => _$CommentFromJson(json);

@override@JsonKey(name: CommentKey.commentId) final  CommentId commentId;
@override final  String comment;
@override@JsonKey(name: CommentKey.createdAt)@ServerTimestampConverter() final  DateTime? createdAt;
@override@JsonKey(name: CommentKey.userId) final  UserId fromUserId;
@override@JsonKey(name: CommentKey.trackId) final  TrackId onTrackId;

/// Create a copy of Comment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommentCopyWith<_Comment> get copyWith => __$CommentCopyWithImpl<_Comment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Comment&&(identical(other.commentId, commentId) || other.commentId == commentId)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.fromUserId, fromUserId) || other.fromUserId == fromUserId)&&(identical(other.onTrackId, onTrackId) || other.onTrackId == onTrackId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,commentId,comment,createdAt,fromUserId,onTrackId);

@override
String toString() {
  return 'Comment(commentId: $commentId, comment: $comment, createdAt: $createdAt, fromUserId: $fromUserId, onTrackId: $onTrackId)';
}


}

/// @nodoc
abstract mixin class _$CommentCopyWith<$Res> implements $CommentCopyWith<$Res> {
  factory _$CommentCopyWith(_Comment value, $Res Function(_Comment) _then) = __$CommentCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: CommentKey.commentId) CommentId commentId, String comment,@JsonKey(name: CommentKey.createdAt)@ServerTimestampConverter() DateTime? createdAt,@JsonKey(name: CommentKey.userId) UserId fromUserId,@JsonKey(name: CommentKey.trackId) TrackId onTrackId
});




}
/// @nodoc
class __$CommentCopyWithImpl<$Res>
    implements _$CommentCopyWith<$Res> {
  __$CommentCopyWithImpl(this._self, this._then);

  final _Comment _self;
  final $Res Function(_Comment) _then;

/// Create a copy of Comment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? commentId = null,Object? comment = null,Object? createdAt = freezed,Object? fromUserId = null,Object? onTrackId = null,}) {
  return _then(_Comment(
commentId: null == commentId ? _self.commentId : commentId // ignore: cast_nullable_to_non_nullable
as CommentId,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,fromUserId: null == fromUserId ? _self.fromUserId : fromUserId // ignore: cast_nullable_to_non_nullable
as UserId,onTrackId: null == onTrackId ? _self.onTrackId : onTrackId // ignore: cast_nullable_to_non_nullable
as TrackId,
  ));
}


}

// dart format on
