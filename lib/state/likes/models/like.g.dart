// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'like.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Like _$LikeFromJson(Map<String, dynamic> json) => _Like(
  trackId: json['track_id'] as String?,
  albumId: json['album_id'] as String?,
  playlistId: json['playlist_id'] as String?,
  likedBy: json['uid'] as String,
  date: DateTime.parse(json['date'] as String),
);

Map<String, dynamic> _$LikeToJson(_Like instance) => <String, dynamic>{
  'track_id': instance.trackId,
  'album_id': instance.albumId,
  'playlist_id': instance.playlistId,
  'uid': instance.likedBy,
  'date': instance.date.toIso8601String(),
};
