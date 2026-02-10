// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'track.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Track {

@JsonKey(name: TrackKey.trackId) TrackId get trackId;@JsonKey(name: TrackKey.userId) UserId get userId;@JsonKey(name: TrackKey.albumId) AlbumId? get albumId;@JsonKey(name: TrackKey.playlistId) PlaylistId? get playlistId;@JsonKey(name: TrackKey.ownerName) String get ownerName;@JsonKey(name: TrackKey.coverId) String get coverId;@JsonKey(name: TrackKey.fileName) String get fileName;@JsonKey(name: TrackKey.trackName) String get trackName;@JsonKey(name: TrackKey.trackDescription) String get trackDescription;@JsonKey(name: TrackKey.fileType) FileType get fileType;@TrackSettingsConverter()@JsonKey(name: TrackKey.trackSettings) Map<TrackSetting, bool> get trackSettings;@ServerTimestampConverter()@JsonKey(name: TrackKey.createdAt) DateTime? get createdAt; int get streams; int get duration;@JsonKey(name: TrackKey.fileUrl) String get fileUrl;@JsonKey(name: TrackKey.fileStorageId) String get fileStorageId;
/// Create a copy of Track
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackCopyWith<Track> get copyWith => _$TrackCopyWithImpl<Track>(this as Track, _$identity);

  /// Serializes this Track to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Track&&(identical(other.trackId, trackId) || other.trackId == trackId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.albumId, albumId) || other.albumId == albumId)&&(identical(other.playlistId, playlistId) || other.playlistId == playlistId)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.coverId, coverId) || other.coverId == coverId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.trackName, trackName) || other.trackName == trackName)&&(identical(other.trackDescription, trackDescription) || other.trackDescription == trackDescription)&&(identical(other.fileType, fileType) || other.fileType == fileType)&&const DeepCollectionEquality().equals(other.trackSettings, trackSettings)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.streams, streams) || other.streams == streams)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl)&&(identical(other.fileStorageId, fileStorageId) || other.fileStorageId == fileStorageId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,trackId,userId,albumId,playlistId,ownerName,coverId,fileName,trackName,trackDescription,fileType,const DeepCollectionEquality().hash(trackSettings),createdAt,streams,duration,fileUrl,fileStorageId);

@override
String toString() {
  return 'Track(trackId: $trackId, userId: $userId, albumId: $albumId, playlistId: $playlistId, ownerName: $ownerName, coverId: $coverId, fileName: $fileName, trackName: $trackName, trackDescription: $trackDescription, fileType: $fileType, trackSettings: $trackSettings, createdAt: $createdAt, streams: $streams, duration: $duration, fileUrl: $fileUrl, fileStorageId: $fileStorageId)';
}


}

/// @nodoc
abstract mixin class $TrackCopyWith<$Res>  {
  factory $TrackCopyWith(Track value, $Res Function(Track) _then) = _$TrackCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: TrackKey.trackId) TrackId trackId,@JsonKey(name: TrackKey.userId) UserId userId,@JsonKey(name: TrackKey.albumId) AlbumId? albumId,@JsonKey(name: TrackKey.playlistId) PlaylistId? playlistId,@JsonKey(name: TrackKey.ownerName) String ownerName,@JsonKey(name: TrackKey.coverId) String coverId,@JsonKey(name: TrackKey.fileName) String fileName,@JsonKey(name: TrackKey.trackName) String trackName,@JsonKey(name: TrackKey.trackDescription) String trackDescription,@JsonKey(name: TrackKey.fileType) FileType fileType,@TrackSettingsConverter()@JsonKey(name: TrackKey.trackSettings) Map<TrackSetting, bool> trackSettings,@ServerTimestampConverter()@JsonKey(name: TrackKey.createdAt) DateTime? createdAt, int streams, int duration,@JsonKey(name: TrackKey.fileUrl) String fileUrl,@JsonKey(name: TrackKey.fileStorageId) String fileStorageId
});




}
/// @nodoc
class _$TrackCopyWithImpl<$Res>
    implements $TrackCopyWith<$Res> {
  _$TrackCopyWithImpl(this._self, this._then);

  final Track _self;
  final $Res Function(Track) _then;

/// Create a copy of Track
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? trackId = null,Object? userId = null,Object? albumId = freezed,Object? playlistId = freezed,Object? ownerName = null,Object? coverId = null,Object? fileName = null,Object? trackName = null,Object? trackDescription = null,Object? fileType = null,Object? trackSettings = null,Object? createdAt = freezed,Object? streams = null,Object? duration = null,Object? fileUrl = null,Object? fileStorageId = null,}) {
  return _then(_self.copyWith(
trackId: null == trackId ? _self.trackId : trackId // ignore: cast_nullable_to_non_nullable
as TrackId,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as UserId,albumId: freezed == albumId ? _self.albumId : albumId // ignore: cast_nullable_to_non_nullable
as AlbumId?,playlistId: freezed == playlistId ? _self.playlistId : playlistId // ignore: cast_nullable_to_non_nullable
as PlaylistId?,ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,coverId: null == coverId ? _self.coverId : coverId // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,trackName: null == trackName ? _self.trackName : trackName // ignore: cast_nullable_to_non_nullable
as String,trackDescription: null == trackDescription ? _self.trackDescription : trackDescription // ignore: cast_nullable_to_non_nullable
as String,fileType: null == fileType ? _self.fileType : fileType // ignore: cast_nullable_to_non_nullable
as FileType,trackSettings: null == trackSettings ? _self.trackSettings : trackSettings // ignore: cast_nullable_to_non_nullable
as Map<TrackSetting, bool>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,streams: null == streams ? _self.streams : streams // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,fileUrl: null == fileUrl ? _self.fileUrl : fileUrl // ignore: cast_nullable_to_non_nullable
as String,fileStorageId: null == fileStorageId ? _self.fileStorageId : fileStorageId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Track].
extension TrackPatterns on Track {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Track value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Track() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Track value)  $default,){
final _that = this;
switch (_that) {
case _Track():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Track value)?  $default,){
final _that = this;
switch (_that) {
case _Track() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: TrackKey.trackId)  TrackId trackId, @JsonKey(name: TrackKey.userId)  UserId userId, @JsonKey(name: TrackKey.albumId)  AlbumId? albumId, @JsonKey(name: TrackKey.playlistId)  PlaylistId? playlistId, @JsonKey(name: TrackKey.ownerName)  String ownerName, @JsonKey(name: TrackKey.coverId)  String coverId, @JsonKey(name: TrackKey.fileName)  String fileName, @JsonKey(name: TrackKey.trackName)  String trackName, @JsonKey(name: TrackKey.trackDescription)  String trackDescription, @JsonKey(name: TrackKey.fileType)  FileType fileType, @TrackSettingsConverter()@JsonKey(name: TrackKey.trackSettings)  Map<TrackSetting, bool> trackSettings, @ServerTimestampConverter()@JsonKey(name: TrackKey.createdAt)  DateTime? createdAt,  int streams,  int duration, @JsonKey(name: TrackKey.fileUrl)  String fileUrl, @JsonKey(name: TrackKey.fileStorageId)  String fileStorageId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Track() when $default != null:
return $default(_that.trackId,_that.userId,_that.albumId,_that.playlistId,_that.ownerName,_that.coverId,_that.fileName,_that.trackName,_that.trackDescription,_that.fileType,_that.trackSettings,_that.createdAt,_that.streams,_that.duration,_that.fileUrl,_that.fileStorageId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: TrackKey.trackId)  TrackId trackId, @JsonKey(name: TrackKey.userId)  UserId userId, @JsonKey(name: TrackKey.albumId)  AlbumId? albumId, @JsonKey(name: TrackKey.playlistId)  PlaylistId? playlistId, @JsonKey(name: TrackKey.ownerName)  String ownerName, @JsonKey(name: TrackKey.coverId)  String coverId, @JsonKey(name: TrackKey.fileName)  String fileName, @JsonKey(name: TrackKey.trackName)  String trackName, @JsonKey(name: TrackKey.trackDescription)  String trackDescription, @JsonKey(name: TrackKey.fileType)  FileType fileType, @TrackSettingsConverter()@JsonKey(name: TrackKey.trackSettings)  Map<TrackSetting, bool> trackSettings, @ServerTimestampConverter()@JsonKey(name: TrackKey.createdAt)  DateTime? createdAt,  int streams,  int duration, @JsonKey(name: TrackKey.fileUrl)  String fileUrl, @JsonKey(name: TrackKey.fileStorageId)  String fileStorageId)  $default,) {final _that = this;
switch (_that) {
case _Track():
return $default(_that.trackId,_that.userId,_that.albumId,_that.playlistId,_that.ownerName,_that.coverId,_that.fileName,_that.trackName,_that.trackDescription,_that.fileType,_that.trackSettings,_that.createdAt,_that.streams,_that.duration,_that.fileUrl,_that.fileStorageId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: TrackKey.trackId)  TrackId trackId, @JsonKey(name: TrackKey.userId)  UserId userId, @JsonKey(name: TrackKey.albumId)  AlbumId? albumId, @JsonKey(name: TrackKey.playlistId)  PlaylistId? playlistId, @JsonKey(name: TrackKey.ownerName)  String ownerName, @JsonKey(name: TrackKey.coverId)  String coverId, @JsonKey(name: TrackKey.fileName)  String fileName, @JsonKey(name: TrackKey.trackName)  String trackName, @JsonKey(name: TrackKey.trackDescription)  String trackDescription, @JsonKey(name: TrackKey.fileType)  FileType fileType, @TrackSettingsConverter()@JsonKey(name: TrackKey.trackSettings)  Map<TrackSetting, bool> trackSettings, @ServerTimestampConverter()@JsonKey(name: TrackKey.createdAt)  DateTime? createdAt,  int streams,  int duration, @JsonKey(name: TrackKey.fileUrl)  String fileUrl, @JsonKey(name: TrackKey.fileStorageId)  String fileStorageId)?  $default,) {final _that = this;
switch (_that) {
case _Track() when $default != null:
return $default(_that.trackId,_that.userId,_that.albumId,_that.playlistId,_that.ownerName,_that.coverId,_that.fileName,_that.trackName,_that.trackDescription,_that.fileType,_that.trackSettings,_that.createdAt,_that.streams,_that.duration,_that.fileUrl,_that.fileStorageId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Track extends Track {
   _Track({@JsonKey(name: TrackKey.trackId) required this.trackId, @JsonKey(name: TrackKey.userId) required this.userId, @JsonKey(name: TrackKey.albumId) this.albumId, @JsonKey(name: TrackKey.playlistId) this.playlistId, @JsonKey(name: TrackKey.ownerName) required this.ownerName, @JsonKey(name: TrackKey.coverId) required this.coverId, @JsonKey(name: TrackKey.fileName) required this.fileName, @JsonKey(name: TrackKey.trackName) required this.trackName, @JsonKey(name: TrackKey.trackDescription) required this.trackDescription, @JsonKey(name: TrackKey.fileType) required this.fileType, @TrackSettingsConverter()@JsonKey(name: TrackKey.trackSettings) required final  Map<TrackSetting, bool> trackSettings, @ServerTimestampConverter()@JsonKey(name: TrackKey.createdAt) required this.createdAt, required this.streams, required this.duration, @JsonKey(name: TrackKey.fileUrl) required this.fileUrl, @JsonKey(name: TrackKey.fileStorageId) required this.fileStorageId}): _trackSettings = trackSettings,super._();
  factory _Track.fromJson(Map<String, dynamic> json) => _$TrackFromJson(json);

@override@JsonKey(name: TrackKey.trackId) final  TrackId trackId;
@override@JsonKey(name: TrackKey.userId) final  UserId userId;
@override@JsonKey(name: TrackKey.albumId) final  AlbumId? albumId;
@override@JsonKey(name: TrackKey.playlistId) final  PlaylistId? playlistId;
@override@JsonKey(name: TrackKey.ownerName) final  String ownerName;
@override@JsonKey(name: TrackKey.coverId) final  String coverId;
@override@JsonKey(name: TrackKey.fileName) final  String fileName;
@override@JsonKey(name: TrackKey.trackName) final  String trackName;
@override@JsonKey(name: TrackKey.trackDescription) final  String trackDescription;
@override@JsonKey(name: TrackKey.fileType) final  FileType fileType;
 final  Map<TrackSetting, bool> _trackSettings;
@override@TrackSettingsConverter()@JsonKey(name: TrackKey.trackSettings) Map<TrackSetting, bool> get trackSettings {
  if (_trackSettings is EqualUnmodifiableMapView) return _trackSettings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_trackSettings);
}

@override@ServerTimestampConverter()@JsonKey(name: TrackKey.createdAt) final  DateTime? createdAt;
@override final  int streams;
@override final  int duration;
@override@JsonKey(name: TrackKey.fileUrl) final  String fileUrl;
@override@JsonKey(name: TrackKey.fileStorageId) final  String fileStorageId;

/// Create a copy of Track
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackCopyWith<_Track> get copyWith => __$TrackCopyWithImpl<_Track>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Track&&(identical(other.trackId, trackId) || other.trackId == trackId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.albumId, albumId) || other.albumId == albumId)&&(identical(other.playlistId, playlistId) || other.playlistId == playlistId)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.coverId, coverId) || other.coverId == coverId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.trackName, trackName) || other.trackName == trackName)&&(identical(other.trackDescription, trackDescription) || other.trackDescription == trackDescription)&&(identical(other.fileType, fileType) || other.fileType == fileType)&&const DeepCollectionEquality().equals(other._trackSettings, _trackSettings)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.streams, streams) || other.streams == streams)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl)&&(identical(other.fileStorageId, fileStorageId) || other.fileStorageId == fileStorageId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,trackId,userId,albumId,playlistId,ownerName,coverId,fileName,trackName,trackDescription,fileType,const DeepCollectionEquality().hash(_trackSettings),createdAt,streams,duration,fileUrl,fileStorageId);

@override
String toString() {
  return 'Track(trackId: $trackId, userId: $userId, albumId: $albumId, playlistId: $playlistId, ownerName: $ownerName, coverId: $coverId, fileName: $fileName, trackName: $trackName, trackDescription: $trackDescription, fileType: $fileType, trackSettings: $trackSettings, createdAt: $createdAt, streams: $streams, duration: $duration, fileUrl: $fileUrl, fileStorageId: $fileStorageId)';
}


}

/// @nodoc
abstract mixin class _$TrackCopyWith<$Res> implements $TrackCopyWith<$Res> {
  factory _$TrackCopyWith(_Track value, $Res Function(_Track) _then) = __$TrackCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: TrackKey.trackId) TrackId trackId,@JsonKey(name: TrackKey.userId) UserId userId,@JsonKey(name: TrackKey.albumId) AlbumId? albumId,@JsonKey(name: TrackKey.playlistId) PlaylistId? playlistId,@JsonKey(name: TrackKey.ownerName) String ownerName,@JsonKey(name: TrackKey.coverId) String coverId,@JsonKey(name: TrackKey.fileName) String fileName,@JsonKey(name: TrackKey.trackName) String trackName,@JsonKey(name: TrackKey.trackDescription) String trackDescription,@JsonKey(name: TrackKey.fileType) FileType fileType,@TrackSettingsConverter()@JsonKey(name: TrackKey.trackSettings) Map<TrackSetting, bool> trackSettings,@ServerTimestampConverter()@JsonKey(name: TrackKey.createdAt) DateTime? createdAt, int streams, int duration,@JsonKey(name: TrackKey.fileUrl) String fileUrl,@JsonKey(name: TrackKey.fileStorageId) String fileStorageId
});




}
/// @nodoc
class __$TrackCopyWithImpl<$Res>
    implements _$TrackCopyWith<$Res> {
  __$TrackCopyWithImpl(this._self, this._then);

  final _Track _self;
  final $Res Function(_Track) _then;

/// Create a copy of Track
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? trackId = null,Object? userId = null,Object? albumId = freezed,Object? playlistId = freezed,Object? ownerName = null,Object? coverId = null,Object? fileName = null,Object? trackName = null,Object? trackDescription = null,Object? fileType = null,Object? trackSettings = null,Object? createdAt = freezed,Object? streams = null,Object? duration = null,Object? fileUrl = null,Object? fileStorageId = null,}) {
  return _then(_Track(
trackId: null == trackId ? _self.trackId : trackId // ignore: cast_nullable_to_non_nullable
as TrackId,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as UserId,albumId: freezed == albumId ? _self.albumId : albumId // ignore: cast_nullable_to_non_nullable
as AlbumId?,playlistId: freezed == playlistId ? _self.playlistId : playlistId // ignore: cast_nullable_to_non_nullable
as PlaylistId?,ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,coverId: null == coverId ? _self.coverId : coverId // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,trackName: null == trackName ? _self.trackName : trackName // ignore: cast_nullable_to_non_nullable
as String,trackDescription: null == trackDescription ? _self.trackDescription : trackDescription // ignore: cast_nullable_to_non_nullable
as String,fileType: null == fileType ? _self.fileType : fileType // ignore: cast_nullable_to_non_nullable
as FileType,trackSettings: null == trackSettings ? _self._trackSettings : trackSettings // ignore: cast_nullable_to_non_nullable
as Map<TrackSetting, bool>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,streams: null == streams ? _self.streams : streams // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,fileUrl: null == fileUrl ? _self.fileUrl : fileUrl // ignore: cast_nullable_to_non_nullable
as String,fileStorageId: null == fileStorageId ? _self.fileStorageId : fileStorageId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
