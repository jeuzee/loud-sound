// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Track _$TrackFromJson(Map<String, dynamic> json) => _Track(
  trackId: json['track_id'] as String,
  userId: json['uid'] as String,
  albumId: json['album_id'] as String?,
  playlistId: json['playlist_id'] as String?,
  ownerName: json['owner_name'] as String,
  coverId: json['cover_id'] as String,
  fileName: json['file_name'] as String,
  trackName: json['track_name'] as String,
  trackDescription: json['track_description'] as String,
  fileType: $enumDecode(_$FileTypeEnumMap, json['file_type']),
  trackSettings: const TrackSettingsConverter().fromJson(
    json['track_settings'] as Map<String, dynamic>,
  ),
  createdAt: const ServerTimestampConverter().fromJson(json['created_at']),
  streams: (json['streams'] as num).toInt(),
  duration: (json['duration'] as num).toInt(),
  fileUrl: json['file_url'] as String,
  fileStorageId: json['file_storage_id'] as String,
);

Map<String, dynamic> _$TrackToJson(_Track instance) => <String, dynamic>{
  'track_id': instance.trackId,
  'uid': instance.userId,
  'album_id': instance.albumId,
  'playlist_id': instance.playlistId,
  'owner_name': instance.ownerName,
  'cover_id': instance.coverId,
  'file_name': instance.fileName,
  'track_name': instance.trackName,
  'track_description': instance.trackDescription,
  'file_type': _$FileTypeEnumMap[instance.fileType]!,
  'track_settings': const TrackSettingsConverter().toJson(
    instance.trackSettings,
  ),
  'created_at': const ServerTimestampConverter().toJson(instance.createdAt),
  'streams': instance.streams,
  'duration': instance.duration,
  'file_url': instance.fileUrl,
  'file_storage_id': instance.fileStorageId,
};

const _$FileTypeEnumMap = {FileType.audio: 'audio', FileType.image: 'image'};
