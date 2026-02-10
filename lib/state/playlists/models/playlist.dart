import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:loud_sound/state/converters/server_timestamp_converter.dart';
import 'package:loud_sound/state/playlists/models/playlist_key.dart';
import 'package:loud_sound/state/track_upload/models/playlist_type.dart';
import 'package:loud_sound/typedef/playlist_id.dart';

part 'playlist.freezed.dart';

part 'playlist.g.dart';

@freezed
abstract class Playlist with _$Playlist {
  // Needed for custom getters
  const Playlist._();

  factory Playlist({
    @JsonKey(name: PlaylistKey.playlistId) required PlaylistId playlistId,
    @JsonKey(name: PlaylistKey.userId) required String userId,
    @JsonKey(name: PlaylistKey.coverId) required String coverId,
    @JsonKey(name: PlaylistKey.playlistName) required String playlistName,
    @JsonKey(name: PlaylistKey.ownerName) required String ownerName,
    required int duration,
    @JsonKey(name: PlaylistKey.playlistType) required PlaylistType playlistType,
    @JsonKey(name: PlaylistKey.isPrivate) required bool isPrivate,
    @ServerTimestampConverter()
    @JsonKey(name: PlaylistKey.createdAt)
    required DateTime? createdAt,
  }) = _Playlist;

  factory Playlist.fromJson(Map<String, dynamic> json) => _$PlaylistFromJson(json);
}
