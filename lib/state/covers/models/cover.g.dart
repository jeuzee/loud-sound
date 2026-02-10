// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cover.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Cover _$CoverFromJson(Map<String, dynamic> json) => _Cover(
  coverId: json['cover_id'] as String,
  userId: json['uid'] as String,
  createdAt: const ServerTimestampConverter().fromJson(json['created_at']),
  thumbnailUrl: json['thumbnail_url'] as String,
  fileUrl: json['file_url'] as String,
  fileType: $enumDecode(_$FileTypeEnumMap, json['file_type']),
  fileName: json['file_name'] as String,
  aspectRatio: (json['aspect_ratio'] as num).toDouble(),
  thumbnailStorageId: json['thumbnail_storage_id'] as String,
  originalFileStorageId: json['original_file_storage_id'] as String,
  isDefault: json['is_default'] as bool,
  coverType: $enumDecode(_$CoverTypeEnumMap, json['cover_type']),
);

Map<String, dynamic> _$CoverToJson(_Cover instance) => <String, dynamic>{
  'cover_id': instance.coverId,
  'uid': instance.userId,
  'created_at': const ServerTimestampConverter().toJson(instance.createdAt),
  'thumbnail_url': instance.thumbnailUrl,
  'file_url': instance.fileUrl,
  'file_type': _$FileTypeEnumMap[instance.fileType]!,
  'file_name': instance.fileName,
  'aspect_ratio': instance.aspectRatio,
  'thumbnail_storage_id': instance.thumbnailStorageId,
  'original_file_storage_id': instance.originalFileStorageId,
  'is_default': instance.isDefault,
  'cover_type': _$CoverTypeEnumMap[instance.coverType]!,
};

const _$FileTypeEnumMap = {FileType.audio: 'audio', FileType.image: 'image'};

const _$CoverTypeEnumMap = {
  CoverType.defaultCover: 'defaultCover',
  CoverType.likesPlaylistCover: 'likesPlaylistCover',
  CoverType.userAddedCover: 'userAddedCover',
};
