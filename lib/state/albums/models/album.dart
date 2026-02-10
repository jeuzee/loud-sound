import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:loud_sound/state/albums/models/album_key.dart';
import 'package:loud_sound/state/converters/server_timestamp_converter.dart';
import 'package:loud_sound/typedef/album_id.dart';

part 'album.freezed.dart';

part 'album.g.dart';

@freezed
abstract class Album with _$Album {
  // Needed for custom getters
  const Album._();

  factory Album({
    @JsonKey(name: AlbumKey.albumId) required AlbumId albumId,
    @JsonKey(name: AlbumKey.userId) required String userId,
    @JsonKey(name: AlbumKey.coverId) required String coverId,
    @JsonKey(name: AlbumKey.albumName) required String albumName,
    @JsonKey(name: AlbumKey.ownerName) required String ownerName,
    required int duration,
    @ServerTimestampConverter()
    @JsonKey(name: AlbumKey.createdAt)
    required DateTime? createdAt,
  }) = _Album;

  factory Album.fromJson(Map<String, dynamic> json) => _$AlbumFromJson(json);
}


