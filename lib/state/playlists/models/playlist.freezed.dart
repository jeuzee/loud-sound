// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'playlist.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Playlist {

@JsonKey(name: PlaylistKey.playlistId) PlaylistId get playlistId;@JsonKey(name: PlaylistKey.userId) String get userId;@JsonKey(name: PlaylistKey.coverId) String get coverId;@JsonKey(name: PlaylistKey.playlistName) String get playlistName;@JsonKey(name: PlaylistKey.ownerName) String get ownerName; int get duration;@JsonKey(name: PlaylistKey.playlistType) PlaylistType get playlistType;@JsonKey(name: PlaylistKey.isPrivate) bool get isPrivate;@ServerTimestampConverter()@JsonKey(name: PlaylistKey.createdAt) DateTime? get createdAt;
/// Create a copy of Playlist
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaylistCopyWith<Playlist> get copyWith => _$PlaylistCopyWithImpl<Playlist>(this as Playlist, _$identity);

  /// Serializes this Playlist to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Playlist&&(identical(other.playlistId, playlistId) || other.playlistId == playlistId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.coverId, coverId) || other.coverId == coverId)&&(identical(other.playlistName, playlistName) || other.playlistName == playlistName)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.playlistType, playlistType) || other.playlistType == playlistType)&&(identical(other.isPrivate, isPrivate) || other.isPrivate == isPrivate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,playlistId,userId,coverId,playlistName,ownerName,duration,playlistType,isPrivate,createdAt);

@override
String toString() {
  return 'Playlist(playlistId: $playlistId, userId: $userId, coverId: $coverId, playlistName: $playlistName, ownerName: $ownerName, duration: $duration, playlistType: $playlistType, isPrivate: $isPrivate, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $PlaylistCopyWith<$Res>  {
  factory $PlaylistCopyWith(Playlist value, $Res Function(Playlist) _then) = _$PlaylistCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: PlaylistKey.playlistId) PlaylistId playlistId,@JsonKey(name: PlaylistKey.userId) String userId,@JsonKey(name: PlaylistKey.coverId) String coverId,@JsonKey(name: PlaylistKey.playlistName) String playlistName,@JsonKey(name: PlaylistKey.ownerName) String ownerName, int duration,@JsonKey(name: PlaylistKey.playlistType) PlaylistType playlistType,@JsonKey(name: PlaylistKey.isPrivate) bool isPrivate,@ServerTimestampConverter()@JsonKey(name: PlaylistKey.createdAt) DateTime? createdAt
});




}
/// @nodoc
class _$PlaylistCopyWithImpl<$Res>
    implements $PlaylistCopyWith<$Res> {
  _$PlaylistCopyWithImpl(this._self, this._then);

  final Playlist _self;
  final $Res Function(Playlist) _then;

/// Create a copy of Playlist
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? playlistId = null,Object? userId = null,Object? coverId = null,Object? playlistName = null,Object? ownerName = null,Object? duration = null,Object? playlistType = null,Object? isPrivate = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
playlistId: null == playlistId ? _self.playlistId : playlistId // ignore: cast_nullable_to_non_nullable
as PlaylistId,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,coverId: null == coverId ? _self.coverId : coverId // ignore: cast_nullable_to_non_nullable
as String,playlistName: null == playlistName ? _self.playlistName : playlistName // ignore: cast_nullable_to_non_nullable
as String,ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,playlistType: null == playlistType ? _self.playlistType : playlistType // ignore: cast_nullable_to_non_nullable
as PlaylistType,isPrivate: null == isPrivate ? _self.isPrivate : isPrivate // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Playlist].
extension PlaylistPatterns on Playlist {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Playlist value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Playlist() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Playlist value)  $default,){
final _that = this;
switch (_that) {
case _Playlist():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Playlist value)?  $default,){
final _that = this;
switch (_that) {
case _Playlist() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: PlaylistKey.playlistId)  PlaylistId playlistId, @JsonKey(name: PlaylistKey.userId)  String userId, @JsonKey(name: PlaylistKey.coverId)  String coverId, @JsonKey(name: PlaylistKey.playlistName)  String playlistName, @JsonKey(name: PlaylistKey.ownerName)  String ownerName,  int duration, @JsonKey(name: PlaylistKey.playlistType)  PlaylistType playlistType, @JsonKey(name: PlaylistKey.isPrivate)  bool isPrivate, @ServerTimestampConverter()@JsonKey(name: PlaylistKey.createdAt)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Playlist() when $default != null:
return $default(_that.playlistId,_that.userId,_that.coverId,_that.playlistName,_that.ownerName,_that.duration,_that.playlistType,_that.isPrivate,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: PlaylistKey.playlistId)  PlaylistId playlistId, @JsonKey(name: PlaylistKey.userId)  String userId, @JsonKey(name: PlaylistKey.coverId)  String coverId, @JsonKey(name: PlaylistKey.playlistName)  String playlistName, @JsonKey(name: PlaylistKey.ownerName)  String ownerName,  int duration, @JsonKey(name: PlaylistKey.playlistType)  PlaylistType playlistType, @JsonKey(name: PlaylistKey.isPrivate)  bool isPrivate, @ServerTimestampConverter()@JsonKey(name: PlaylistKey.createdAt)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Playlist():
return $default(_that.playlistId,_that.userId,_that.coverId,_that.playlistName,_that.ownerName,_that.duration,_that.playlistType,_that.isPrivate,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: PlaylistKey.playlistId)  PlaylistId playlistId, @JsonKey(name: PlaylistKey.userId)  String userId, @JsonKey(name: PlaylistKey.coverId)  String coverId, @JsonKey(name: PlaylistKey.playlistName)  String playlistName, @JsonKey(name: PlaylistKey.ownerName)  String ownerName,  int duration, @JsonKey(name: PlaylistKey.playlistType)  PlaylistType playlistType, @JsonKey(name: PlaylistKey.isPrivate)  bool isPrivate, @ServerTimestampConverter()@JsonKey(name: PlaylistKey.createdAt)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Playlist() when $default != null:
return $default(_that.playlistId,_that.userId,_that.coverId,_that.playlistName,_that.ownerName,_that.duration,_that.playlistType,_that.isPrivate,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Playlist extends Playlist {
   _Playlist({@JsonKey(name: PlaylistKey.playlistId) required this.playlistId, @JsonKey(name: PlaylistKey.userId) required this.userId, @JsonKey(name: PlaylistKey.coverId) required this.coverId, @JsonKey(name: PlaylistKey.playlistName) required this.playlistName, @JsonKey(name: PlaylistKey.ownerName) required this.ownerName, required this.duration, @JsonKey(name: PlaylistKey.playlistType) required this.playlistType, @JsonKey(name: PlaylistKey.isPrivate) required this.isPrivate, @ServerTimestampConverter()@JsonKey(name: PlaylistKey.createdAt) required this.createdAt}): super._();
  factory _Playlist.fromJson(Map<String, dynamic> json) => _$PlaylistFromJson(json);

@override@JsonKey(name: PlaylistKey.playlistId) final  PlaylistId playlistId;
@override@JsonKey(name: PlaylistKey.userId) final  String userId;
@override@JsonKey(name: PlaylistKey.coverId) final  String coverId;
@override@JsonKey(name: PlaylistKey.playlistName) final  String playlistName;
@override@JsonKey(name: PlaylistKey.ownerName) final  String ownerName;
@override final  int duration;
@override@JsonKey(name: PlaylistKey.playlistType) final  PlaylistType playlistType;
@override@JsonKey(name: PlaylistKey.isPrivate) final  bool isPrivate;
@override@ServerTimestampConverter()@JsonKey(name: PlaylistKey.createdAt) final  DateTime? createdAt;

/// Create a copy of Playlist
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaylistCopyWith<_Playlist> get copyWith => __$PlaylistCopyWithImpl<_Playlist>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaylistToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Playlist&&(identical(other.playlistId, playlistId) || other.playlistId == playlistId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.coverId, coverId) || other.coverId == coverId)&&(identical(other.playlistName, playlistName) || other.playlistName == playlistName)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.playlistType, playlistType) || other.playlistType == playlistType)&&(identical(other.isPrivate, isPrivate) || other.isPrivate == isPrivate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,playlistId,userId,coverId,playlistName,ownerName,duration,playlistType,isPrivate,createdAt);

@override
String toString() {
  return 'Playlist(playlistId: $playlistId, userId: $userId, coverId: $coverId, playlistName: $playlistName, ownerName: $ownerName, duration: $duration, playlistType: $playlistType, isPrivate: $isPrivate, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PlaylistCopyWith<$Res> implements $PlaylistCopyWith<$Res> {
  factory _$PlaylistCopyWith(_Playlist value, $Res Function(_Playlist) _then) = __$PlaylistCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: PlaylistKey.playlistId) PlaylistId playlistId,@JsonKey(name: PlaylistKey.userId) String userId,@JsonKey(name: PlaylistKey.coverId) String coverId,@JsonKey(name: PlaylistKey.playlistName) String playlistName,@JsonKey(name: PlaylistKey.ownerName) String ownerName, int duration,@JsonKey(name: PlaylistKey.playlistType) PlaylistType playlistType,@JsonKey(name: PlaylistKey.isPrivate) bool isPrivate,@ServerTimestampConverter()@JsonKey(name: PlaylistKey.createdAt) DateTime? createdAt
});




}
/// @nodoc
class __$PlaylistCopyWithImpl<$Res>
    implements _$PlaylistCopyWith<$Res> {
  __$PlaylistCopyWithImpl(this._self, this._then);

  final _Playlist _self;
  final $Res Function(_Playlist) _then;

/// Create a copy of Playlist
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? playlistId = null,Object? userId = null,Object? coverId = null,Object? playlistName = null,Object? ownerName = null,Object? duration = null,Object? playlistType = null,Object? isPrivate = null,Object? createdAt = freezed,}) {
  return _then(_Playlist(
playlistId: null == playlistId ? _self.playlistId : playlistId // ignore: cast_nullable_to_non_nullable
as PlaylistId,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,coverId: null == coverId ? _self.coverId : coverId // ignore: cast_nullable_to_non_nullable
as String,playlistName: null == playlistName ? _self.playlistName : playlistName // ignore: cast_nullable_to_non_nullable
as String,ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,playlistType: null == playlistType ? _self.playlistType : playlistType // ignore: cast_nullable_to_non_nullable
as PlaylistType,isPrivate: null == isPrivate ? _self.isPrivate : isPrivate // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
