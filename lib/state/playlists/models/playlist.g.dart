// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlist.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Playlist _$PlaylistFromJson(Map<String, dynamic> json) => _Playlist(
  playlistId: json['playlist_id'] as String,
  userId: json['uid'] as String,
  coverId: json['cover_id'] as String,
  playlistName: json['playlist_name'] as String,
  ownerName: json['owner_name'] as String,
  duration: (json['duration'] as num).toInt(),
  playlistType: $enumDecode(_$PlaylistTypeEnumMap, json['playlist_type']),
  isPrivate: json['is_private'] as bool,
  createdAt: const ServerTimestampConverter().fromJson(json['created_at']),
);

Map<String, dynamic> _$PlaylistToJson(_Playlist instance) => <String, dynamic>{
  'playlist_id': instance.playlistId,
  'uid': instance.userId,
  'cover_id': instance.coverId,
  'playlist_name': instance.playlistName,
  'owner_name': instance.ownerName,
  'duration': instance.duration,
  'playlist_type': _$PlaylistTypeEnumMap[instance.playlistType]!,
  'is_private': instance.isPrivate,
  'created_at': const ServerTimestampConverter().toJson(instance.createdAt),
};

const _$PlaylistTypeEnumMap = {
  PlaylistType.likes: 'likes',
  PlaylistType.playlist: 'playlist',
};
