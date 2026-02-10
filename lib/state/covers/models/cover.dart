import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:loud_sound/state/converters/server_timestamp_converter.dart';
import 'package:loud_sound/state/covers/models/cover_key.dart';
import 'package:loud_sound/state/covers/models/cover_type.dart';
import 'package:loud_sound/state/track_upload/models/file_type.dart';
import 'package:loud_sound/typedef/cover_id.dart';

part 'cover.freezed.dart';

part 'cover.g.dart';

@freezed
abstract class Cover with _$Cover {
  // Needed for custom getters
  const Cover._();

  factory Cover({
    @JsonKey(name: CoverKey.coverId) required CoverId coverId,
    @JsonKey(name: CoverKey.userId) required String userId,
    @ServerTimestampConverter()
    @JsonKey(name: CoverKey.createdAt)
    required DateTime? createdAt,
    @JsonKey(name: CoverKey.thumbnailUrl) required String thumbnailUrl,
    @JsonKey(name: CoverKey.fileUrl) required String fileUrl,
    @JsonKey(name: CoverKey.fileType) required FileType fileType,
    @JsonKey(name: CoverKey.fileName) required String fileName,
    @JsonKey(name: CoverKey.aspectRatio) required double aspectRatio,
    @JsonKey(name: CoverKey.thumbnailStorageId)
    required String thumbnailStorageId,
    @JsonKey(name: CoverKey.originalFileStorageId)
    required String originalFileStorageId,
    @JsonKey(name: CoverKey.isDefault) required bool isDefault,
    @JsonKey(name: CoverKey.coverType) required CoverType coverType,
  }) = _Cover;

  factory Cover.fromJson(Map<String, dynamic> json) => _$CoverFromJson(json);
}
