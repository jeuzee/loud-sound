// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'like.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Like {

@JsonKey(name: FirebaseFieldName.trackId) TrackId? get trackId;@JsonKey(name: FirebaseFieldName.albumId) AlbumId? get albumId;@JsonKey(name: FirebaseFieldName.playlistId) PlaylistId? get playlistId;@JsonKey(name: FirebaseFieldName.userId) UserId get likedBy;@JsonKey(name: FirebaseFieldName.date) DateTime get date;
/// Create a copy of Like
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LikeCopyWith<Like> get copyWith => _$LikeCopyWithImpl<Like>(this as Like, _$identity);

  /// Serializes this Like to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Like&&(identical(other.trackId, trackId) || other.trackId == trackId)&&(identical(other.albumId, albumId) || other.albumId == albumId)&&(identical(other.playlistId, playlistId) || other.playlistId == playlistId)&&(identical(other.likedBy, likedBy) || other.likedBy == likedBy)&&(identical(other.date, date) || other.date == date));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,trackId,albumId,playlistId,likedBy,date);

@override
String toString() {
  return 'Like(trackId: $trackId, albumId: $albumId, playlistId: $playlistId, likedBy: $likedBy, date: $date)';
}


}

/// @nodoc
abstract mixin class $LikeCopyWith<$Res>  {
  factory $LikeCopyWith(Like value, $Res Function(Like) _then) = _$LikeCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: FirebaseFieldName.trackId) TrackId? trackId,@JsonKey(name: FirebaseFieldName.albumId) AlbumId? albumId,@JsonKey(name: FirebaseFieldName.playlistId) PlaylistId? playlistId,@JsonKey(name: FirebaseFieldName.userId) UserId likedBy,@JsonKey(name: FirebaseFieldName.date) DateTime date
});




}
/// @nodoc
class _$LikeCopyWithImpl<$Res>
    implements $LikeCopyWith<$Res> {
  _$LikeCopyWithImpl(this._self, this._then);

  final Like _self;
  final $Res Function(Like) _then;

/// Create a copy of Like
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? trackId = freezed,Object? albumId = freezed,Object? playlistId = freezed,Object? likedBy = null,Object? date = null,}) {
  return _then(_self.copyWith(
trackId: freezed == trackId ? _self.trackId : trackId // ignore: cast_nullable_to_non_nullable
as TrackId?,albumId: freezed == albumId ? _self.albumId : albumId // ignore: cast_nullable_to_non_nullable
as AlbumId?,playlistId: freezed == playlistId ? _self.playlistId : playlistId // ignore: cast_nullable_to_non_nullable
as PlaylistId?,likedBy: null == likedBy ? _self.likedBy : likedBy // ignore: cast_nullable_to_non_nullable
as UserId,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Like].
extension LikePatterns on Like {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Like value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Like() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Like value)  $default,){
final _that = this;
switch (_that) {
case _Like():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Like value)?  $default,){
final _that = this;
switch (_that) {
case _Like() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: FirebaseFieldName.trackId)  TrackId? trackId, @JsonKey(name: FirebaseFieldName.albumId)  AlbumId? albumId, @JsonKey(name: FirebaseFieldName.playlistId)  PlaylistId? playlistId, @JsonKey(name: FirebaseFieldName.userId)  UserId likedBy, @JsonKey(name: FirebaseFieldName.date)  DateTime date)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Like() when $default != null:
return $default(_that.trackId,_that.albumId,_that.playlistId,_that.likedBy,_that.date);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: FirebaseFieldName.trackId)  TrackId? trackId, @JsonKey(name: FirebaseFieldName.albumId)  AlbumId? albumId, @JsonKey(name: FirebaseFieldName.playlistId)  PlaylistId? playlistId, @JsonKey(name: FirebaseFieldName.userId)  UserId likedBy, @JsonKey(name: FirebaseFieldName.date)  DateTime date)  $default,) {final _that = this;
switch (_that) {
case _Like():
return $default(_that.trackId,_that.albumId,_that.playlistId,_that.likedBy,_that.date);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: FirebaseFieldName.trackId)  TrackId? trackId, @JsonKey(name: FirebaseFieldName.albumId)  AlbumId? albumId, @JsonKey(name: FirebaseFieldName.playlistId)  PlaylistId? playlistId, @JsonKey(name: FirebaseFieldName.userId)  UserId likedBy, @JsonKey(name: FirebaseFieldName.date)  DateTime date)?  $default,) {final _that = this;
switch (_that) {
case _Like() when $default != null:
return $default(_that.trackId,_that.albumId,_that.playlistId,_that.likedBy,_that.date);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Like implements Like {
  const _Like({@JsonKey(name: FirebaseFieldName.trackId) this.trackId, @JsonKey(name: FirebaseFieldName.albumId) this.albumId, @JsonKey(name: FirebaseFieldName.playlistId) this.playlistId, @JsonKey(name: FirebaseFieldName.userId) required this.likedBy, @JsonKey(name: FirebaseFieldName.date) required this.date});
  factory _Like.fromJson(Map<String, dynamic> json) => _$LikeFromJson(json);

@override@JsonKey(name: FirebaseFieldName.trackId) final  TrackId? trackId;
@override@JsonKey(name: FirebaseFieldName.albumId) final  AlbumId? albumId;
@override@JsonKey(name: FirebaseFieldName.playlistId) final  PlaylistId? playlistId;
@override@JsonKey(name: FirebaseFieldName.userId) final  UserId likedBy;
@override@JsonKey(name: FirebaseFieldName.date) final  DateTime date;

/// Create a copy of Like
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LikeCopyWith<_Like> get copyWith => __$LikeCopyWithImpl<_Like>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LikeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Like&&(identical(other.trackId, trackId) || other.trackId == trackId)&&(identical(other.albumId, albumId) || other.albumId == albumId)&&(identical(other.playlistId, playlistId) || other.playlistId == playlistId)&&(identical(other.likedBy, likedBy) || other.likedBy == likedBy)&&(identical(other.date, date) || other.date == date));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,trackId,albumId,playlistId,likedBy,date);

@override
String toString() {
  return 'Like(trackId: $trackId, albumId: $albumId, playlistId: $playlistId, likedBy: $likedBy, date: $date)';
}


}

/// @nodoc
abstract mixin class _$LikeCopyWith<$Res> implements $LikeCopyWith<$Res> {
  factory _$LikeCopyWith(_Like value, $Res Function(_Like) _then) = __$LikeCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: FirebaseFieldName.trackId) TrackId? trackId,@JsonKey(name: FirebaseFieldName.albumId) AlbumId? albumId,@JsonKey(name: FirebaseFieldName.playlistId) PlaylistId? playlistId,@JsonKey(name: FirebaseFieldName.userId) UserId likedBy,@JsonKey(name: FirebaseFieldName.date) DateTime date
});




}
/// @nodoc
class __$LikeCopyWithImpl<$Res>
    implements _$LikeCopyWith<$Res> {
  __$LikeCopyWithImpl(this._self, this._then);

  final _Like _self;
  final $Res Function(_Like) _then;

/// Create a copy of Like
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? trackId = freezed,Object? albumId = freezed,Object? playlistId = freezed,Object? likedBy = null,Object? date = null,}) {
  return _then(_Like(
trackId: freezed == trackId ? _self.trackId : trackId // ignore: cast_nullable_to_non_nullable
as TrackId?,albumId: freezed == albumId ? _self.albumId : albumId // ignore: cast_nullable_to_non_nullable
as AlbumId?,playlistId: freezed == playlistId ? _self.playlistId : playlistId // ignore: cast_nullable_to_non_nullable
as PlaylistId?,likedBy: null == likedBy ? _self.likedBy : likedBy // ignore: cast_nullable_to_non_nullable
as UserId,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
