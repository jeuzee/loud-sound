import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:loud_sound/state/converters/server_timestamp_converter.dart';
import 'package:loud_sound/state/track_settings/models/track_setting.dart';
import 'package:loud_sound/state/track_upload/models/file_type.dart';
import 'package:loud_sound/state/tracks/models/track_key.dart';
import 'package:loud_sound/typedef/album_id.dart';
import 'package:loud_sound/typedef/playlist_id.dart';
import 'package:loud_sound/typedef/track_id.dart';
import 'package:loud_sound/typedef/user_id.dart';

part 'track.freezed.dart';

part 'track.g.dart';

@freezed
abstract class Track with _$Track {
  // Needed for custom getters
  const Track._();

  factory Track({
    @JsonKey(name: TrackKey.trackId) required TrackId trackId,
    @JsonKey(name: TrackKey.userId) required UserId userId,
    @JsonKey(name: TrackKey.albumId) AlbumId? albumId,
    @JsonKey(name: TrackKey.playlistId) PlaylistId? playlistId,
    @JsonKey(name: TrackKey.ownerName) required String ownerName,
    @JsonKey(name: TrackKey.coverId) required String coverId,
    @JsonKey(name: TrackKey.fileName) required String fileName,
    @JsonKey(name: TrackKey.trackName) required String trackName,
    @JsonKey(name: TrackKey.trackDescription) required String trackDescription,
    @JsonKey(name: TrackKey.fileType) required FileType fileType,
    @TrackSettingsConverter()
    @JsonKey(name: TrackKey.trackSettings)
    required Map<TrackSetting, bool> trackSettings,
    @ServerTimestampConverter()
    @JsonKey(name: TrackKey.createdAt)
    required DateTime? createdAt,
    required int streams,
    required int duration,
    @JsonKey(name: TrackKey.fileUrl) required String fileUrl,
    @JsonKey(name: TrackKey.fileStorageId) required String fileStorageId,
  }) = _Track;

  factory Track.fromJson(Map<String, dynamic> json) => _$TrackFromJson(json);

  bool get allowComments => trackSettings[TrackSetting.allowComments] ?? false;
}

class TrackSettingsConverter
    implements JsonConverter<Map<TrackSetting, bool>, Map<String, dynamic>> {
  const TrackSettingsConverter();

  @override
  Map<TrackSetting, bool> fromJson(Map<String, dynamic> json) =>
      json.map((key, value) => MapEntry(TrackSetting.fromKey(key)!, value));

  @override
  Map<String, dynamic> toJson(Map<TrackSetting, bool> trackSettings) =>
      trackSettings.map((key, value) => MapEntry(key.toKey(), value));
}
