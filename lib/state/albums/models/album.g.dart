// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'album.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Album _$AlbumFromJson(Map<String, dynamic> json) => _Album(
  albumId: json['album_id'] as String,
  userId: json['uid'] as String,
  coverId: json['cover_id'] as String,
  albumName: json['album_name'] as String,
  ownerName: json['owner_name'] as String,
  duration: (json['duration'] as num).toInt(),
  createdAt: const ServerTimestampConverter().fromJson(json['created_at']),
);

Map<String, dynamic> _$AlbumToJson(_Album instance) => <String, dynamic>{
  'album_id': instance.albumId,
  'uid': instance.userId,
  'cover_id': instance.coverId,
  'album_name': instance.albumName,
  'owner_name': instance.ownerName,
  'duration': instance.duration,
  'created_at': const ServerTimestampConverter().toJson(instance.createdAt),
};
