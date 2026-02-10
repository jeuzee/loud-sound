// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'album.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Album {

@JsonKey(name: AlbumKey.albumId) AlbumId get albumId;@JsonKey(name: AlbumKey.userId) String get userId;@JsonKey(name: AlbumKey.coverId) String get coverId;@JsonKey(name: AlbumKey.albumName) String get albumName;@JsonKey(name: AlbumKey.ownerName) String get ownerName; int get duration;@ServerTimestampConverter()@JsonKey(name: AlbumKey.createdAt) DateTime? get createdAt;
/// Create a copy of Album
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlbumCopyWith<Album> get copyWith => _$AlbumCopyWithImpl<Album>(this as Album, _$identity);

  /// Serializes this Album to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Album&&(identical(other.albumId, albumId) || other.albumId == albumId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.coverId, coverId) || other.coverId == coverId)&&(identical(other.albumName, albumName) || other.albumName == albumName)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,albumId,userId,coverId,albumName,ownerName,duration,createdAt);

@override
String toString() {
  return 'Album(albumId: $albumId, userId: $userId, coverId: $coverId, albumName: $albumName, ownerName: $ownerName, duration: $duration, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $AlbumCopyWith<$Res>  {
  factory $AlbumCopyWith(Album value, $Res Function(Album) _then) = _$AlbumCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: AlbumKey.albumId) AlbumId albumId,@JsonKey(name: AlbumKey.userId) String userId,@JsonKey(name: AlbumKey.coverId) String coverId,@JsonKey(name: AlbumKey.albumName) String albumName,@JsonKey(name: AlbumKey.ownerName) String ownerName, int duration,@ServerTimestampConverter()@JsonKey(name: AlbumKey.createdAt) DateTime? createdAt
});




}
/// @nodoc
class _$AlbumCopyWithImpl<$Res>
    implements $AlbumCopyWith<$Res> {
  _$AlbumCopyWithImpl(this._self, this._then);

  final Album _self;
  final $Res Function(Album) _then;

/// Create a copy of Album
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? albumId = null,Object? userId = null,Object? coverId = null,Object? albumName = null,Object? ownerName = null,Object? duration = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
albumId: null == albumId ? _self.albumId : albumId // ignore: cast_nullable_to_non_nullable
as AlbumId,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,coverId: null == coverId ? _self.coverId : coverId // ignore: cast_nullable_to_non_nullable
as String,albumName: null == albumName ? _self.albumName : albumName // ignore: cast_nullable_to_non_nullable
as String,ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Album].
extension AlbumPatterns on Album {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Album value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Album() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Album value)  $default,){
final _that = this;
switch (_that) {
case _Album():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Album value)?  $default,){
final _that = this;
switch (_that) {
case _Album() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: AlbumKey.albumId)  AlbumId albumId, @JsonKey(name: AlbumKey.userId)  String userId, @JsonKey(name: AlbumKey.coverId)  String coverId, @JsonKey(name: AlbumKey.albumName)  String albumName, @JsonKey(name: AlbumKey.ownerName)  String ownerName,  int duration, @ServerTimestampConverter()@JsonKey(name: AlbumKey.createdAt)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Album() when $default != null:
return $default(_that.albumId,_that.userId,_that.coverId,_that.albumName,_that.ownerName,_that.duration,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: AlbumKey.albumId)  AlbumId albumId, @JsonKey(name: AlbumKey.userId)  String userId, @JsonKey(name: AlbumKey.coverId)  String coverId, @JsonKey(name: AlbumKey.albumName)  String albumName, @JsonKey(name: AlbumKey.ownerName)  String ownerName,  int duration, @ServerTimestampConverter()@JsonKey(name: AlbumKey.createdAt)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Album():
return $default(_that.albumId,_that.userId,_that.coverId,_that.albumName,_that.ownerName,_that.duration,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: AlbumKey.albumId)  AlbumId albumId, @JsonKey(name: AlbumKey.userId)  String userId, @JsonKey(name: AlbumKey.coverId)  String coverId, @JsonKey(name: AlbumKey.albumName)  String albumName, @JsonKey(name: AlbumKey.ownerName)  String ownerName,  int duration, @ServerTimestampConverter()@JsonKey(name: AlbumKey.createdAt)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Album() when $default != null:
return $default(_that.albumId,_that.userId,_that.coverId,_that.albumName,_that.ownerName,_that.duration,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Album extends Album {
   _Album({@JsonKey(name: AlbumKey.albumId) required this.albumId, @JsonKey(name: AlbumKey.userId) required this.userId, @JsonKey(name: AlbumKey.coverId) required this.coverId, @JsonKey(name: AlbumKey.albumName) required this.albumName, @JsonKey(name: AlbumKey.ownerName) required this.ownerName, required this.duration, @ServerTimestampConverter()@JsonKey(name: AlbumKey.createdAt) required this.createdAt}): super._();
  factory _Album.fromJson(Map<String, dynamic> json) => _$AlbumFromJson(json);

@override@JsonKey(name: AlbumKey.albumId) final  AlbumId albumId;
@override@JsonKey(name: AlbumKey.userId) final  String userId;
@override@JsonKey(name: AlbumKey.coverId) final  String coverId;
@override@JsonKey(name: AlbumKey.albumName) final  String albumName;
@override@JsonKey(name: AlbumKey.ownerName) final  String ownerName;
@override final  int duration;
@override@ServerTimestampConverter()@JsonKey(name: AlbumKey.createdAt) final  DateTime? createdAt;

/// Create a copy of Album
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlbumCopyWith<_Album> get copyWith => __$AlbumCopyWithImpl<_Album>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AlbumToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Album&&(identical(other.albumId, albumId) || other.albumId == albumId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.coverId, coverId) || other.coverId == coverId)&&(identical(other.albumName, albumName) || other.albumName == albumName)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,albumId,userId,coverId,albumName,ownerName,duration,createdAt);

@override
String toString() {
  return 'Album(albumId: $albumId, userId: $userId, coverId: $coverId, albumName: $albumName, ownerName: $ownerName, duration: $duration, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$AlbumCopyWith<$Res> implements $AlbumCopyWith<$Res> {
  factory _$AlbumCopyWith(_Album value, $Res Function(_Album) _then) = __$AlbumCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: AlbumKey.albumId) AlbumId albumId,@JsonKey(name: AlbumKey.userId) String userId,@JsonKey(name: AlbumKey.coverId) String coverId,@JsonKey(name: AlbumKey.albumName) String albumName,@JsonKey(name: AlbumKey.ownerName) String ownerName, int duration,@ServerTimestampConverter()@JsonKey(name: AlbumKey.createdAt) DateTime? createdAt
});




}
/// @nodoc
class __$AlbumCopyWithImpl<$Res>
    implements _$AlbumCopyWith<$Res> {
  __$AlbumCopyWithImpl(this._self, this._then);

  final _Album _self;
  final $Res Function(_Album) _then;

/// Create a copy of Album
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? albumId = null,Object? userId = null,Object? coverId = null,Object? albumName = null,Object? ownerName = null,Object? duration = null,Object? createdAt = freezed,}) {
  return _then(_Album(
albumId: null == albumId ? _self.albumId : albumId // ignore: cast_nullable_to_non_nullable
as AlbumId,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,coverId: null == coverId ? _self.coverId : coverId // ignore: cast_nullable_to_non_nullable
as String,albumName: null == albumName ? _self.albumName : albumName // ignore: cast_nullable_to_non_nullable
as String,ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
