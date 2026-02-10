import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:loud_sound/state/albums/models/album.dart';
import 'package:loud_sound/state/tracks/models/track.dart';

part 'album_with_tracks.freezed.dart';

@freezed
abstract class AlbumWithTracks with _$AlbumWithTracks {
  const factory AlbumWithTracks({
    required Album album,
    required Iterable<Track> tracks,
  }) = _AlbumWithTracks;

}
